# ============================================================
# Fayl: vsim_qspi_wave.do
# Nastrojka voln dlya testbencha tb_qspi_slave_qpi444
# ============================================================

onerror {resume}
quietly WaveActivateNextPane {} 0

# -------------------- Signaly urovnya testbencha --------------------
add wave -noupdate -divider {Testbench top}
add wave -noupdate /tb_qspi_slave_qpi444/sck
add wave -noupdate /tb_qspi_slave_qpi444/cs_n
add wave -noupdate -radix hexadecimal /tb_qspi_slave_qpi444/qd
add wave -noupdate -radix hexadecimal /tb_qspi_slave_qpi444/qd_tb_out
add wave -noupdate /tb_qspi_slave_qpi444/qd_tb_oe
add wave -noupdate -radix hexadecimal /tb_qspi_slave_qpi444/buf_addr
add wave -noupdate -radix hexadecimal /tb_qspi_slave_qpi444/buf_rdata
add wave -noupdate /tb_qspi_slave_qpi444/frame_done
add wave -noupdate -radix hexadecimal /tb_qspi_slave_qpi444/rx_nib
add wave -noupdate /tb_qspi_slave_qpi444/err_cnt
add wave -noupdate /tb_qspi_slave_qpi444/i

# -------------------- Vnutrennie signaly DUT --------------------
add wave -noupdate -divider {DUT internal}
add wave -noupdate /tb_qspi_slave_qpi444/dut/state
add wave -noupdate /tb_qspi_slave_qpi444/dut/nib_cnt
add wave -noupdate /tb_qspi_slave_qpi444/dut/addr_nib_cnt
add wave -noupdate -radix hexadecimal /tb_qspi_slave_qpi444/dut/cmd_shift
add wave -noupdate -radix hexadecimal /tb_qspi_slave_qpi444/dut/addr_shift
add wave -noupdate /tb_qspi_slave_qpi444/dut/word_cnt
add wave -noupdate /tb_qspi_slave_qpi444/dut/byte_cnt
add wave -noupdate -radix hexadecimal /tb_qspi_slave_qpi444/dut/buf_rdata_IBUF
add wave -noupdate -radix hexadecimal /tb_qspi_slave_qpi444/dut/qd_IBUF
add wave -noupdate /tb_qspi_slave_qpi444/dut/qd_oe
add wave -noupdate -radix hexadecimal /tb_qspi_slave_qpi444/dut/qd_out

TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 200
configure wave -valuecolwidth 80
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ns} {10000 ns}
