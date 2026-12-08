#data frame: list of vectors of equal length that can contain multiple data types
#data frame creation:
a <- c(10,20,30,40)
b <- c("book", "pen", "textbook", "pencil_case")
c <- c(TRUE, FALSE, TRUE, FALSE)
d <- c(2.5, 8, 10, 7)

df <- data.frame(a,b,c,d)

#changing column name using names() function:
names(df) <- c("ID", "items", "store", "price")
df

#printing data frame structure:
str(df)

#data frame slicing:
df[1:4, 1:4] #first (1:4) represents rows, and the second represents columns
df[1:4, 1:2] #returns elements in rows 1-4 and only the first two columns
df[1,2] #returns element found in row 1, column 2
df[1,] #returns elements selected in all columns in row 1
df[,1] #returns elements selected in all rows in column 1

#appending a column to a data frame ($):
#number of elements in the vector has to be equal to number of elements in data frame, else it'll result in error
quantity <- c(10,35,40,5)
df$quantity <- quantity #added a new column in df called quantity with its elements
df

#selecting a column of a data frame:
#can perform operations on a column using this method
df $items #returns elements found in item's column 
df$price = df$price + 10 #updates prices (1)
df[,3] = df[,3] + 10 #updates price column using data frame slicing (2)

#query a data frame using subset:
subset(df, subset = price > 17) #returns only prices greater than 17

#exercise 1:
#data frame creation
st_id = c(12,13,14,15)
st_name = c("ali", "amal", "salem", "karam")
gender = c("M","F","M","M")
grade = c(29,30,27,20)
st_df = data.frame(st_id, st_name, gender, grade)

#renaming column headers:
names(st_df) = c("ID", "name", "gender", "grades")
st_df

#adding a new column major(cs, ai, se, cs):
major = c("cs", "ai", "se","cs")
st_df$major = major
st_df

#quering the data frame:
#i) grades between 25& 30:
subset(st_df, subset = (grade > 25) & (grade < 30))

#ii) student names of previous task:
subset(st_df$name, subset = (grade > 25) & (grade < 30))
#another way of solving (ii) using select statement:
subset(st_df$name, subset = (grade > 25) & (grade < 30), select = c(name, grade))

#changing values of student id:
new_st_id = st_df$ID * 2 #permanently changes the ID values in data frame
new_st_id
st_df

#extra: combing 2 data frames using cbind() or rbind();
combined_df = cbind(df, st_df)
combined_df




