# Clinical and Statistical Analysis of Ludwig's Angina
**Academic project using R and Python**

## Project status
This reproducible starter project is based on the supplied `FINAL.xlsx`. The workbook contains four separate summary sheets (`AGE`, `GENDER`, `HISTORYJ`, `COMPLICATIONS`), each with six nonblank observations and a `SEVERITY` column.

**Important limitation:** this is not a clearly documented patient-level dataset. All recorded severity values are `1`; code meanings are not fully documented; and no patient identifier links rows across sheets. The current workbook supports descriptive summaries only. It does not support valid association testing or severity prediction.

## Research focus
The working focus is the descriptive clinical and demographic profile represented in the supplied Ludwig's Angina workbook. Confirm the exact research question and variable definitions against the original protocol and data dictionary before extending the analysis.

## Structure
```text
ludwigs-angina-academic-project/
├── data/FINAL.xlsx
├── R/01_import_and_inspect.R
├── R/02_descriptive_analysis.R
├── python/01_import_and_inspect.py
├── python/02_descriptive_analysis.py
├── outputs/figures/
├── outputs/tables/
├── docs/DATA_DICTIONARY_TEMPLATE.md
├── docs/METHODS_AND_LIMITATIONS.md
├── docs/RESULTS_TEMPLATE.md
├── requirements.txt
├── .gitignore
└── README.md
```

## Reproduce with Python
Python 3.10+:
```bash
python -m venv .venv
# Windows: .venv\Scripts\activate
# macOS/Linux: source .venv/bin/activate
pip install -r requirements.txt
python python/01_import_and_inspect.py
python python/02_descriptive_analysis.py
```

## Reproduce with R
Install R/RStudio and packages:
```r
install.packages(c("readxl", "dplyr", "ggplot2", "readr"))
source("R/01_import_and_inspect.R")
source("R/02_descriptive_analysis.R")
```
Run commands from the repository root. Both workflows expect `data/FINAL.xlsx`.

## Findings directly supported by the workbook
- Six age values are recorded: 21, 31, 34, 62, 72 and 77 years (range 21–77).
- `GENDER` contains three records coded 0 and three coded 1. A worksheet note describes the distribution as equal in males and females, but the code-to-label mapping is not supplied.
- All six `HISTORYJ` records have `HISTORY = 1`. The note says all had a history, but the type of history is undefined.
- `COMPLICATIONS` contains four records coded 1 and two coded 0. The meaning of the codes is undefined.
- All six `SEVERITY` values in every worksheet equal 1. The meaning of severity code 1 is undefined.

These are descriptive observations, not evidence of association or causation.

## Analysis boundaries
- A severity model cannot be meaningfully fitted because the outcome has no observed variation.
- Severity-group comparisons cannot be conducted because only one severity code is present.
- Cross-variable patient-level relationships cannot be calculated safely because patient IDs and row linkage are undocumented.
- Inferential tests on these tiny summaries would be unreliable and potentially misleading.

Obtain the complete patient-level dataset (with direct identifiers removed), codebook, study protocol and confirmation of worksheet linkage before adding inferential analyses.

## Ethics and data protection
Do not publish names, hospital numbers, dates of birth, addresses, contact details or other identifying information. Confirm that institutional approval, consent and applicable data-protection requirements permit public sharing. If not, publish aggregate or synthetic data only.
