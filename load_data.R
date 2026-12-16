library(readxl)
excel_sheets("raw/life table.xlsx")
raw <- read_excel("raw/life table.xlsx",
                  sheet = "2023-2025", col_names = FALSE)
head(raw, 15)
raw[1:4, 1]
raw[5:8, 8:13]

cat(raw[[1, 1]])

males <- data.frame(age = as.numeric(raw[[1]][7:nrow(raw)]),
                    qx  = as.numeric(raw[[3]][7:nrow(raw)]))
males <- males[!is.na(males$age), ]

females <- data.frame(age = as.numeric(raw[[8]][7:nrow(raw)]),
                      qx  = as.numeric(raw[[10]][7:nrow(raw)]))
females <- females[!is.na(females$age), ]
head(males)
tail(males)
nrow(males)
nrow(females)

#CHART PLOTING
plot(males$age, males$qx, type = "l", col = "blue",
     xlab = "Age", ylab = "qx (probability of dying within a year)",
     main = "UK mortality rates by age, 2023-2025")
lines(females$age, females$qx, col = "red")
legend("topleft", legend = c("Males", "Females"),
       col = c("blue", "red"), lty = 1)
males$qx[71]
females$qx[71]
