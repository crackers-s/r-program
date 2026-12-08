#built-in math functions:
# abs(x) - absolute value (returns the positive value of any number)
# log(x, base y) - logarithm (takes log x with base y, "if base inst specified it returns (ln)")
# exp(x) - exponentials (any number to the power of x)
# sqrt(x) - square root of x
# factorial(x) - x!

#seq() -> returns number sequence 
x_vector = seq(45,55, by = 1) #by = 1, skip count by 1
log(x_vector)
exp(x_vector)
sqrt(x_vector)
factorial(x_vector)

#built-in statistical functions:
# mean(x)
# median(x)
# var(x) - variance (measure of how far a set of numbers are spread out from their average value)
# sd(x) - standard deviation (the average distance of each data point away from the average)
# scale(x) - standard z-scores (the mean subtracted from each data point, divided by the standard deviation)
# quantile(x) - returns the quantiles of the data (0,25, 50, 75,100) 
# summary(x) - complete summary of data

# using dataset cars (built-in)
frame = cars
dim(frame)
length(frame) # returns the number of columns
length(frame[,1]) # returns the number of rows in column 1

# finding the mean of speed
mean(frame$speed)
median(frame$dist)
sd(frame$speed) # returns the amount of variation of the values
scale(frame$speed)
head(scale(frame[1]),5) # returns the first five values
quantile(frame$dist) 
summary(frame $ speed)