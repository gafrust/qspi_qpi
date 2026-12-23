# 📘 Проект `qspi_qpi` — инструкция по сборке и работе

## 📋 Содержание

1. [Структура проекта](#-структура-проекта)
2. [Требования](#-требования)
3. [Быстрый старт: сборка одной командой](#-быстрый-старт-сборка-одной-командой)
4. [Важно: патч `recreate_project.tcl` после регенерации](#-важно-патч-recreate_projecttcl-после-регенерации)
5. [Настройка ILA через Set up Debug](#-настройка-ila-через-set-up-debug)
6. [Загрузка битстрима на плату](#-загрузка-битстрима-на-плату)
7. [Работа через GUI Vivado](#-работа-через-gui-vivado)
8. [Структура репозитория (что коммитить)](#-структура-репозитория-что-коммитить)
9. [Типичные проблемы](#-типичные-проблемы)
10. [Типичный рабочий цикл](#-типичный-рабочий-цикл)

---

## 📁 Структура проекта

Репозиторий: `git@github.com:gafrust/qspi_qpi.git`

```
qspi_qpi/                        # корень Git-репозитория
└── fpga/
    └── vivado/                  # рабочая директория Vivado
        ├── rtl_dir/             # RTL-исходники (Verilog)
        │   ├── qspi_slave_qpi444.v   # QSPI slave, режим QPI 4-4-4
        │   └── top_qspi_test.v       # Верхний модуль (top)
        ├── const/
        │   ├── clk_route_impl.xdc    # Констрейнты клоков (implementation)
        │   └── top_qspi_test.xdc     # Основные констрейнты (пины, тайминги)
        ├── ip/
        │   └── clk_wiz_0/
        │       └── clk_wiz_0.xci     # IP Clocking Wizard
        ├── recreate_project.tcl      # Скрипт воссоздания проекта Vivado
        ├── build.tcl                 # (рекомендуется) запуск synth + impl
        ├── build.sh                  # (рекомендуется) обёртка для сборки
        └── .gitignore
```

**Верхний модуль:** `top_qspi_test`
**Часть FPGA:** `xc7a35tftg256-1` (Artix-7 35T)
**IP:** `clk_wiz_0` (Clocking Wizard)
**Block Design:** отсутствует (предупреждение `No files matched '*.bd'` — норма)
**Тестбенч:** в `sim_1` сейчас пусто; верх симуляции настроен на `top_qspi_test`.

---

## 🛠 Требования

| Компонент | Версия | Примечание |
|---|---|---|
| **Vivado** | 2023.2 | Должен быть в `$PATH` |
| **Bash** | любая | Linux / WSL |
| **Плата** | Artix-7 `xc7a35tftg256-1` | Указана в проекте |
| **Git** | любая | Для клонирования репозитория |

Проверка перед началом:

```bash
which vivado          # /opt/Xilinx.../Vivado/2023.2/bin/vivado
vivado -version       # Vivado v2023.2
```

---

## 🚀 Быстрый старт: сборка одной командой

### 1. Клонирование

```bash
git clone git@github.com:gafrust/qspi_qpi.git
cd qspi_qpi/fpga/vivado
```

### 2. Сборка

**Вариант A — только воссоздать проект** (без синтеза):

```bash
vivado -mode batch -source recreate_project.tcl
```

**Вариант B — полная сборка (рекомендуется).** Создайте в `fpga/vivado/` два файла:

`build.tcl`:

```tcl
source recreate_project.tcl

launch_runs synth_1 -jobs 4
wait_on_run synth_1
if {[get_property PROGRESS [get_runs synth_1]] != "100%"} {
  error "Synthesis failed"
}

launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
if {[get_property PROGRESS [get_runs impl_1]] != "100%"} {
  error "Implementation failed"
}
```

`build.sh`:

```bash
#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
rm -rf qspi_qpi
vivado -mode batch -source build.tcl
```

Затем:

```bash
chmod +x build.sh
./build.sh
```

Скрипт:

1. Удалит старую папку `qspi_qpi/` (проект Vivado).
2. Воссоздаст проект из `recreate_project.tcl` (с патчами `origin_dir` и `create_project`, см. следующий раздел).
3. Запустит синтез (`synth_1`).
4. Запустит реализацию и сгенерирует битстрим.

⏱ **Время сборки:** 3–10 минут в зависимости от загрузки CPU.

### 3. Результат

```
qspi_qpi/qspi_qpi.runs/impl_1/top_qspi_test.bit
```

---

## ⚠️ Важно: патч `recreate_project.tcl` после регенерации

Vivado при каждом `write_project_tcl` записывает **абсолютный путь** в `origin_dir` и относительный `./` в `create_project`. Это ломает переносимость — после `git clone` на другой машине сборка упадёт.

После **каждой** регенерации скрипта:

```tcl
# в Vivado Tcl Console при открытом проекте
cd /path/to/qspi_qpi/fpga/vivado
write_project_tcl -force -no_copy_sources -paths_relative_to . recreate_project.tcl
```

обязательно выполните два `sed` (в обычном bash, **не** в Tcl-консоли):

```bash
cd /path/to/qspi_qpi/fpga/vivado
sed -i 's|^set origin_dir ".*"|set origin_dir [file dirname [file normalize [info script]]]|' recreate_project.tcl
sed -i 's|create_project ${_xil_proj_name_} \./${_xil_proj_name_}|create_project ${_xil_proj_name_} ${origin_dir}/${_xil_proj_name_}|' recreate_project.tcl
```

Проверка:

```bash
grep -n '^set origin_dir' recreate_project.tcl
grep -n '^create_project' recreate_project.tcl
```

Ожидаемое:

```tcl
set origin_dir [file dirname [file normalize [info script]]]
create_project ${_xil_proj_name_} ${origin_dir}/${_xil_proj_name_} -part xc7a35tftg256-1
```

### Что ещё проверять в `recreate_project.tcl`

- **IP `.xci` должен лежать в `ip/clk_wiz_0/`, а не в `*.srcs/`.** В скрипте путь должен быть `ip/clk_wiz_0/clk_wiz_0.xci`. Если снова появился `qspi_qpi.srcs/sources_1/ip/...` — IP вернулся внутрь `.srcs`, и после `git clone` он пропадёт. Вынесите его (см. раздел «Типичные проблемы»).
- **Инкрементального DCP быть не должно.** В скрипте не должно быть `*.dcp`, `incremental_checkpoint`, непустого `utils_1`.
- **XDC должны быть в `const/`.** В скрипте пути вида `$origin_dir/const/*.xdc`.

---

## 🔬 Настройка ILA через Set up Debug

**ILA** (Integrated Logic Analyzer) добавляется **не вручную инстансом в коде**, а через мастер **Set up Debug**: он берёт сигналы из синтезированной схемы, создаёт IP-ядро ILA и файл констрейнтов `constr_ila.xdc`.

### Шаг 1. Открыть проект в GUI

```bash
vivado qspi_qpi.xpr &
```

*(Если `.xpr` ещё нет — сначала `vivado -mode batch -source recreate_project.tcl`, затем откройте `qspi_qpi/qspi_qpi.xpr`. Либо перегенерируйте проект в GUI.)*

### Шаг 2. Запустить синтез

```
Flow Navigator → SYNTHESIS → Run Synthesis
```

Дождитесь окончания. Без синтеза Set up Debug не покажет список сигналов.

### Шаг 3. Открыть синтезированный дизайн

```
Flow Navigator → SYNTHESIS → Open Synthesized Design
```

### Шаг 4. Запустить мастер Set up Debug

```
Flow Navigator → SYNTHESIS → Set up Debug
```

#### 4.1 — Specify Clock Domain

Выберите тактовый домен — обычно выход `clk_wiz_0` (например, `clk_out1` или `clk`). Все пробы в одном ILA должны быть синхронны этому клоку. Если сигналы в разных доменах — создайте несколько ILA-ядер.

#### 4.2 — Select Nets to Debug

Нажмите **«+»** (Add Nets) → **Find Nets to Add**:

1. В **Search** введите имя сигнала (например, `qspi`, `data`, `state`, `crc`).
2. Отметьте галочками нужные сигналы.
3. **OK**.

Для каждой пробы задайте:
- **Sample depth** — глубина буфера (по умолчанию 1024; можно 2048, 4096). Больше глубина → больше BRAM.
- **Probe width** — ширина шины (обычно определяется автоматически).

> 💡 Не добавляйте слишком много проб: 10–15 при глубине 1024 — разумный предел для Artix-7 35T.

#### 4.3 — Summary → Finish

### Шаг 5. Сохранить констрейнты

После Finish Vivado создаст `constr_ila.xdc` (или `debug.xdc`). Нажмите **Ctrl + S**, укажите имя `constr_ila`. Файл появится в `qspi_qpi.srcs/constrs_1/new/`.

### Шаг 6. Переместить `constr_ila.xdc` в `const/`

Папка `*.srcs/` игнорируется Git, поэтому файл нужно перенести:

1. В панели **Sources** найдите `constr_ila.xdc`.
2. Правой кнопкой → **Move File...**
3. Выберите `const/` в корне проекта.
4. **OK**.

### Шаг 7. Пересобрать битстрим с ILA

```
Flow Navigator → IMPLEMENTATION → Generate Bitstream
```

### Шаг 8. Перегенерировать `recreate_project.tcl` и пропатчить

```tcl
cd /path/to/qspi_qpi/fpga/vivado
write_project_tcl -force -no_copy_sources -paths_relative_to . recreate_project.tcl
```

Затем — два `sed` из раздела «Важно» выше.

В новом `recreate_project.tcl` для `constrs_1` должна появиться строка:

```tcl
set file "[file normalize "$origin_dir/const/constr_ila.xdc"]"
```

### Шаг 9. Закоммитить

```bash
git add const/constr_ila.xdc recreate_project.tcl
git commit -m "Добавлены ILA-пробы через Set up Debug"
git push
```

### 🔄 Изменение набора сигналов

1. Открыть проект в GUI.
2. `Run Synthesis` → `Open Synthesized Design` → `Set up Debug` (мастер откроется с текущими пробами).
3. Добавить/удалить сигналы → **Ctrl + S**.
4. `Generate Bitstream`.
5. Перегенерировать `recreate_project.tcl` + пропатчить.
6. Закоммитить `const/constr_ila.xdc` и `recreate_project.tcl`.

> 💡 Не редактируйте `constr_ila.xdc` вручную — только через мастер, иначе можно сломать привязку проб к нетам.

### ⚠️ Важно про ILA

- Каждая проба тратит BRAM.
- Тактовая частота ILA = частота выбранного клока.
- ILA работает **только при прошивке через JTAG** (Hardware Manager). При загрузке из flash ILA не активен.
- После Set up Debug **обязательно** пересоберите битстрим.

---

## 📥 Загрузка битстрима на плату

### Вариант 1 — GUI Vivado (для отладки с ILA)

1. Подключите плату по JTAG, включите питание.
2. `Flow Navigator → PROGRAM AND DEBUG → Open Hardware Manager`.
3. **Open target → Auto Connect**.
4. **Program device** → выберите `qspi_qpi/qspi_qpi.runs/impl_1/top_qspi_test.bit`.
5. Откроется **ILA Dashboard** с осциллограммами.

### Вариант 2 — Tcl (без ILA)

`program.tcl`:

```tcl
open_hw_manager
connect_hw_server
open_hw_target
current_hw_device [lindex [get_hw_devices] 0]
refresh_hw_device -update_hw_probes false [current_hw_device]
set_property PROGRAM.FILE {qspi_qpi/qspi_qpi.runs/impl_1/top_qspi_test.bit} [current_hw_device]
program_hw_devices [current_hw_device]
```

Запуск:

```bash
vivado -mode batch -source program.tcl
```

### После прошивки

- Проверьте питание и тактовый генератор.
- Снимите сброс (если есть).
- В ILA Dashboard настройте триггер (Trigger Setup) и нажмите **Run Trigger** (▶).

---

## 🖥 Работа через GUI Vivado

```bash
vivado qspi_qpi.xpr &
```

### Правила

1. **Не редактируйте файлы внутри `qspi_qpi/`** — они перезаписываются при `./build.sh`.
2. **Все правки — в `rtl_dir/`, `const/`, `ip/`.**
3. **После изменения структуры проекта** (добавление/удаление файлов, IP, Set up Debug) — **перегенерируйте `recreate_project.tcl`** и **пропатчьте** его (два `sed`).
4. После правок в GUI — закоммитьте и запустите `./build.sh`, чтобы убедиться, что сборка из скрипта тоже работает.

---

## 📂 Структура репозитория (что коммитить)

| Файл / папка | В Git | Примечание |
|---|---|---|
| `fpga/vivado/rtl_dir/` | ✅ | RTL-исходники |
| `fpga/vivado/const/` | ✅ | XDC (включая `constr_ila.xdc`, если есть) |
| `fpga/vivado/ip/clk_wiz_0/clk_wiz_0.xci` | ✅ | Определение IP |
| `fpga/vivado/recreate_project.tcl` | ✅ | Скрипт воссоздания (пропатченный) |
| `fpga/vivado/build.tcl`, `build.sh` | ✅ | Скрипты сборки (рекомендуется) |
| `fpga/vivado/.gitignore` | ✅ | |
| `qspi_qpi/` (папка проекта Vivado) | ❌ | Игнорируется |
| `*.srcs/`, `*.cache/`, `*.runs/`, `*.hw/`, `*.sim/`, `*.ip_user_files/` | ❌ | Игнорируется |
| `*.xpr`, `*.jou`, `*.log`, `.Xil/` | ❌ | Игнорируется |

### `.gitignore` для `fpga/vivado/`

```gitignore
qspi_qpi/
*.cache/
*.runs/
*.hw/
*.sim/
*.ip_user_files/
*.gen/
*.xpr
*.jou
*.log
.Xil/
*.srcs/

!rtl_dir/
!const/
!ip/
!recreate_project.tcl
!build.tcl
!build.sh
```

---

## 🐛 Типичные проблемы

### ❌ `vivado: command not found`

```bash
echo 'source /opt/Xilinx/Vivado/2023.2/settings64.sh' >> ~/.bashrc
source ~/.bashrc
```

### ❌ `Could not find local file ...`

`recreate_project.tcl` ссылается на файл, которого нет. Проверьте, что все пути из шапки скрипта существуют. Если файл переехал — перегенерируйте скрипт и пропатчьте.

### ❌ `ERROR: Project file does not exist`

Сборка упала на `recreate_project.tcl` — смотрите лог выше.

### ❌ После `git clone` не находится `.xci`

IP остался внутри `.srcs/`, который игнорируется. Вынесите его наружу (в Vivado Tcl при открытом проекте):

```tcl
file mkdir ip/clk_wiz_0
file copy -force qspi_qpi.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0.xci ip/clk_wiz_0/
remove_files [get_files *clk_wiz_0.xci]
add_files -fileset sources_1 -norecurse ip/clk_wiz_0/clk_wiz_0.xci
set_property -name "generate_files_for_reference" -value "0" -objects [get_files *clk_wiz_0.xci]
set_property -name "registered_with_manager" -value "1" -objects [get_files *clk_wiz_0.xci]
```

Проверка:

```tcl
get_property NAME [get_files *clk_wiz_0.xci]
```
Должно вернуть путь с `.../ip/clk_wiz_0/clk_wiz_0.xci`. Затем — перегенерировать `recreate_project.tcl` и пропатчить.

### ❌ `WARNING: [Vivado 12-818] No files matched '*.bd'`

Норма для этого проекта — Block Design отсутствует. Игнорируйте.

### ❌ `WARNING: [Vivado-projutils-10] Found source(s) that were local or imported...`

Информационное. Список файлов — в шапке `recreate_project.tcl`. Убедитесь, что все они реально лежат в `rtl_dir/`, `const/`, `ip/` и коммитятся. Если в списке есть `*.srcs/...` — вынесите соответствующие файлы наружу (см. `.xci` выше).

### ❌ `can't read "origin_dir": no such variable`

Вы выполнили фрагмент скрипта в Tcl-консоли, где `origin_dir` не определена. Либо запускайте скрипт целиком (`vivado -mode batch -source recreate_project.tcl`), либо задайте переменную вручную:

```tcl
set origin_dir "/path/to/qspi_qpi/fpga/vivado"
```

### ❌ `extra characters after close-quote`

Вы вставили `sed ... 's|...'` в **Tcl-консоль Vivado**. Tcl не понимает одинарные кавычки как разделитель — это команда для **bash**. Выполняйте `sed` в обычном терминале.

### ❌ ILA не показывает сигналы

1. Пересобран ли битстрим после Set up Debug?
2. Подключён ли `.clk` ILA к реальному клоку?
3. Настроен ли триггер (Trigger Setup)?
4. Нажата ли **Run Trigger** (▶)?

### ❌ Set up Debug не показывает сигналы

Не открыт синтезированный дизайн, или синтез не выполнен. Порядок: `Run Synthesis` → `Open Synthesized Design` → `Set up Debug`.

### ❌ `git push` отклонён (`fetch first`)

На GitHub уже есть коммиты (README/LICENSE). Подтяните и перебазируйте:

```bash
git pull --rebase origin main
# при необходимости: --allow-unrelated-histories
git push -u origin main
```

---

## 🔄 Типичный рабочий цикл

```
┌──────────────────────────────────────────────────────────┐
│ 1. git pull                                              │
├──────────────────────────────────────────────────────────┤
│ 2. Правки в rtl_dir/, const/                             │
├──────────────────────────────────────────────────────────┤
│ 3. (если менялась структура / IP / ILA):                 │
│    → write_project_tcl -force -no_copy_sources \         │
│        -paths_relative_to . recreate_project.tcl         │
│    → два sed-патча (origin_dir, create_project)          │
├──────────────────────────────────────────────────────────┤
│ 4. ./build.sh                                            │
├──────────────────────────────────────────────────────────┤
│ 5. Hardware Manager → Program Device → top_qspi_test.bit │
├──────────────────────────────────────────────────────────┤
│ 6. (если есть ILA) Trigger Setup → Run Trigger           │
├──────────────────────────────────────────────────────────┤
│ 7. Анализ осциллограмм                                   │
└──────────────────────────────────────────────────────────┘
```

---

## 📞 Ссылки

- **Vivado Documentation:** [UG893 (Using the Vivado IDE)](https://docs.xilinx.com/r/en-US/ug893-vivado-ide)
- **Tcl Commands Reference:** [UG835](https://docs.xilinx.com/r/en-US/ug835-vivado-tcl-commands)
- **ILA User Guide:** [PG172](https://docs.xilinx.com/r/en-US/pg172-ila)
- **Set up Debug:** [UG908](https://docs.xilinx.com/r/en-US/ug908-vivado-programming-debugging)
- **Clocking Wizard:** [PG065](https://docs.xilinx.com/r/en-US/pg065-clk-wiz)

---

*Последнее обновление: декабрь 2026*