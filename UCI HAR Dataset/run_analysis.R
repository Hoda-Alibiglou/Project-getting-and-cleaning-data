# Coursera Getting and Cleaning Data Project
# run_analysis.R
#############################################

# 1. SET WORKING DIRECTORY TO WHERE THE DATA IS
# setwd("path/to/UCI HAR Dataset")

# 2. LOAD REQUIRED LIBRARY
library(dplyr)

# 3. READ ALL DATA FILES
features <- read.table("features.txt", stringsAsFactors = FALSE)
activity_labels <- read.table("activity_labels.txt", stringsAsFactors = FALSE)

x_train <- read.table("train/X_train.txt")
y_train <- read.table("train/y_train.txt")
subject_train <- read.table("train/subject_train.txt")

x_test <- read.table("test/X_test.txt")
y_test <- read.table("test/y_test.txt")
subject_test <- read.table("test/subject_test.txt")

# 4. ASSIGN COLUMN NAMES
colnames(x_train) <- features$V2
colnames(x_test) <- features$V2

colnames(y_train) <- "Activity"
colnames(y_test) <- "Activity"

colnames(subject_train) <- "Subject"
colnames(subject_test) <- "Subject"

# 5. MERGE TRAINING AND TEST SETS
x_data <- rbind(x_train, x_test)
y_data <- rbind(y_train, y_test)
subject_data <- rbind(subject_train, subject_test)

merged_data <- cbind(subject_data, y_data, x_data)

# 6. EXTRACT ONLY MEAN AND STANDARD DEVIATION MEASUREMENTS
mean_std_columns <- grep("mean\\(\\)|std\\(\\)", colnames(merged_data))
tidy_data <- merged_data %>%
    select(Subject, Activity, all_of(mean_std_columns))

# 7. USE DESCRIPTIVE ACTIVITY NAMES
tidy_data$Activity <- factor(tidy_data$Activity,
                             levels = activity_labels$V1,
                             labels = activity_labels$V2)

# 8. CLEAN AND DESCRIPTIVE VARIABLE NAMES
clean_names <- colnames(tidy_data)

clean_names <- gsub("^t", "Time", clean_names)
clean_names <- gsub("^f", "Frequency", clean_names)
clean_names <- gsub("Acc", "Accelerometer", clean_names)
clean_names <- gsub("Gyro", "Gyroscope", clean_names)
clean_names <- gsub("Mag", "Magnitude", clean_names)
clean_names <- gsub("BodyBody", "Body", clean_names)
clean_names <- gsub("-mean\\(\\)", "Mean", clean_names)
clean_names <- gsub("-std\\(\\)", "STD", clean_names)
clean_names <- gsub("-", "", clean_names)

colnames(tidy_data) <- clean_names

# 9. CREATE SECOND TIDY DATASET WITH AVERAGES
final_tidy_data <- tidy_data %>%
    group_by(Subject, Activity) %>%
    summarise(across(everything(), mean))

# 10. WRITE OUTPUT TO FILE
write.table(final_tidy_data,
            file = "tidy_dataset.txt",
            row.names = FALSE)

#############################################
# END OF SCRIPT