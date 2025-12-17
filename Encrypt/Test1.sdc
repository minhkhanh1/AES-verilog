# ============================================
# TimeQuest SDC Constraints for shiftRows
# ============================================

# 1. Tạo virtual clock với chu kỳ 20ns (tương đương 50 MHz)
create_clock -name virtual_clk -period 20.0

# 2. Gán input delay (ví dụ dữ liệu từ ngoại vi đến FPGA)
set_input_delay -clock virtual_clk 2.0 [get_ports in]

# 3. Gán output delay (dữ liệu đi ra khỏi FPGA)
set_output_delay -clock virtual_clk 2.0 [get_ports shifted]

# 4. (Tuỳ chọn) Gỡ bỏ path input → output nếu bạn chỉ cần đo độ trễ đơn thuần
# (không khuyến khích nếu muốn đo toàn bộ critical path)
# set_false_path -from [get_ports in] -to [get_ports shifted]

# 5. (Tuỳ chọn) Gán giới hạn max delay
set_max_delay 20.0 -from [get_ports in] -to [get_ports shifted]
