# OpenCode PDF Translator Skill

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![OpenCode](https://img.shields.io/badge/OpenCode-Compatible-blue)](https://opencode.ai)

An OpenCode skill for extracting text from PDF files and generating structured Chinese summaries with translation capabilities.

## Features

✅ **No information loss** - Extracts all text and preserves critical data  
✅ **Structured output** - Clear hierarchy with markdown formatting  
✅ **Verifiable results** - Provides quality checklist  
✅ **Multi-document support** - Batch processing capability  
✅ **Auto dependency management** - Installs required tools  
✅ **Multiple output formats** - Text extraction + markdown summary

## What It Does

This skill helps you process PDF documents by:

1. **Extract text** from PDF files using Python 3 and pdfplumber
2. **Analyze document structure** to identify key sections, chapters, and content types
3. **Generate structured Chinese summaries** that preserve all critical information
4. **Support various document types**: technical specifications, business contracts, user manuals, project proposals
5. **Provide translation strategies**:
   - Full translation: complete translation maintaining original format
   - Summary translation: structured summary preserving key information (recommended)
   - Hybrid mode: detailed translation for core chapters, summaries for appendices

## Installation

### Method 1: Manual Installation

1. Clone this repository:
```bash
git clone https://github.com/tianxia--/pdf-translator-opencode-skill.git
```

2. Copy the skill to your OpenCode skills directory:
```bash
cp -r pdf-translator-opencode-skill ~/.config/opencode/skills/pdf-translator
```

3. Verify installation by starting OpenCode and checking available skills.

### Method 2: Quick Installation (One-liner)

```bash
git clone https://github.com/tianxia--/pdf-translator-opencode-skill.git ~/.config/opencode/skills/pdf-translator
```

## Usage

### Basic Usage

Start OpenCode in your project directory:
```bash
opencode
```

Then use the skill:
```
Use pdf-translator to process these PDF files
```

### Examples

**Extract and analyze:**
```
Use pdf-translator to process this PDF file
```

**Translate with specific strategy:**
```
Translate this technical PDF, use summary translation
```

**Batch process:**
```
Batch translate these PDFs in the Downloads folder
```

## Included Tools

This skill includes the following helper scripts:

- **`extract_pdf.py`** - Extract text content from PDF files
- **`analyze_documents.py`** - Analyze document structure and identify key sections
- **`document_translator.py`** - Generate structured Chinese summaries
- **`install.sh`** - Quick installation script for dependencies
- **`install_package.sh`** - Install required Python packages
- **`pdf-translate`** - Command-line interface for translation
- **`quick_start.sh`** - Quick start guide for new users

All scripts are automatically used by the skill when processing PDFs.

## Requirements

- Python 3 (usually available on most systems)
- pdfplumber package (auto-installed by the skill)
- Read/write permissions in target directory

## Workflow

### Phase 1: Extraction
1. Check and install pdfplumber if needed
2. Extract text from PDF using Python script
3. Save extracted text to `.txt` file
4. Report character count and preview

### Phase 2: Analysis
1. Read extracted text
2. Identify document type (technical, business, manual, etc.)
3. Extract key sections (overview, requirements, deliverables, KPIs, appendices)
4. Analyze structure and hierarchy

### Phase 3: Translation
1. Choose translation strategy based on document type
2. Create structured Chinese summary preserving all critical information
3. Save translation as `.md` file
4. Provide quality checklist

## Output Files

When processing PDFs, the skill creates:
- `<filename>.txt` - Extracted text for reference
- `中文翻译总结.md` - Structured Chinese summary (or user-specified name)
- `document_translator.py` - Reusable translation tool

## Translation Strategies

### Technical Documents (Recommended)
Focus on:
- Project background and objectives
- Scope and tasks
- Technical requirements and architecture
- Deliverables checklist
- Timelines and milestones
- KPIs and penalty mechanisms
- Appendix summaries

**Strategy**: Detailed summary, preserve all numbers/dates/terms

### Business Contracts
Focus on:
- Contract parties
- Service scope
- Payment terms
- Liability clauses
- Dispute resolution
- Appendices

**Strategy**: Complete translation of legal clauses, careful with terminology

### User Manuals
Focus on:
- Product overview
- Quick start
- Feature descriptions
- FAQ
- Troubleshooting

**Strategy**: Complete translation, keep operational steps clear

## Quality Assurance

Before delivering translation, the skill verifies:
- [ ] Completeness: No critical sections missed
- [ ] Accuracy: Numbers, dates, amounts are correct
- [ ] Consistency: Terminology is uniform
- [ ] Readability: Chinese flows naturally
- [ ] Format: Clear hierarchy and structure
- [ ] Appendices: Include appendix summaries
- [ ] Keywords: All important terms preserved
- [ ] Disclaimer: Add translation note

## Limitations

- PDFs with images require OCR (not currently implemented)
- Scanned documents may have poor text extraction
- Complex layouts might need manual adjustment
- Very large files (>500KB) processed in chunks

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Support

For issues and questions:
- Open an issue on GitHub
- Join the [OpenCode Discord](https://opencode.ai/discord)

## Acknowledgments

- Built for [OpenCode](https://opencode.ai)
- Uses [pdfplumber](https://github.com/jsvine/pdfplumber) for PDF text extraction

---

**Made with ❤️ for the OpenCode community**
