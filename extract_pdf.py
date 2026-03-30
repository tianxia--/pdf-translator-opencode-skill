import pdfplumber
import json


def extract_text_from_pdf(pdf_path):
    """Extract all text from PDF file"""
    text = []
    with pdfplumber.open(pdf_path) as pdf:
        for page_num, page in enumerate(pdf.pages, 1):
            page_text = page.extract_text()
            if page_text:
                text.append(f"\n--- Page {page_num} ---\n")
                text.append(page_text)
    return "\n".join(text)


# Process both PDF files
pdf_files = [
    "1153-25 - Scope of Services.pdf",
    "1153-25 - Annexures 1 ~ 7 to Scope of Services.pdf",
]

for pdf_file in pdf_files:
    print(f"\n{'=' * 80}")
    print(f"Processing: {pdf_file}")
    print(f"{'=' * 80}\n")
    try:
        text = extract_text_from_pdf(pdf_file)
        # Save to text file
        output_file = pdf_file.replace(".pdf", ".txt")
        with open(output_file, "w", encoding="utf-8") as f:
            f.write(text)
        print(f"✓ Text extracted to {output_file}")
        print(f"✓ Total characters: {len(text)}")
        print(f"\nFirst 500 characters preview:\n{text[:500]}")
    except Exception as e:
        print(f"✗ Error: {e}")
