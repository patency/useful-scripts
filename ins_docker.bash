#!/usr/bin/env bash
# =====================================================
# 🐳 一键安装 Docker 脚本 for Ubuntu 22.04 LTS
# 作者: ChatGPT (GPT-5)
# 日期: 2025-10-05
# =====================================================

set -e

echo "=== 🧩 更新系统软件包 ==="
sudo apt update -y
sudo apt install -y ca-certificates curl gnupg lsb-release

echo "=== 🔐 添加 Docker 官方 GPG 密钥 ==="
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | \
    sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg

echo "=== 📦 添加 Docker 官方软件源 ==="
echo \
  "deb [arch=$(dpkg --print-architecture) \
  signed-by=/etc/apt/keyrings/docker.gpg] \
  https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

echo "=== 🚀 安装 Docker 引擎与 Compose 插件 ==="
sudo apt update -y
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

echo "=== ⚙️ 启动并设置 Docker 开机自启 ==="
sudo systemctl enable docker
sudo systemctl start docker

echo "=== 👤 添加当前用户到 docker 组 (免 sudo 运行) ==="
if ! groups $USER | grep -q '\bdocker\b'; then
    sudo usermod -aG docker $USER
    echo "已将 $USER 添加到 docker 组。请重新登录以生效。"
fi

echo "=== 🔍 验证 Docker 是否安装成功 ==="
if docker run --rm hello-world > /dev/null 2>&1; then
    echo "✅ Docker 安装成功并运行正常！"
else
    echo "⚠️ Docker 安装完成，但 hello-world 测试未通过，请检查服务状态："
    echo "    sudo systemctl status docker"
fi

echo "=== 🎉 安装完成！请重新登录后执行 'docker ps' 测试 ==="
