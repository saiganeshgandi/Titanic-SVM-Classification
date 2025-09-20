# 🚢 Titanic Survival Prediction with SVM  

This project applies **Support Vector Machines (SVM)** in R to predict whether a passenger survived the Titanic disaster. The dataset comes from the [Kaggle Titanic Competition](https://www.kaggle.com/competitions/titanic), one of the most popular beginner-friendly machine learning challenges.  

---

## 📌 Project Goals
- Perform **Exploratory Data Analysis (EDA)** to understand patterns in survival.  
- Handle **missing values** (notably Age).  
- Apply **feature engineering** to convert categorical variables and remove irrelevant columns.  
- Train and tune an **SVM model** to classify survival.  
- Evaluate performance with **confusion matrix, heatmap, ROC & AUC**.  

---

## 🗂️ Project Structure

```
Titanic_SVM_Project/
│── data/
│ ├── train.csv
│ ├── test.csv
│── plots/ # saved EDA, ROC, confusion matrix plots
│── results/ # submission.csv, model metrics
│── Titanic_SVM.R # main R script
│── README.md # project documentation

```


---

## 🔍 Exploratory Data Analysis (EDA)

- **Survival by Class (Pclass):** higher survival in 1st class.  
- **Survival by Sex:** females had much higher survival rate.  
- **Survival by Age:** children had better survival chances.  
- **Fare distribution:** higher fares linked with higher survival.  

📊 Visualizations:  
#### Survival by Class
![Survival by Class](plots/survival_by_class.png)

#### Survival by Sex
![Survival by Sex](plots/survival_by_sex.png)

#### Survival by Age
![Survival by Age](plots/survival_by_age.png)

---

## 🤖 Model Development
- **Algorithm:** Support Vector Machine (Radial Kernel).  
- **Packages Used:** `e1071`, `caTools`, `ggplot2`, `plotly`, `caret`, `reshape2`.  
- **Steps:**  
  1. Handled missing values (`Age` imputed with median).  
  2. Converted categorical features (`Survived`, `Pclass`, `Sex`, `Parch`).  
  3. Removed irrelevant columns (`PassengerId`, `Name`, `Ticket`, `Cabin`).  
  4. Split dataset (70% train, 30% test).  
  5. Trained baseline SVM model.  
  6. Tuned `cost` and `gamma` values using `tune()`.  

---

## 📈 Model Evaluation

### Confusion Matrix

```
tune.prediction   0   1
              0 141  28
              1  24  75
```

Metrics

Accuracy: ~80%

Precision: 76%

Recall (Sensitivity): 73%

F1 Score: 74%

AUC: 0.85


📊 Visualizations

Survival Distribution by Age, Sex, and Class
