#support vector machines project on Titanic survival.

#load the datasets
getwd()

df1 = read.csv("train.csv")

View(df1)

df2 = read.csv("test.csv")

View(df2)

#check the structure 

str(df1)

#summary

summary(df1)

#checking Missing values 

any(is.na(df1))

sum(is.na(df1))

#missing values in column wise

colSums(is.na(df1))

df1$Age[is.na(df1$Age)] = median(df1$Age, na.rm = TRUE)

colSums(is.na(df1))


#Exploratory Data Analysis - Exploring through visualizations to understand the main characterstics to go further with statisctical Models


#here we have to work on survived / not survied that is main characterstic

#then go through EDA with survived with pclass, sex , age this works

#barplot of survived with pclass

library(ggplot2)
library(plotly)

pl1 = ggplot(data = df1, aes(Pclass,  fill = factor(Survived)))+
  geom_bar(color = 'black')+
  labs(title = "Titanic Survival by Passenger Class",
       x = 'Passenger Class',
       y = "Count",
       fill = "Not Survived/ Survived")

ggplotly(pl1)


#bar plot of surived / not survived by gender
colnames(df1)

pl2 = ggplot(data = df1, aes(Sex, fill = factor(Survived))) +
  geom_bar(color = 'black') + 
  labs(title = "Titanic Survival by Sex (Female/Male)",
       x = "Sex (Female/Male)",
       y = "count",
       fill = "Not Survived/ Survived")

ggplotly(pl2)

#bar plot of surived / not survived by AGE

pl3 = ggplot(df1, aes(Age, fill =  factor(Survived))) +
  geom_histogram(bins = 30, color = 'black') +
  labs(title = "Titanic Survival by Age",
       x = "Age",
       y = "count",
       fill = "Not Survived/ Survived")

ggplotly(pl3)


#Have to do some Feature Engineering

#Feature Engineering - is creating, transforming and selecting variables in dataset 
#to improve the performance of Machine learning models

str(df1)

#convert the survived, pclass, Sex , Sibsp, Parch into Factor i mean category

df1$Survived = factor(df1$Survived)
df1$Pclass = factor(df1$Pclass)
df1$Sex = factor(df1$Sex)
df1$Parch = factor(df1$Parch)


#Removing unneccesary columns 

titanic_svm = df1[, - c(1, 4,9, 11, 12)]

View(titanic_svm)

str(titanic_svm)

#Spliting the data 

library(caTools)
set.seed(101)

sample = sample.split(titanic_svm$Survived, SplitRatio = 0.7)

#train 

train = subset(titanic_svm, sample == TRUE)

#test

test = subset(titanic_svm, sample == FALSE)

#Train the SVM model

model = svm(Survived ~ ., data = train)

summary(model)

#tuning to get better cost and gamma values to do the better svm

tune.results = tune(svm, train.x = Survived ~., data = train,
                    kernel = 'radial',
                    ranges = list(cost = c(0.5,1,1.5), gamma = c(0.1)))

summary(tune.results)

#Now with this best pair cost and gamma tune svm model 

tune.svm = svm(Survived ~ ., data = train, cost = 1.5, gamma = 0.1)

summary(tune.svm)

View(test)

tune.prediction = predict(tune.svm, test[, -1])

table(predicted = tune.prediction, Actual = test$Survived)

install.packages("caret")
install.packages("ggplot2")
install.packages("reshape2")

library(caret)
library(ggplot2)
library(reshape2)

# Confusion matrix (your results)
cm <- table(Predicted = tune.prediction, Actual = test$Survived)

# Convert to dataframe for plotting
cm_df <- as.data.frame(cm)
colnames(cm_df) <- c("Predicted", "Actual", "Freq")

#confusion matrix as heat map
ggplot(cm_df, aes(x = Actual, y = Predicted, fill = Freq)) +
  geom_tile(color = "black") +
  geom_text(aes(label = Freq), size = 6, color = "white") +
  scale_fill_gradient(low = "red", high = "green") +
  labs(title = "Confusion Matrix Heatmap - SVM Titanic",
       x = "Actual",
       y = "Predicted") +
  theme_minimal(base_size = 14)




