# Methods and limitations

## Study design
The supplied workbook does not state the study design, setting, study period, eligibility criteria or sampling method. Add these details from the original protocol; do not infer them.

## Data source and structure
The workbook contains four worksheets: AGE, GENDER, HISTORYJ and COMPLICATIONS. Each has six nonblank observations and a SEVERITY field. No patient identifier is present.

## Currently supportable analysis
The workbook supports descriptive summaries: age distribution and counts/proportions of recorded categorical codes. The scripts retain codes as recorded and do not assign undocumented labels.

## Why inferential modelling is not included
All observed SEVERITY values equal 1, so the outcome has no variation. A binary severity regression cannot be estimated meaningfully from this extract. In addition, patient-level linkage across worksheets is undocumented, so associations between variables cannot be safely calculated.

## Limitations
- Six nonblank observations per worksheet.
- Incomplete codebook and ambiguous variable definitions.
- No patient identifier or verified row linkage.
- No variation in the recorded severity outcome.
- Study design and sampling information are absent.
- Selection and reporting bias cannot be assessed.

## Planned extension
If the complete approved patient-level dataset becomes available, first validate the codebook, data structure, missingness, sample size and research question. Then choose descriptive statistics, hypothesis tests and regression methods appropriate to variable type, outcome distribution, sample size and assumptions. Report effect estimates and confidence intervals where appropriate.
