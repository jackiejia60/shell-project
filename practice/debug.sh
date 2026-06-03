#!/usr/bin/env bash

# 开启安全与调试三剑客
set -e
set -u
set -x

echo "--- 开始安全测试 ---"

# 测试 1：使用一个未定义的变量（触发 set -u）
# 正常情况下会打印空行并继续，但在 set -u 下会直接报错退出
echo "我的神秘名字是：$ghost_variable"

# 测试 2：故意执行一个错误的命令（触发 set -e）
# 如果脚本能走到这一步，执行这一行时也会立刻断气退出
cat non_existent_file_xyz.txt

echo "--- 如果你看到这一行，说明脚本竟然活到了最后 ---"
