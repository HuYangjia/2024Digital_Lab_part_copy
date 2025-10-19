a_in = 0x89AB_CDEF  # 输入的补码字面
b_in = 0x0000_0020  # 输入的补码字面
if a_in >> 31:
    a_real = -(0x1_0000_0000 - a_in)  # 输入的有符号数
else:
    a_real = a_in

if b_in >> 31:
    b_real = -(0x1_0000_0000 - b_in)  # 输入的有符号数
else:
    b_real = b_in

c_real = a_real * b_real
if c_real < 0:
    c_out = 0x1_0000_0000_0000_0000 + c_real  # 输出的补码字面
else:
    c_out = c_real
c_str = hex(c_out)
print("有符号乘 补码字面" + c_str);
print("有符号乘 真实值" + hex(c_real));
print("无符号乘 0x" + hex(a_in * b_in)[2:].zfill(16));