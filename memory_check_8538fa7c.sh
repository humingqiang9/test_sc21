#!/bin/bash

# 检查系统内存使用情况的脚本

echo "系统内存使用情况："
echo "=================="

# 使用free命令获取内存信息
free -h

echo ""
echo "详细内存信息："
echo "==============="

# 使用/proc/meminfo获取更详细的内存信息
grep -E 'MemTotal|MemFree|MemAvailable|Buffers|Cached' /proc/meminfo

echo ""
echo "内存使用率："
echo "============"

# 计算并显示内存使用百分比
mem_info=$(free | grep Mem)
total_mem=$(echo $mem_info | awk '{print $2}')
used_mem=$(echo $mem_info | awk '{print $3}')
mem_percentage=$(echo "scale=2; $used_mem * 100 / $total_mem" | bc)

echo "内存使用率: $mem_percentage%"

echo ""
echo "完成检查。"