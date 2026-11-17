#combing/concatenating vectors
v1 = c(1,2,3)
v2 = c(4,5,6)
v3 = c(7,8,9)
combined = c(v1,v2,v3)

d1 = c(3,4,5,6,7)
d2 = c(d1,1,2,3,4)
d2

day <- c('Mon', "Tues", "Wed", "Thu")
day <- c(day,'Fri')
day

#scan() method (reads the data, does not require "," after very input)
#if the file is saved in the R directory just add the name else you add the path of the saved file
data <- data.frame(x1 = c(10,20,30,40),
                   x2 = c(50,60,70,80),
                   x3 = c(90,100,110,120))

write.table(data, file = '"~\\Desktop\\r_exercise\\fdata.txt"', row.names = TRUE) #path should always be written in \\
getwd() #finds the location of the created file (directory = folder)

s_data <- scan('"~\\Desktop\\r_exercise\\fdata.txt"', what = 'character')
s_data


#retreiving a csv file:
data <- data.frame(x1 = c(10,20,30,40),
                   x2 = c(50,60,70,80),
                   x3 = c(90,100,110,120))
write.table(data, file = '"~\\Desktop\\r_exercise\\data.csv"', row.names = TRUE) 
s_data <- scan('"~\\Desktop\\r_exercise\\data.csv"', what = 'character')
s_data



#reading csv file:
#read.csv() -----> seperates by ","
#read.csv2() ----> seperates by ";"
df <- read.csv("~/Desktop/r_exercise/mtcars.csv/mtcars.csv", header = TRUE, sep = ",", stringsAsFactors = FALSE)
df








