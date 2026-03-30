import re


def extract_sections_from_text(text):
    """提取文档的主要章节和关键信息"""
    sections = []

    # 提取目录
    contents_match = re.search(r"Contents\s*([\s\S]*?)(?=\d+\. )", text)
    if contents_match:
        sections.append(("目录", contents_match.group(1).strip()))

    # 提取缩略词和标准
    acronyms_match = re.search(
        r"1\. ACRONYMS, ABBREVIATIONS & STANDARDS([\s\S]*?)(?=\d+\. )", text
    )
    if acronyms_match:
        sections.append(("缩略词和标准", acronyms_match.group(1).strip()))

    # 提取项目背景和概述
    intro_match = re.search(r"2\. INTRODUCTION([\s\S]*?)(?=\d+\. )", text)
    if intro_match:
        sections.append(("项目介绍", intro_match.group(1).strip()))

    # 提取服务范围
    scope_match = re.search(
        r"3\. AD MOBILITY MAAS PLATFORM- SCOPE OF SERVICES([\s\S]*?)(?=\d+\. )", text
    )
    if scope_match:
        sections.append(("服务范围", scope_match.group(1).strip()))

    return sections


# 读取两个文档
with open("1153-25 - Scope of Services.txt", "r", encoding="utf-8") as f:
    doc1_text = f.read()

with open(
    "1153-25 - Annexures 1 ~ 7 to Scope of Services.txt", "r", encoding="utf-8"
) as f:
    doc2_text = f.read()

# 提取主要章节
doc1_sections = extract_sections_from_text(doc1_text)
doc2_sections = extract_sections_from_text(doc2_text)

print("文档1主要章节:")
for title, content in doc1_sections:
    print(f"\n【{title}】")
    print(content[:500] + "..." if len(content) > 500 else content)

print("\n\n文档2主要章节:")
for title, content in doc2_sections:
    print(f"\n【{title}】")
    print(content[:500] + "..." if len(content) > 500 else content)
