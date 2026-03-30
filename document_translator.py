"""
文档翻译和分析工具
用于PDF文档的提取、分析和中文总结翻译
"""

import pdfplumber
import json
from pathlib import Path
from typing import List, Tuple
import re


class DocumentTranslator:
    """PDF文档翻译分析器"""

    def __init__(self, pdf_paths: List[str]):
        """
        初始化文档翻译器

        Args:
            pdf_paths: PDF文件路径列表
        """
        self.pdf_paths = pdf_paths
        self.extracted_texts = []

    def extract_text_from_pdf(self, pdf_path: str) -> str:
        """
        从PDF文件中提取文本

        Args:
            pdf_path: PDF文件路径

        Returns:
            提取的文本内容
        """
        text = []
        try:
            with pdfplumber.open(pdf_path) as pdf:
                for page_num, page in enumerate(pdf.pages, 1):
                    page_text = page.extract_text()
                    if page_text:
                        text.append(f"\n--- Page {page_num} ---\n")
                        text.append(page_text)
            return "\n".join(text)
        except Exception as e:
            print(f"❌ 提取失败 {pdf_path}: {e}")
            return ""

    def extract_all(self) -> None:
        """提取所有PDF文件的文本"""
        for pdf_file in self.pdf_paths:
            print(f"\n{'=' * 80}")
            print(f"处理中: {pdf_file}")
            print(f"{'=' * 80}\n")

            text = self.extract_text_from_pdf(pdf_file)
            if text:
                # 保存到文本文件
                output_file = Path(pdf_file).stem + ".txt"
                with open(output_file, "w", encoding="utf-8") as f:
                    f.write(text)

                self.extracted_texts.append(
                    {"source": pdf_file, "text_file": output_file, "length": len(text)}
                )

                print(f"✓ 文本已提取到: {output_file}")
                print(f"✓ 总字符数: {len(text)}")
                print(f"\n前500字符预览:\n{text[:500]}")
            else:
                print(f"✗ 提取失败")

    def analyze_structure(self, text: str) -> List[Tuple[str, str]]:
        """
        分析文档结构,提取主要章节

        Args:
            text: 文档文本

        Returns:
            章节标题和内容列表
        """
        sections = []

        # 常见章节标题模式
        section_patterns = [
            r"1\. ACRONYMS.*?(?=\d+\. )",
            r"2\. INTRODUCTION.*?(?=\d+\. )",
            r"3\. .*?SCOPE OF SERVICES.*?(?=\d+\. )",
            r"4\. .*?REQUIREMENTS.*?(?=\d+\. )",
            r"5\. .*?REQUIREMENTS.*?(?=\d+\. )",
            r"APPENDIX.*?(?=\Z|$)",
        ]

        for pattern in section_patterns:
            match = re.search(pattern, text, re.IGNORECASE | re.DOTALL)
            if match:
                content = match.group(0).strip()
                # 提取章节标题
                title_match = re.search(r"^([^:\n]+)", content)
                title = title_match.group(1).strip() if title_match else "未知章节"
                sections.append((title, content))

        return sections

    def generate_summary_structure(self) -> dict:
        """
        生成总结结构的框架

        Returns:
            总结结构字典
        """
        structure = {
            "文档概述": {"文档类型": "", "项目名称": "", "页数": "", "主要参与者": []},
            "项目背景": {"发起方": [], "目标": [], "现状": ""},
            "项目范围": {"主要任务": [], "时间表": {}, "交付物": []},
            "技术要求": {"架构标准": [], "合规要求": [], "集成需求": []},
            "附录": [],
        }
        return structure

    def save_analysis(self, output_file: str = "文档分析报告.json") -> None:
        """
        保存分析结果

        Args:
            output_file: 输出文件名
        """
        analysis = {
            "文档列表": self.pdf_paths,
            "提取的文本文件": [item["text_file"] for item in self.extracted_texts],
            "统计信息": self.extracted_texts,
            "总结结构": self.generate_summary_structure(),
        }

        with open(output_file, "w", encoding="utf-8") as f:
            json.dump(analysis, f, ensure_ascii=False, indent=2)

        print(f"\n✓ 分析报告已保存到: {output_file}")


def main():
    """主函数示例"""
    # 使用示例
    pdf_files = [
        "1153-25 - Scope of Services.pdf",
        "1153-25 - Annexures 1 ~ 7 to Scope of Services.pdf",
    ]

    translator = DocumentTranslator(pdf_files)

    # 步骤1: 提取文本
    print("步骤1: 从PDF提取文本")
    translator.extract_all()

    # 步骤2: 分析结构
    print("\n步骤2: 分析文档结构")
    for doc_info in translator.extracted_texts:
        with open(doc_info["text_file"], "r", encoding="utf-8") as f:
            text = f.read()
        sections = translator.analyze_structure(text)
        print(f"\n{doc_info['source']} 主要章节:")
        for title, content in sections:
            preview = content[:200] + "..." if len(content) > 200 else content
            print(f"  【{title}】")
            print(f"    {preview}")

    # 步骤3: 保存分析
    print("\n步骤3: 保存分析结果")
    translator.save_analysis()


if __name__ == "__main__":
    main()
