vlib work

vlog bin2gray.v
vlog gray2bin.v
vlog double_ff_sync.v
vlog gray_enc_sync.v
vlog gray_enc_sync_tb.v

vsim -voptargs=+acc work.gray_enc_sync_tb

add wave -position insertpoint sim:/gray_enc_sync_tb/*
add wave -position insertpoint sim:/gray_enc_sync_tb/dut/gray_tx
add wave -position insertpoint sim:/gray_enc_sync_tb/dut/gray_rx

run -all