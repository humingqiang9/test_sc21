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
grep -E 'MemTotal|MemFree|MemAvailable|Buffers|Cached|SwapTotal|SwapFree' /proc/meminfo

echo ""
echo "内存使用率："
echo "============"

# 使用awk计算并显示内存使用百分比（避免使用bc命令）
mem_info=$(free | awk 'NR==2{printf "%.0f", $3/$2 * 100.0}')
echo "内存使用率: ${mem_info}%"

echo ""
echo "完成检查。"