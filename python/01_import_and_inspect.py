"""Import and inspect the supplied workbook."""
from pathlib import Path
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
workbook = ROOT / "data" / "FINAL.xlsx"
if not workbook.exists():
    raise FileNotFoundError("Place FINAL.xlsx in the data folder.")

xls = pd.ExcelFile(workbook)
print("Worksheets:", xls.sheet_names)
for sheet in xls.sheet_names:
    df = pd.read_excel(workbook, sheet_name=sheet)
    print(f"\n--- {sheet} ---")
    print("Shape:", df.shape)
    print("Columns:", df.columns.tolist())
    print(df.to_string(index=False))
