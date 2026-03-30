#!/usr/bin/bash

# PDF文档快速翻译工具 - 一键启动脚本
# 使用方法: ./quick_start.sh "文件名1.pdf" "文件名2.pdf"

set -e  # 遇到错误立即退出

echo "=========================================="
echo "   PDF文档翻译工具 - 快速启动"
echo "=========================================="
echo ""

# 检查参数
if [ $# -eq 0 ]; then
    echo "❌ 错误: 请指定要处理的PDF文件"
    echo "用法: ./quick_start.sh 文件1.pdf 文件2.pdf ..."
    exit 1
fi

# 显示要处理的文件
echo "📄 将处理以下文件:"
for pdf in "$@"; do
    if [ -f "$pdf" ]; then
        echo "  ✓ $pdf"
    else
        echo "  ✗ $pdf (文件不存在)"
    fi
done
echo ""

# 检查依赖
echo "🔍 检查依赖..."
if ! python3 -c "import pdfplumber" 2>/dev/null; then
    echo "⚠️  pdfplumber未安装,正在安装..."
    pip3 install pdfplumber -q
    echo "✓ 安装完成"
else
    echo "✓ pdfplumber已安装"
fi
echo ""

# 创建临时提取脚本
EXTRACT_SCRIPT=$(cat <<'EOF'
import sys
import pdfplumber
from pathlib import Path

def extract_text(pdf_path):
    try:
        with pdfplumber.open(pdf_path) as pdf:
            text = []
            for page_num, page in enumerate(pdf.pages, 1):
                page_text = page.extract_text()
                if page_text:
                    text.append(f"\n--- Page {page_num} ---\n")
                    text.append(page_text)
            return "\n".join(text)
    except Exception as e:
        print(f"❌ 提取失败: {e}", file=sys.stderr)
        return ""

for pdf_path in sys.argv[1:]:
    if Path(pdf_path).exists():
        print(f"\n处理: {pdf_path}")
        text = extract_text(pdf_path)
        if text:
            output_file = Path(pdf_path).stem + ".txt"
            with open(output_file, 'w', encoding='utf-8') as f:
                f.write(text)
            print(f"✓ 已保存到: {output_file}")
            print(f"✓ 字符数: {len(text):,}")
    else:
        print(f"✗ 文件不存在: {pdf_path}")
EOF
)

# 运行提取
echo "📥 提取PDF文本..."
echo ""
python3 -c "$EXTRACT_SCRIPT" "$@"
echo ""

# 显示结果
echo "=========================================="
echo "✅ 提取完成!"
echo "=========================================="
echo ""
echo "📊 结果统计:"
for pdf in "$@"; do
    txt_file="${pdf%.pdf}.txt"
    if [ -f "$txt_file" ]; then
        size=$(wc -c < "$txt_file")
        echo "  $(basename "$pdf") → $(basename "$txt_file") (${size} 字符)"
    fi
done
echo ""
echo "💡 下一步:"
echo "  1. 查看 .txt 文件内容"
echo "  2. 使用AI或手动翻译成中文"
echo "  3. 参考 README.md 了解完整流程"
echo ""
