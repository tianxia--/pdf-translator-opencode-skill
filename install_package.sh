#!/bin/bash

# 方案2: 创建Python包并通过pip安装

set -e

echo "=========================================="
echo "   PDF翻译工具 - Python包安装"
echo "=========================================="
echo ""

# 创建包目录结构
PKG_DIR="$HOME/.local/pdftools"
mkdir -p "$PKG_DIR"

# 复制核心工具
cat > "$PKG_DIR/__init__.py" <<'EOF'
"""PDF翻译工具包"""
__version__ = "1.0.0"
EOF

cat > "$PKG_DIR/translator.py" <<'EOF'
"""PDF文本提取模块"""
import pdfplumber
from pathlib import Path

def extract_text(pdf_path: str, output_file: str = None) -> str:
    """从PDF提取文本"""
    text = []
    try:
        with pdfplumber.open(pdf_path) as pdf:
            for page_num, page in enumerate(pdf.pages, 1):
                page_text = page.extract_text()
                if page_text:
                    text.append(f"\n--- Page {page_num} ---\n")
                    text.append(page_text)

        result = "\n".join(text)

        if output_file:
            with open(output_file, 'w', encoding='utf-8') as f:
                f.write(result)

        return result
    except Exception as e:
        raise Exception(f"提取失败: {e}")
EOF

# 创建命令行工具
cat > "$PKG_DIR/pdf-extract.py" <<'EOF'
#!/usr/bin/env python3
"""PDF文本提取命令行工具"""
import sys
sys.path.insert(0, '/Users/pengfei.chen/.local/pdftools')

from translator import extract_text
import argparse

def main():
    parser = argparse.ArgumentParser(description='从PDF提取文本')
    parser.add_argument('pdf_files', nargs='+', help='PDF文件')
    parser.add_argument('-o', '--output', help='输出文件')

    args = parser.parse_args()

    for pdf_file in args.pdf_files:
        try:
            print(f"处理: {pdf_file}")
            output_file = args.output if args.output else pdf_file.replace('.pdf', '.txt')
            text = extract_text(pdf_file, output_file)
            print(f"✓ 已保存到: {output_file}")
            print(f"✓ 字符数: {len(text):,}")
        except Exception as e:
            print(f"❌ {e}", file=sys.stderr)

if __name__ == "__main__":
    main()
EOF

chmod +x "$PKG_DIR/pdf-extract.py"

# 创建可执行脚本
cat > "$HOME/bin/pdf-extract" <<'EOF'
#!/bin/bash
python3 ~/.local/pdftools/pdf-extract.py "$@"
EOF

chmod +x "$HOME/bin/pdf-extract"

# 创建本地bin目录（如果不存在）
mkdir -p "$HOME/bin"

echo "✓ Python包已创建: ~/.local/pdftools"
echo "✓ 命令行工具: ~/bin/pdf-extract"

# 检查PATH
if [[ ":$PATH:" != *":$HOME/bin:"* ]]; then
    echo ""
    echo "⚠️  需要将 ~/bin 添加到PATH"
    echo 'export PATH="$HOME/bin:$PATH"' >> ~/.zshrc
    echo "✓ 已添加到 ~/.zshrc"
    echo "请运行: source ~/.zshrc"
fi

echo ""
echo "📋 使用方法:"
echo "  pdf-extract file.pdf"
echo "  pdf-extract *.pdf"
echo ""
echo "✅ 安装完成!"
