# Load library
library(dplyr)

# Load dataset
df <- read.csv("C:/Users/IT-30/Downloads/DATASETS/College_Marks_Dataset.csv")

# Create Grade column based on College_Marks
df$Grade <- cut(df$College_Marks,
                breaks = c(-Inf, 49, 59, 69, 79, 100),
                labels = c("F","D","C","B","A"))

print("Grade Distribution")

print(table(df$Grade))   
print(count(df, Grade)) 


