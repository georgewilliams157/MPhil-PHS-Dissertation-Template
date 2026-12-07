# MPhil-PHS-LaTeX-template
LaTeX dissertation template for University of Cambridge MPhil Population Health Sciences.
# Usage details
## Class options
`mphil-cam-dissertation` is a simplified version of the Computer Science Department's `cam-thesis` PhD template. Many features are not needed for MPhil dissertations, and have been removed or replaced in the .cls file. There are only two class options:

### Table of contents
`toc` <- Include a table of contents.

A table of contents is not required in the dissertation handbook, and the default `example.tex` file omits it, but you may wish to include it. You can do this by changing the below line:

`\documentclass[notoc,noloflot]{mphil-cam-dissertation}`

to

`\documentclass[toc,noloflot]{mphil-cam-dissertation}`

in your .tex file.
### Lists of figures and tables
`loflot` <- Include a list of figures and list of tables.

A table of contents is not required in the dissertation handbook, and the default `example.tex` file omits it, but you may wish to include it. You can do this by changing the below line:

`\documentclass[notoc,noloflot]{mphil-cam-dissertation}`

to

`\documentclass[toc,loflot]{mphil-cam-dissertation}`


## Other options
### College coat of arms
All 31 college's coats of arms are included as pdf files in the `CoatsofArms` folder, and the file paths are included and commented out in the `example.tex` file. To choose yours, remove the % from next to the relevant file path command, e.g.

`\coatofarms{CoatsofArms/Clare}`

Alternatively, if all coats of arms are commented out/deleted, none will show on the title page.

N.B. Ensure only one coat of arms file path is uncommented.

### Word count
The `\wordcount{}` command will automatically add the number in the curly brackets to the title page. Alternatively, you can remove this command and simply state the word count in the statement of length.
###
### Date
The `\submissiondate{}` command will add today's date to the title page. This is optional, and deleting the command will remove it.

### Submission notice
The standard dissertation submission notice as required by the dissertation handbook is included at the bottom of the title page by default. If you wish to alter this, the following command will replace the notice with wording of your choice.

`\submissionnotice{Put your alternative submission notice here.}`

### PDF metadata
The following commands specify metadata for the PDF generated. It can be altered and keywords can be added.

`\subjectline{MPhil PHS dissertation}
\keywords{}`

### Acknowledgements
The following command generates an acknowledgement section.

`\acknowledgements{}`


### Self-assessment sheet
The following command generates space to include a self-assessment.

`\selfassess{}`

Plain text can be added here, or alternatively you can use the `pdfpages` package to insert a PDF. 

### Acknowledgements
The following command generates an abstract section.

`\abstract{}`

## How do I count the number of words in my dissertation?
The simplest way is to paste all text included in the word count into a word processor. Alternatively, there is [a page](http://www.cl.cam.ac.uk/local/phd/writingup.html) on the Computer Lab's website explaining how to do it in LaTeX. They recommend using this command:

    ps2ascii thesis.pdf | wc -w

## Printing and binding
This template has been adapted from a PhD thesis template to create a PDF for online viewing; if you want to print and bind your dissertation you will need to alter the margins and formatting in the .cls file. It is best to check with the bookbinder as they will likely have their own requirements.

# Summary of dissertation requirements
## Length

- Maximum **15,000 words**, including footnotes.
- **Excluded** from the count: tables, figures, legends, appendices, abstract and bibliography.
- Expected range: 10,000 to 15,000 words.
- Do not use tables or figures to get around the word limit.
## Submission
- Submit an electronic copy via **Moodle**.
- Deadline: **12:00 noon, 19 July 2027**.
- File name: theme + last four digits of USN, e.g. `Epidemiology1234`. Use `NoTheme` if you have no theme.
## Front matter
### Title page

- [ ] Title
- [ ] Last four digits of USN
- [ ] College
- [ ] Date (optional)
- [ ] Statement: "This dissertation is submitted for the degree of Master of Philosophy."

### Preface

- [ ] Declaration: "This dissertation is the result of my own work and includes nothing which is the outcome of work done in collaboration except where specifically indicated in the text."
- [ ] Statement on use of generative AI
- [ ] Statement of sources used, the extent of use of others' work, and the portions claimed as original work (also reflected in notes and the reference list)

### Other required statements
- [ ] **Statement of Length**: confirms the dissertation does not exceed the word limit, and gives the word count
- [ ] **Prior or concurrent submission**: declare whether the whole or any part has been or is being submitted for any purpose other than the MPhil (it cannot be substantially the same as work submitted for another degree)
- [ ] **Self-Assessment cover sheet**: optional

## Structure

Default order (other structures are allowed if more appropriate to the topic):

1. Abstract
2. Introduction
3. Research questions / aims / hypotheses
4. Methods
5. Results
6. Discussion
7. Conclusion
8. References
9. Appendices

- Give chapters informative, clearly set-out titles.

### Section notes

- **Abstract:** maximum **300 words**. Cover topic, aims, methodological approach, main findings and conclusions.
- **Methods:** detailed enough to reproduce the work without the protocol. Do not copy protocol text (self-plagiarism). Explain any deviations from the protocol.
- **Results:** extra results, such as sensitivity analyses, may go in an appendix.

### Appendices

- **Appendix 1** (recommended, optional, not graded): "response to feedback" table addressing the protocol markers' comments, with section and page references.
- **Appendix 2** (required): the previously submitted research protocol.

## Exhibits (tables and figures)

- Number and label them appropriately.
- Refer to every exhibit in the text.
- Make them clear, and make them add value beyond the main text.
- Set them out with care. Presentation is assessed under "Exhibits" in the marking rubric.

## References and style

- Reference style: **Vancouver**.
- References must be consistent and comprehensive, and every relevant statement referenced.
- Generic style guide: [ICMJE manuscript preparation recommendations](http://www.icmje.org/recommendations/browse/manuscript-preparation/preparing-for-submission.html) 
- Use relevant reporting guidance where appropriate: [EQUATOR Network](https://www.equator-network.org/).
- Write in English, apart from quotations and recognised technical formulae.
- Proofread for typing errors, spelling mistakes and poor English.
- Write for PHS researchers with expertise in the field but not necessarily in your specific topic or method.

## Generative AI

- A declaration of AI use is required (included in the preface).
- Permitted uses include time management and planning, image generation (**not to convey data**), presentation generation, proofreading, typesetting, personalised feedback, understanding key concepts (with great caution), idea interrogation (with caution) and language translation.
- Many other uses are prohibited. See the *AI Policy for Dissertations* on Moodle.
## Not specified by the handbook (and what this template uses in brackets)

- Font and font size (Computer Modern 12pt LaTeX standard)
- Line spacing (double spacing)
- Margins (25mm on all sides))
- Page numbering (included from introduction onwards, can be changed in the .cls file)
- Table of contents, list of figures, list of tables (not present by default but can be included as class options)