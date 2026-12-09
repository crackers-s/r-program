#reading CSV file
csv_file = read.csv("~/Downloads/mtcars(data)/mtcars.csv", header = TRUE, sep = ',')
length(csv_file) #returns number of columns in a data frame
class(csv_file$model) #retruns data type of specified column name

#reading excel files:
#readxl library must be installed
#installation process:
                      # - tools
                      # - install packages
                      # - write library name, then install

#checking if library is installed:
library(readxl)
readxl_example() #returns all datasets found in R
readxl_example("datasets.xlsx") #returns path of dataset

#reading an excel file:
#read_excel(path(file location), 
           #sheet(selecting sheets to import, 'by default its all', can eiter write sheet name or number),
           #range (specifies range of cells, 'by default is all non-null cells'),
           #n_max (returns number of rows),
           #col_names (specifies which columns to import, 'default is TRUE)) 
loc = readxl_example("datasets.xlsx")
excel_df = read_excel(loc) 
length(excel_df) #retruns number of columns
excel_df$mpg  #returns specified column, & can later perform operations on it
excel_sheets(loc) #returns all sheets found in the file

quake = read_excel(loc, sheet = "quakes")
quake_2 = read_excel(loc, sheet = 3)
identical(quake, quake_2) #identical returns true or false depending on the outputs

#controlling what cells to read:
#method 1: using n_max argument:
file_loc = readxl_example("datasets.xlsx")
excel_sheets(file_loc)
f = read_excel(file_loc, sheet = "mtcars", n_max = 5, col_names = TRUE) #returns only first 5 rows

#method 2: using range argument:
df_path = readxl_example("datasets.xlsx")
excel_sheets(df_path)
data_frame = read_excel(df_path, sheet = "mtcars", range = "A1:B5", col_names = TRUE ) #retruns range A1 to B5 in excel style
dim(data_frame) #retruns dim 4x2 as it counts the column headers

#method 3: using cell_rows() function in range argument:
data_frame = read_excel(df_path, range = cell_rows(1:6), col_names = TRUE)
dim(data_frame) #retruns 5 rows including the column headers

#method 4: using cell_cols() function in range argument:
data_frame = read_excel(df_path, range = cell_cols("A:B"), col_names = TRUE)
dim(data_frame) #returns column A & B with all its  rows

#returning null values:
data_frame = read_excel(df_path, na = "100")
sum(is.na(data_frame)) #returns the count of missing values, na specifies the value

#exercise 1: read the datasets.xlsx and store each sheet in separated CSV2 file
location = readxl_example("datasets.xlsx")
df1 = read_excel(location, sheet = 1, col_names = TRUE)
df2 = read_excel(location, sheet = 2, col_names = TRUE)
df3 = read_excel(location, sheet = 3, col_names = TRUE)
write.csv2(df1, 'df1.csv2') #writes them as csv -seperated by ";"
write.csv2(df2, 'df2.csv2')
write.csv2(df3, 'df3.csv2')

#exercise 2: change the values of column hp, if the value is greater than 100 change to 1, if less than 100 change to 0
finder = readxl_example("datasets.xlsx")
frame = read_excel(finder, sheet = "mtcars")
for(i in 1:length(frame$hp)){
  if(frame[i,4] > 100){
    frame[i,4] = 1
  }else{
    frame[i,4] = 0
  }
}

#exercise 2: count all instances of 6:
count = 0
for(i in 1:32){
  for(j in 1:11){
    if(frame[i,j] == 6){
      count = count + 1
    }
  }
}
cat("the number 6 appears: ", count," times")

#exercise 3: swapping values of vs & am: temp is required
t = frame$vs
frame$vs = frame$am
frame$am = t










