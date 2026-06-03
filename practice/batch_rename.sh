#!/usr/bin/env bash

echo "=== 任务1:批量输出当前目录下的.txt文件==="
#*.txt 是一种通配符,代表当前目录下所有以.txt结尾的文件
for file in *.txt; do 
   echo "发现了文本文件:$file"
done 
echo -e "\n=== 任务2:批量给文件添加前缀 ==="
for file in *.txt; do
  #安全好习惯:先判断他是一个存在的文件, 防止通配符匹配失败
  if [ -f "$file" ]; then
    new_name="2026_$file"
    echo "正在将$file崇敏吗为 $new_name..."
    #真正执行改名操作
    mv "$file" "$new_name"
  fi
done
