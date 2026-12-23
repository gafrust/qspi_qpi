create_clock -period 20.000 -name sys_clk [get_ports sys_clk]

set_property PACKAGE_PIN N11 [get_ports sys_clk]





set_property PACKAGE_PIN A7 [get_ports rx]
set_property PACKAGE_PIN B5 [get_ports tx]
set_property PACKAGE_PIN E6 [get_ports led]
set_property PACKAGE_PIN J4 [get_ports dir]




set_property IOSTANDARD LVCMOS33 [get_ports sys_clk]





set_property IOSTANDARD LVCMOS33 [get_ports rx]
set_property IOSTANDARD LVCMOS33 [get_ports tx]
set_property IOSTANDARD LVCMOS33 [get_ports led]
set_property IOSTANDARD LVCMOS33 [get_ports dir]




set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]




#set_property IOSTANDARD LVCMOS33 [get_ports rst_n]
#set_property PACKAGE_PIN K5 [get_ports rst_n]



