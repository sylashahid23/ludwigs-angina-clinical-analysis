# Import and inspect workbook. Run from repository root.
pkgs <- c("readxl", "dplyr")
missing <- pkgs[!vapply(pkgs, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing)) stop("Install packages: ", paste(missing, collapse = ", "))
library(readxl)
library(dplyr)

file <- file.path("data", "FINAL.xlsx")
if (!file.exists(file)) stop("Place FINAL.xlsx in data/.")
sheets <- excel_sheets(file)
cat("Worksheets:", paste(sheets, collapse = ", "), "\n")
for (s in sheets) {
  x <- read_excel(file, sheet = s)
  cat("\n---", s, "---\n")
  print(dim(x))
  print(names(x))
  print(x)
}
