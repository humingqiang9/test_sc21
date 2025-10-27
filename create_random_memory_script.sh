#!/bin/bash

# 生成随机文件名的函数
generate_random_filename() {
    local prefix="memory_check_"
    local suffix=".sh"
    local random_string=$(cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 8 | head -n 1)
    echo "${prefix}${random_string}${suffix}"
}

# 内存检查脚本内容
MEMORY_SCRIPT_CONTENT="#!/bin/bash

# 检查系统内存使用情况的脚本
echo \"系统内存使用情况报告\"
echo \"生成时间: \$(date)\"
echo \"----------------------------------------\"

# 显示总内存、已用内存、可用内存
free -h

echo \"----------------------------------------\"
echo \"内存使用百分比详情:\"

# 获取内存使用百分比（不包含标题行）
MEMORY_USAGE=\$(free | grep Mem | awk '{printf(\"%.2f%%\", \$3/\$2 * 100.0)}')
echo \"内存使用率: \$MEMORY_USAGE\"

echo \"----------------------------------------\"
echo \"详细内存信息:\"
cat /proc/meminfo | head -10

echo \"----------------------------------------\"
echo \"完成内存检查\""

# 生成随机文件名
RANDOM_FILENAME=$(generate_random_filename)

# 将脚本内容写入随机命名的文件
echo "$MEMORY_SCRIPT_CONTENT" > "$RANDOM_FILENAME"

# 设置脚本执行权限
chmod +x "$RANDOM_FILENAME"

echo "内存检查脚本已创建: $RANDOM_FILENAME"
echo "现在运行该脚本来检查内存使用情况..."
echo

# 运行生成的脚本
./"$RANDOM_FILENAME"