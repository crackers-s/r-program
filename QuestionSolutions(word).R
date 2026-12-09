#exercise 1: 
library(readxl)
path = readxl_example("datasets.xlsx ")
1_df = read_excel(path, sheet = 1, col_names = TRUE)
2_df = read_excel(path, sheet = 2, col_names = TRUE)
3_df = read_excel(path, sheet = 3, col_names = TRUE)
write.csv2(1_df, 'csv1.cvs2')
write.csv2(2_df, 'csv2.cvs2')
write.csv2(3_df, 'csv3.cvs2')

#exercise 2:
grade = 85
if (grade >= 90){
  print("excellent")
}else if(grade >= 80 & grade <= 89){
  print("very good")
  
}else{
  print("fail")
}

#exercise 3:
x = 3
if(x >= 5){
  print('f(x) = x^2 + x - 3')
}else if(x > 2 & x < 4){
  print("x - 2")
}else{
  print("1")
}

#exercise 4:
m= matrix(1:10, byrow = FALSE, nrow = 5)
m 
dim(m) 
m=cbind(m,c(1:5))
m
dim(m)

#exercise 5:
age = c(10,20,30,40)
tool = c("book", "pen", "text", "image")
has = c(TRUE, FALSE, TRUE, FALSE)
price = c(2.5, 3.6, 77.0, 5.8)
df = data.frame(age,tool,has,price)
df

#exercise 6: i:
id = c(1,2,3,4,5)
name = c("ahmad", "amal","majid","samar","saleem")
age = c(33,22,19,36,15)
gender = c("M","F","M","F","M")
GPA = c(2.2,3.4,4.0,3.0,2.9)
set = data.frame(id,name,age,gender,GPA)
set


new_df = c(set$id, set$age)
names(new_df) = c('id', 'GPA')
new_df

odd_count = 0
for(i in seq(nrow(new_df))){
  for(j in seq(ncol(new_df))){
    if(new_df[i,j] %% 2 == 1){
      odd_count = odd_count + 1
    }
  }
}
cat('the odd count is:', odd_count )

#exercise 7:
car_df = read.csv("~/Downloads/mtcars(data)/mtcars.csv", header = TRUE, sep = ',')
car_df
dim(car_df)
str(car_df)

for(i in 1:32){
  if (car_df[i,5] < 100)
    car_df[i,5] = 0
}
car_df


for(i in seq(car_df$disp)){
  car_df$disp[i] = as.integer(car_df$disp[i])
}
car_df














