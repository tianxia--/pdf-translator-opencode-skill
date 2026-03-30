---
name: pdf-translator
description: Extract text from PDF files and translate/document analysis with structured Chinese summaries
license: MIT
compatibility: opencode
metadata:
  category: document-processing
  languages: python
  tools: pdfplumber
  workflow: extract-analyze-translate
---

## What I do

I help you process PDF documents by:

1. **Extract text** from PDF files using python3 and pdfplumber
2. **Analyze document structure** to identify key sections, chapters, and content types
3. **Generate structured Chinese summaries** that preserve all critical information without data loss
4. **Support various document types**: technical specifications, business contracts, user manuals, project proposals
5. **Provide translation strategies**:
   - Full translation: complete translation maintaining original format
   - Summary translation: structured summary preserving key information (recommended)
   - Hybrid mode: detailed translation for core chapters, summaries for appendices

## When to use me

Use me when you need to:
- Analyze or translate PDF documents
- Extract structured information from PDFs
- Create Chinese summaries of technical documents
- Process multiple PDFs in batch
- Understand document structure before deep analysis

## My workflow

### Phase 1: Extraction
1. Check if pdfplumber is installed, install if needed: `pip3 install pdfplumber`
2. Extract text from PDF using python script
3. Save extracted text to `.txt` file for reference
4. Report character count and preview

### Phase 2: Analysis
1. Read extracted text
2. Identify document type (technical, business, manual, etc.)
3. Extract key sections (overview, requirements, deliverables, KPIs, appendices)
4. Analyze structure and hierarchy

### Phase 3: Translation
1. Based on document type and user preference, choose translation strategy
2. Create structured Chinese summary preserving:
   - Project overview and objectives
   - Scope and timelines
   - Technical requirements and standards
   - Deliverables and KPIs
   - All critical numbers, dates, and amounts
   - Appendix summaries
3. Save translation as `.md` file
4. Provide quality checklist

## Key features

✅ **No information loss** - Extracts all text and preserves critical data
✅ **Structured output** - Clear hierarchy with markdown formatting
✅ **Verifiable results** - Provides quality checklist
✅ **Multi-document support** - Batch processing capability
✅ **Auto dependency management** - Installs required tools
✅ **Multiple output formats** - Text extraction + markdown summary

## File locations

When I process PDFs, I:
- Extract to: `<filename>.txt` in same directory
- Save translation to: `中文翻译总结.md` or user-specified name
- Keep tools in: `document_translator.py` for reuse

## Translation strategies

### Technical Documents (recommended)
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

## Usage examples

**User**: "Use pdf-translator to process these PDF files"
**Me**: ✓ Extract text from PDFs
      ✓ Analyze document structure
      ✓ Generate Chinese summary
      ✓ Save to markdown file

**User**: "Translate this technical PDF, use summary translation"
**Me**: ✓ Extract text
      ✓ Identify core sections
      ✓ Create structured summary
      ✓ Preserve all technical details

**User**: "Batch translate these PDFs in the Downloads folder"
**Me**: ✓ Process multiple PDFs
      ✓ Create merged translation document
      ✓ Preserve all critical information

## Quality assurance

Before delivering translation, I verify:
- [ ] Completeness: No critical sections missed
- [ ] Accuracy: Numbers, dates, amounts are correct
- [ ] Consistency: Terminology is uniform
- [ ] Readability: Chinese flows naturally
- [ ] Format: Clear hierarchy and structure
- [ ] Appendices: Include appendix summaries
- [ ] Keywords: All important terms preserved
- [ ] Disclaimer: Add translation note

## Tool requirements

I require:
- Python 3 (usually available)
- pdfplumber package (I install if missing)
- Read/write permissions in target directory

## Notes

- I preserve original English terms in parentheses for technical concepts when helpful
- I add context explanations to aid understanding
- I maintain original document structure for easy reference
- I provide page numbers when citing from source
- I include translation disclaimer at the end

## Limitations

- PDFs with images require OCR (not currently implemented)
- Scanned documents may have poor text extraction
- Complex layouts might need manual adjustment
- Very large files (>500KB) processed in chunks

## Ask clarifying questions when:

- Document type is unclear
- Translation strategy not specified
- Output filename preference needed
- Specific sections require special attention
- User wants to exclude certain content
