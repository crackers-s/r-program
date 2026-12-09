#combing vectors:
v1 = c(1,2,3)
v2 = c(4,5,6)
v3 = c(7,8,9)
combined = c(v1,v2,v3)

#numerical items as data:
d1 = c(3,4,5,6,7)
d2 = c(d1,1,2,3,4) #overriding with change
d2

#text items as data:
day <- c('Mon', "Tues", "Wed", "Thu")
day <- c(day,'Fri') #overriding with change
day

#turning a dataframe into a text file:
data = data.frame("A" = c(1,2,3,4), "B" = c(5,6,7,8), "C" = c(9,10,11,12))
write.table(data, file = 'farah.txt', row.names = TRUE) # row.names -> name of each row, and default value is TRUE
getwd() #directory "folder", where it saves the files in R IDE

#scan() command: used for taking data from files as wll as with clipboards
                #doesnt require entering commas between every input data
                #returns all the data found in the file
scanned_data = scan('farah.txt', what = "character") #what -> specifies what data type is being read
scanned_data

#create & read data from CSV file:
write.table(data, file = 'CSV-file.csv', row.names = TRUE)
getwd()
scanned_csv = scan('CSV-file.csv', what = "character")
scanned_csv
