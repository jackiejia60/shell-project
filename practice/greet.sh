# 1. use general veriable
my_role="Shell Master"
echo "my goul is become a: $my_role"

# 2. receive parameter from command line
echo "hello, $1! 今天在跑的脚本叫: $0"
echo "你一共给这个脚本传入了 $# 个参数."

# 3. 观察 $? 的神奇魔力
echo "--- 状态检查 ---"
ls一个绝对不存在的文件 2> /dev/null
echo "刚才故意报错的命令, 执行状态 (\$?) 是:$?"

ls greet.sh > /dev/null
echo "刚才成功执行的命令，执行状态（\$?）是：$?"
