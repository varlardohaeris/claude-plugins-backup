#!/bin/bash
# 解压 plugins 备份到 ~/.claude 目录

# 获取脚本所在目录
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 查找 tar.gz 文件
TAR_FILE=$(ls -t "${SCRIPT_DIR}"/plugins_backup_*.tar.gz 2>/dev/null | head -1)

if [ -z "$TAR_FILE" ]; then
    echo "错误: 找不到 plugins_backup_*.tar.gz 文件"
    exit 1
fi

echo "找到备份文件: $(basename "$TAR_FILE")"

# 创建 ~/.claude 目录（如果不存在）
mkdir -p ~/.claude

# 解压到 ~/.claude 目录
echo "正在解压到 ~/.claude ..."
tar -xzf "$TAR_FILE" -C ~/.claude

echo "解压完成！"
echo "plugins 目录已安装到 ~/.claude/plugins"
