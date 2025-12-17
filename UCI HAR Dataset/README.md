# Getting and Cleaning Data Course Project

## Overview
This repository contains the submission for the Getting and Cleaning Data course project.
The goal of the project is to demonstrate the ability to collect, clean, and produce a tidy
dataset from the UCI Human Activity Recognition (HAR) dataset.

## Files in This Repository

- run_analysis.R  
  R script that performs all data cleaning, transformation, and summarization steps.

- tidy_dataset.txt  
  Final tidy dataset containing the average of each variable for each activity and subject.

- CodeBook.md  
  Describes the variables, units, transformations, and summaries in the tidy dataset.

## How to Run the Analysis

1. Download and unzip the UCI HAR Dataset.
2. Place the run_analysis.R script in the same directory as the UCI HAR Dataset folder.
3. Set the working directory to that location in R.
4. Run:

source("run_analysis.R")

The script will generate tidy_dataset.txt in the working directory.

## Author
This project is the original work of the student who submitted it.
