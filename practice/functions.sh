#!/usr/bin/env bash
draw_line() {
  echo "---------------------------------"
}

check_file() {
  local filename=$1
  if [ -f "$filename" ]; then
    echo "[ OK ] File '$filename' exists."
  else
    echo "[WARN] File '$filename' NOT found!"
  fi
}

echo "System checking started..."
draw_line # 调用函数:打印第一条线

check_file "hello.sh"
check_file "names.txt"
check_file "missing_ghost_file.cfg"

draw_line

echo "System checking finished."
