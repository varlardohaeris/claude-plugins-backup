#!/bin/bash
# 打包 plugins 目录为 tar.gz

# 获取当前日期时间
datetime=$(date +"%Y%m%d_%H%M%S")

# 打包文件名
archive_name="plugins_backup_${datetime}.tar.gz"

# 打包 plugins 目录
tar -czf "${archive_name}" plugins/

echo "打包完成: ${archive_name}"
