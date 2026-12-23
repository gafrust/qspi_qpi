# ============================================================
# Скрипт синтеза и генерации нетлиста для модуля uart_top
# Платформа: xc7a35tftg256-1, Vivado 2023.2
# ============================================================

set partname xc7a35tftg256-1
set module qspi_slave_qpi444

# Создаём проект в текущей папке (там, где лежит скрипт)
create_project -force $module . -part $partname

# Добавляем все RTL-файлы из папки ../rtl
# Используем glob для автоматического добавления всех .v и .sv
add_files [glob ../rtl/*.v ../rtl/*.sv]

# Если есть файл ограничений (XDC) – раскомментируйте и укажите путь
# add_files constraints.xdc

# Запускаем синтез
synth_design -top $module -part $partname

# Сохраняем checkpoint после синтеза (опционально)
write_checkpoint -force -noxdef $module.dcp

# ------ Полный маршрут (оптимизация, размещение, трассировка) ------
opt_design
place_design
phys_opt_design
route_design

# Сохраняем routed checkpoint
write_checkpoint -force $module-routed.dcp

# ------ Генерация нетлиста для симуляции (функциональный) ------
# Файл появится в ./verilog/$module.v (относительно папки скрипта)
#write_verilog -force ./verilog/$module.v 
write_verilog -force -mode timesim ./verilog/qspi_qpi_netlist.v
#write_verilog -force -mode funcsim ./verilog/uart_top_netlist.v -mode funcsim 

# (Опционально) Отчёты по ресурсам и таймингу
# report_utilization -file $module-util.txt
# report_timing_summary -file $module-timing.txt

# Закрыть проект (чтобы не засорять память)
close_project

puts "=== Генерация нетлиста завершена. Файл: ./verilog/uart_top_netlist.v ==="
