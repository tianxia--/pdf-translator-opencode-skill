#!/bin/bash

# PDF翻译工具全局安装脚本
# 将工具安装到 ~/bin/ 目录，从任何地方都可以调用

set -e

echo "=========================================="
echo "   PDF翻译工具 - 全局安装"
echo "=========================================="
echo ""

# 检查是否已安装
if [ -f "$HOME/bin/pdf-translate" ]; then
    echo "⚠️  工具已安装在: ~/bin/pdf-translate"
    read -p "是否重新安装? (y/N) " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "安装已取消"
        exit 0
    fi
fi

# 创建bin目录
mkdir -p "$HOME/bin"
echo "✓ 创建目录: ~/bin"

# 复制工具
cp "pdf-translate" "$HOME/bin/"
chmod +x "$HOME/bin/pdf-translate"
echo "✓ 安装工具: ~/bin/pdf-translate"

# 检查PATH
if [[ ":$PATH:" != *":$HOME/bin:"* ]]; then
    echo ""
    echo "⚠️  ~/bin 不在PATH中"
    echo ""
    echo "请添加以下行到你的 shell 配置文件:"

    if [[ "$SHELL" == *"zsh"* ]]; then
        echo "  ~/.zshrc:"
        echo '  export PATH="$HOME/bin:$PATH"'
    else
        echo "  ~/.bash_profile 或 ~/.bashrc:"
        echo '  export PATH="$HOME/bin:$PATH"'
    fi

    echo ""
    echo "然后运行: source ~/.zshrc (或 source ~/.bash_profile)"
    echo ""
    read -p "现在就添加到 ~/.zshrc? (y/N) " -n 1 -r
    echo ""

    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo 'export PATH="$HOME/bin:$PATH"' >> ~/.zshrc
        echo "✓ 已添加到 ~/.zshrc"
        echo ""
        echo "请运行: source ~/.zshrc"
    fi
else
    echo "✓ ~/bin 已在PATH中"
fi

# 检查依赖
echo ""
echo "检查依赖..."
if ! python3 -c "import pdfplumber" 2>/dev/null; then
    echo "⚠️  pdfplumber未安装"
    echo "正在安装..."
    pip3 install pdfplumber -q
    echo "✓ pdfplumber已安装"
else
    echo "✓ pdfplumber已安装"
fi

echo ""
echo "=========================================="
echo "✅ 安装完成!"
echo "=========================================="
echo ""
echo "📋 使用方法:"
echo "  pdf-translate file.pdf"
echo "  pdf-translate *.pdf"
echo "  pdf-translate path/to/file.pdf -o output.txt"
echo ""
echo "💡 从任何目录都可以使用!"
echo ""
