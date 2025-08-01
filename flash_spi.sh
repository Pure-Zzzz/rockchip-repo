#!/bin/bash

# 检查SPI镜像文件
if [ ! -f "./rkspi_loader.img" ]; then
    echo "错误：未找到rkspi_loader.img"
    exit 1
fi

# 开始烧录
echo "正在烧录SPI..."
sudo dd if=./rkspi_loader.img of=/dev/mtdblock0 conv=notrunc status=progress

# 烧录完成提示
echo -e "\n烧录完成，系统将在5秒后自动重启..."
echo "按 Ctrl+C 取消重启"
sleep 5
sudo reboot
