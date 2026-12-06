# Central Tendency - Mode, Median, Median
#impoting data from kaggle:
data = read.csv("~/Downloads/CardioGoodFitness.csv")
print(head(data)) #default for head = 6

#importing mode library(modeest) "from tools, intall packages, name of library, install"
library(modeest)
mode = mfv(data$Age) #mfv -> Most Frequent Value
print(mode)




