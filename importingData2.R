#Reading Excel Files:
#download library readxl ---> library(readxl)
readxl_example("datasets.xlsx") # returns path of dataset saved in R directory

#read_excel() method: 
example <- readxl_example("datasets.xlsx")
df <- read_excel(example) #since there were no parameters specified it return the entire sheet
length(df)
df$mpg #returns a specific column 
excel_sheets(example) #returns all sheets in the file
quake <- read_excel(example, sheet = 'quakes')
quake_1 <- read_excel(example, sheet = 3)
identical(quake, quake_1)

#exercise 1: printing first sheet from dataset
path <- readxl_example("datasets.xlsx")
df_1 <- read_excel(path, sheet = 1)
nrow(df_1) # returns number of rows in dataset
df_1 <- read_excel(path, sheet = 1, n_max = 5) #n_max reads the number of rows specified
df_1 <- read_excel(path, sheet = 1, n_max = 5, col_names = TRUE) #col_names = FAlSE only if the dataset has no column names (it creates its own names and takes it fromthe data)

#exercise 2:
pathLocation <- readxl_example("datasets.xlsx")
df_2 <- read_excel(path, sheet = 1, range = "A1:B5") 
df_2 <- read_excel(path, sheet = 1, range = cell_rows(2:3))
df_2 <- read_excel(path, sheet = 1, range = cell_cols("A:B"))

#dealing with null values:
loaction <- read_excel(example, na = "3.9")
sum(is.na(loaction))

#exercise 3: changing values in hp 
f = df$hp
for(i in 1:32){
  if(df$hp[i] >100){
    df$hp[i] = 0
  }else{
    df$hp[i] = 1
  }
}
df$hp

#exercise 4: counting number of 6 in the cylinder 
df$cyl

#exercise 5: switching values of am & vs and then printing the new matrix (temp)


