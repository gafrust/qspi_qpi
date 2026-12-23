# ============================================================
# top_qspi_test.xdc  для XC7A35TFTG256-1, BANK 35
# Пины из задания: A4, A3, C4, C2, A2, B1, D1, D3
# ============================================================

## --- SCK / CS ---
#set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets {sck_IBUF}]
#set_property -dict {PACKAGE_PIN C4 IOSTANDARD LVCMOS33} [get_ports sck]
#set_property -dict {PACKAGE_PIN A3 IOSTANDARD LVCMOS33} [get_ports cs_n]

## --- QD[3:0] ---
#set_property -dict {PACKAGE_PIN A4 IOSTANDARD LVCMOS33} [get_ports {qd[0]}]
#set_property -dict {PACKAGE_PIN C2 IOSTANDARD LVCMOS33} [get_ports {qd[1]}]
#set_property -dict {PACKAGE_PIN A2 IOSTANDARD LVCMOS33} [get_ports {qd[2]}]
#set_property -dict {PACKAGE_PIN B1 IOSTANDARD LVCMOS33} [get_ports {qd[3]}]

## --- Светодиоды ---
#set_property -dict {PACKAGE_PIN D1 IOSTANDARD LVCMOS33} [get_ports led_frame_done]
#set_property -dict {PACKAGE_PIN D3 IOSTANDARD LVCMOS33} [get_ports led_qd_oe]

## --- Подтяжки ---
#set_property PULLUP   true [get_ports cs_n]
#set_property PULLDOWN true [get_ports sck]
#set_property PULLDOWN true [get_ports {qd[*]}]

## --- Такт SCK 27 МГц (период ~37.037 нс) ---
## Немного округляем вниз, чтобы Vivado считал частоту с запасом:
#create_clock -period 37.000 -name sck_clk [get_ports sck]


#set_property -dict {PACKAGE_PIN N11 IOSTANDARD LVCMOS18} [get_ports clk_50_i]
#create_clock -period 20.000 -name clk_50 [get_ports clk_50_i]
set_property -dict {PACKAGE_PIN N11 IOSTANDARD LVCMOS18} [get_ports clk_50_i]



# --- SCK на C4 (N-сторона SRCC) ---
set_property -dict {PACKAGE_PIN C4 IOSTANDARD LVCMOS33} [get_ports sck]
#set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets {sck_IBUF}]

# --- CS ---
set_property -dict {PACKAGE_PIN A3 IOSTANDARD LVCMOS33} [get_ports cs_n]
# IOB-ограничение для cs_n не нужно; если оно где-то есть - удалите
# set_property IOB FALSE [get_ports cs_n]   ;# при необходимости

# --- QD ---
set_property -dict {PACKAGE_PIN A4 IOSTANDARD LVCMOS33} [get_ports {qd[0]}]
set_property -dict {PACKAGE_PIN C2 IOSTANDARD LVCMOS33} [get_ports {qd[1]}]
set_property -dict {PACKAGE_PIN A2 IOSTANDARD LVCMOS33} [get_ports {qd[2]}]
set_property -dict {PACKAGE_PIN B1 IOSTANDARD LVCMOS33} [get_ports {qd[3]}]

# --- Светодиоды ---
set_property -dict {PACKAGE_PIN D1 IOSTANDARD LVCMOS33} [get_ports led_frame_done]
set_property -dict {PACKAGE_PIN D3 IOSTANDARD LVCMOS33} [get_ports led_qd_oe]

# --- Подтяжки ---
set_property PULLTYPE PULLUP [get_ports cs_n]
set_property PULLTYPE PULLDOWN [get_ports sck]
set_property PULLTYPE PULLDOWN [get_ports {qd[3]}]
set_property PULLTYPE PULLDOWN [get_ports {qd[2]}]
set_property PULLTYPE PULLDOWN [get_ports {qd[1]}]
set_property PULLTYPE PULLDOWN [get_ports {qd[0]}]

# --- Такт 27 МГц ---
#create_clock -period 37.000 -name sck_clk [get_ports sck]


# --- Такт 13.5 МГц ---
create_clock -period 74.07 -name sck_clk [get_ports sck]






create_debug_core u_ila_0 ila
set_property ALL_PROBE_SAME_MU true [get_debug_cores u_ila_0]
set_property ALL_PROBE_SAME_MU_CNT 1 [get_debug_cores u_ila_0]
set_property C_ADV_TRIGGER false [get_debug_cores u_ila_0]
set_property C_DATA_DEPTH 16384 [get_debug_cores u_ila_0]
set_property C_EN_STRG_QUAL false [get_debug_cores u_ila_0]
set_property C_INPUT_PIPE_STAGES 0 [get_debug_cores u_ila_0]
set_property C_TRIGIN_EN false [get_debug_cores u_ila_0]
set_property C_TRIGOUT_EN false [get_debug_cores u_ila_0]
set_property port_width 1 [get_debug_ports u_ila_0/clk]
connect_debug_port u_ila_0/clk [get_nets [list u_clk_wiz/inst/clk_out1]]
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe0]
set_property port_width 4 [get_debug_ports u_ila_0/probe0]
connect_debug_port u_ila_0/probe0 [get_nets [list {qd_IBUF[0]} {qd_IBUF[1]} {qd_IBUF[2]} {qd_IBUF[3]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe1]
set_property port_width 4 [get_debug_ports u_ila_0/probe1]
connect_debug_port u_ila_0/probe1 [get_nets [list {qd_out[0]} {qd_out[1]} {qd_out[2]} {qd_out[3]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe2]
set_property port_width 1 [get_debug_ports u_ila_0/probe2]
connect_debug_port u_ila_0/probe2 [get_nets [list cs_n_IBUF]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe3]
set_property port_width 1 [get_debug_ports u_ila_0/probe3]
connect_debug_port u_ila_0/probe3 [get_nets [list u_slave/frame_done]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe4]
set_property port_width 1 [get_debug_ports u_ila_0/probe4]
connect_debug_port u_ila_0/probe4 [get_nets [list qd_oe]]
set_property C_CLK_INPUT_FREQ_HZ 300000000 [get_debug_cores dbg_hub]
set_property C_ENABLE_CLK_DIVIDER false [get_debug_cores dbg_hub]
set_property C_USER_SCAN_CHAIN 1 [get_debug_cores dbg_hub]
connect_debug_port dbg_hub/clk [get_nets u_ila_0_clk_out1]
