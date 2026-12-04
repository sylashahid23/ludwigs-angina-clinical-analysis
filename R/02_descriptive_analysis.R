# Descriptive summaries and plots only. No model is fitted because
# the supplied SEVERITY outcome has no observed variation.
pkgs <- c("readxl", "dplyr", "ggplot2", "readr")
missing <- pkgs[!vapply(pkgs, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing)) stop("Install packages: ", paste(missing, collapse = ", "))
library(readxl); library(dplyr); library(ggplot2); library(readr)

file <- file.path("data", "FINAL.xlsx")
if (!file.exists(file)) stop("Place FINAL.xlsx in data/.")
dir.create("outputs/tables", recursive = TRUE, showWarnings = FALSE)
dir.create("outputs/figures", recursive = TRUE, showWarnings = FALSE)

age <- read_excel(file, "AGE") %>% filter(!is.na(AGE))
gender <- read_excel(file, "GENDER") %>% filter(!is.na(GENDER))
history <- read_excel(file, "HISTORYJ") %>% filter(!is.na(HISTORY))
comp <- read_excel(file, "COMPLICATIONS") %>% filter(!is.na(COMPLICATIONS))

age_summary <- age %>% summarise(
  n=n(), mean=mean(AGE), sd=sd(AGE), median=median(AGE),
  min=min(AGE), max=max(AGE)
)
write_csv(age_summary, "outputs/tables/age_summary.csv")

freq <- function(x, var, sheet) {
  x %>% count(.data[[var]], name="n") %>%
    mutate(sheet=sheet, variable=var, proportion=n/sum(n)) %>%
    rename(code=1) %>% select(sheet, variable, code, n, proportion)
}
counts <- bind_rows(
  freq(gender, "GENDER", "GENDER"),
  freq(history, "HISTORY", "HISTORYJ"),
  freq(comp, "COMPLICATIONS", "COMPLICATIONS")
)
write_csv(counts, "outputs/tables/coded_value_counts.csv")

p <- ggplot(age, aes(x=AGE)) +
  geom_histogram(binwidth=10, boundary=0, color="white") +
  labs(title="Age distribution in supplied workbook",
       x="Age (years)", y="Number of records") +
  theme_minimal()
ggsave("outputs/figures/age_distribution.png", p, width=7, height=5, dpi=300)

plot_codes <- function(dat, var, title, path) {
  d <- dat %>% count(.data[[var]], name="n") %>%
    mutate(code=as.character(.data[[var]]))
  p <- ggplot(d, aes(x=code, y=n)) + geom_col() +
    labs(title=title, x="Recorded code", y="Number of records") +
    theme_minimal()
  ggsave(path, p, width=6, height=4.5, dpi=300)
}
plot_codes(gender, "GENDER", "Gender field: recorded codes",
           "outputs/figures/gender_recorded_codes.png")
plot_codes(history, "HISTORY", "History field: recorded codes",
           "outputs/figures/history_recorded_codes.png")
plot_codes(comp, "COMPLICATIONS", "Complications: recorded codes",
           "outputs/figures/complications_recorded_codes.png")

sev <- bind_rows(
  age %>% transmute(sheet="AGE", SEVERITY),
  gender %>% transmute(sheet="GENDER", SEVERITY),
  history %>% transmute(sheet="HISTORYJ", SEVERITY),
  comp %>% transmute(sheet="COMPLICATIONS", SEVERITY)
) %>% count(sheet, SEVERITY, name="n")
write_csv(sev, "outputs/tables/severity_code_counts.csv")
cat("Done. Outputs saved in outputs/. All supplied severity values are 1.\n")
