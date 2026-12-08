#Advanced Data Tpes(Matrix):
#matrix: combination of 2 or more vectors with the same data type
# matrix function parameters
# matrix(data, nrow, ncol, byrow = FALSE)
# nrow is the number of rows
# ncol is the number of columns
# byrow indicates filling by row rather than by column
matrix(1:10, nrow= 5, ncol = 2, byrow = FALSE) 

new_matrix <- matrix(1:15, nrow = 3, ncol = 5, byrow = TRUE)
dim(new_matrix) #dim() -> finds dimension of matrix (row x column)

#adding new columns to a matrix:
m <- cbind(new_matrix, c(1:5)) #added a new column with values ranging from 1-3 in a previous matrix, using cbind() function

#adding new rows to a matrix:
r <- rbind(new_matrix, c(20:25)) #added a new row with values 20-24 to a previous matrix, using rbind() function

#matrix slicing:
new_matrix[1,2] # selects elements from the first row, second column
new_matrix[1:3,2:3] #selects rows from 1-3 and columns 2,3
new_matrix[,1] #selects all elements in the first column
new_matrix[1,] #selects all elements in the first row

#matrix concatenation:
v <- matrix(1:9, 3, 3, byrow = TRUE)
b <- matrix(c(10,11,12), 1, 3)
n <- rbind(v,b)
c <- cbind(v,b) #gives error as number of rows for both matrices should be equal

#exercise 1: create a matrix and print it:
a = matrix(1:10,2)
for(i in 1:2){
  for(j in 1:5){
    print(a[i,j]) #i -> row, j -> column
  }
}

#exercise 2: finding transpose of a matrix: rows in an old matrix become columns
f <- matrix(c(13,14,15,16,17,8,9,2,50), 3, byrow = TRUE)
new_f = matrix(c(f[,1], f[,2], f[,3]),3, byrow = TRUE)

#exercise 3: finding minimum & maximum value in a matrix;
#i) minimum:
f <- matrix(c(13,14,15,16,17,8,9,2,50), 3, byrow = TRUE)
min_value = f[1,1]
min_position_i = 1
min_position_j = 1
for(i in 1:3){
  for(j in 1:3){
    if(f[i,j] < min_value){
      min_value = f[i,j]
      min_position_i = i
      min_position_j = j
    }
  }
}
min_value
cat("The minimum values position is: ", min_position_i, min_position_j ) #cat function allows printing cincatenation

#ii) maximum:
f <- matrix(c(13,14,15,16,17,8,9,2,50), 3, byrow = TRUE)
max_value = f[1,1]
max_position_i = 1
max_position_j = 1
for(i in 1:3){
  for(j in 1:3){
    if(f[i,j] > max_value){
      max_value = f[i,j]
      max_position_i = i
      max_position_j = j
    }
  }
}
max_value
cat("the maximum values position is: ", max_position_i, max_position_j)

#exercise 4: creating & finding summation, product of a matrix:
#i) summation:
u <- matrix(c(15,1,16,14,12,2,10,12,14,12,11,13), 3, byrow = TRUE)
dim(u)

summ = 0
for(i in 1:3){
  for(j in 1:4){
    summ = summ + u[i,j]
  }
}
summ

#ii) product
u <- matrix(c(15,1,16,14,12,2,10,12,14,12,11,13), 3, byrow = TRUE)
dim(u)

product = 1
for(i in 1:3){
  for(j in 1:4){
    product = product * u[i,j]
  }
}
product

#exercise 5: adding 10 to each element in column 2:
u <- matrix(c(15,1,16,14,12,2,10,12,14,12,11,13), 3, byrow = TRUE)
g = u[,2] + 10







