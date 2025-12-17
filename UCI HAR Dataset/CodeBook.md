# 📘 CodeBook -- Human Activity Recognition Tidy Dataset

## 1. Study Overview

This dataset was created as part of the **Getting and Cleaning Data**
course project. The original data were collected from experiments where
30 subjects performed six different physical activities while wearing a
smartphone equipped with an accelerometer and gyroscope.

The raw dataset was obtained from the UCI Machine Learning Repository --
Human Activity Recognition (HAR) Dataset.

This CodeBook describes the **cleaned, tidy dataset** produced by
`run_analysis.R`.

------------------------------------------------------------------------

## 2. Data Processing Summary

The following transformations were applied:

1.  Training and test datasets were merged into one dataset.
2.  Only variables representing the **mean** and **standard deviation**
    were extracted.
3.  Activity labels were replaced with **descriptive activity names**.
4.  Variable names were cleaned and expanded for clarity.
5.  A second tidy dataset was created by calculating the **average of
    each variable for each subject and each activity**.

The final output file is:

    tidy_dataset.txt

------------------------------------------------------------------------

## 3. Experimental Subjects

-   **Subject**: Identifier for each participant in the study
    -   Integer values from **1 to 30**\
    -   Unit: *None (ID number)*

------------------------------------------------------------------------

## 4. Activity Labels

  Activity Name        Description
  -------------------- ---------------------
  WALKING              Walking normally
  WALKING_UPSTAIRS     Walking up stairs
  WALKING_DOWNSTAIRS   Walking down stairs
  SITTING              Sitting still
  STANDING             Standing still
  LAYING               Lying down

Unit: *Categorical (no physical units)*

------------------------------------------------------------------------

## 5. Measurement Variables

Only measurements related to **mean** and **standard deviation** were
retained. All measurements are **normalized and dimensionless** unless
otherwise stated.

Naming conventions used:

-   `Time` → Time-domain signals\
-   `Frequency` → Frequency-domain signals\
-   `Accelerometer` → Body acceleration signals\
-   `Gyroscope` → Angular velocity signals\
-   `Magnitude` → Signal magnitude\
-   `Mean` → Average value\
-   `STD` → Standard deviation

------------------------------------------------------------------------

## 6. Units of Measurement

  Sensor Type         Unit Description
  ------------------- -------------------------------------------
  Accelerometer       Standard gravity units *(g)*
  Gyroscope           Radians per second *(rad/s)*
  Magnitude signals   Euclidean norm (dimensionless after norm)

All features were **normalized between -1 and 1** prior to analysis.

------------------------------------------------------------------------

## 7. Summary Variables

All numeric variables in `tidy_dataset.txt` represent:

> **The mean of the original mean or standard deviation measurements for
> each subject--activity pair.**

This means each value is averaged across all observations for a given: -
Subject - Activity - Measurement variable

------------------------------------------------------------------------

## 8. Output File Structure

-   **Rows**: 180 (30 subjects × 6 activities)
-   **Columns**: 68 variables
    -   1 Subject ID\
    -   1 Activity\
    -   66 averaged measurement variables

------------------------------------------------------------------------

## 9. Script Used to Generate This Dataset

The dataset was generated using:

    run_analysis.R

This script fully automates: - Data loading - Cleaning - Labeling -
Aggregation - Output to file

------------------------------------------------------------------------

