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

#adding lx column in the data
males$lx <- 100000 * c(1, cumprod(1 - males$qx[-nrow(males)]))
females$lx <- 100000 * c(1, cumprod(1 - females$qx[-nrow(females)]))

head(males)

#number of men alive at age 65 and 90
males$lx[66]
males$lx[91]

#Cleaning data
males$sex <- "Male"
females$sex <- "Female"
lifetable <- rbind(males, females)
lifetable$period <- "2023-2025"
dir.create("data/clean", recursive = TRUE)
write.csv(lifetable, "data/clean/uk_life_table_2023_2025.csv", row.names = FALSE)
head(lifetable)
nrow(lifetable)
#fixing the female column error
#names(males)
#names(females)
#females$lx <- 100000 * c(1, cumprod(1 - females$qx[-nrow(females)]))
