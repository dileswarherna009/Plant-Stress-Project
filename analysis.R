#Read data
plant <- read.csv("plant_data.csv")
plant
#Mean values
mean(plant$Catalase)
mean(plant$SOD)
#Scatter plot
plot(plant$Catalase, plant$SOD, xlab = "Catalase", ylab = "SOD", main = "Catalase Activity")
#Bar plot
barplot(plant$Catalase, names.arg = plant$Treatment, main = "Catalase Activity")
#ANOVA
anova_result <- aov(Catalase ~ Treatment, data = plant)
summary(anova_result)
