"""Descriptive analysis only; no severity model is justified by this extract."""
from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parents[1]
WB = ROOT / "data" / "FINAL.xlsx"
TABLES = ROOT / "outputs" / "tables"
FIGURES = ROOT / "outputs" / "figures"
TABLES.mkdir(parents=True, exist_ok=True)
FIGURES.mkdir(parents=True, exist_ok=True)
if not WB.exists():
    raise FileNotFoundError("Place FINAL.xlsx in the data folder.")

def read_valid(sheet, col):
    df = pd.read_excel(WB, sheet_name=sheet)
    if col not in df.columns:
        raise KeyError(f"{col} not found in {sheet}")
    return df.loc[df[col].notna()].copy()

age = read_valid("AGE", "AGE")
gender = read_valid("GENDER", "GENDER")
history = read_valid("HISTORYJ", "HISTORY")
comp = read_valid("COMPLICATIONS", "COMPLICATIONS")

age["AGE"].describe().to_frame().T.to_csv(TABLES / "age_summary.csv")

freq_rows = []
for sheet, df, col in [
    ("GENDER", gender, "GENDER"),
    ("HISTORYJ", history, "HISTORY"),
    ("COMPLICATIONS", comp, "COMPLICATIONS"),
]:
    counts = df[col].value_counts().sort_index()
    for code, n in counts.items():
        freq_rows.append({"sheet": sheet, "variable": col, "code": code,
                          "n": int(n), "proportion": float(n / counts.sum())})
pd.DataFrame(freq_rows).to_csv(TABLES / "coded_value_counts.csv", index=False)

fig, ax = plt.subplots(figsize=(7, 5))
ax.hist(age["AGE"], bins="auto", edgecolor="black")
ax.set(title="Age distribution in supplied workbook",
       xlabel="Age (years)", ylabel="Number of records")
fig.tight_layout()
fig.savefig(FIGURES / "age_distribution.png", dpi=300)
plt.close(fig)

for sheet, df, col in [
    ("GENDER", gender, "GENDER"),
    ("HISTORYJ", history, "HISTORY"),
    ("COMPLICATIONS", comp, "COMPLICATIONS"),
]:
    counts = df[col].value_counts().sort_index()
    fig, ax = plt.subplots(figsize=(6, 4.5))
    ax.bar([str(v) for v in counts.index], counts.values)
    ax.set(title=f"{col}: recorded codes", xlabel="Recorded code",
           ylabel="Number of records")
    fig.tight_layout()
    fig.savefig(FIGURES / f"{col.lower()}_recorded_codes.png", dpi=300)
    plt.close(fig)

sev_rows = []
for sheet, df in [("AGE", age), ("GENDER", gender),
                  ("HISTORYJ", history), ("COMPLICATIONS", comp)]:
    for code, n in df["SEVERITY"].value_counts().sort_index().items():
        sev_rows.append({"sheet": sheet, "SEVERITY": code, "n": int(n)})
pd.DataFrame(sev_rows).to_csv(TABLES / "severity_code_counts.csv", index=False)

print("Complete. Outputs saved under outputs/. Severity is coded 1 throughout.")
