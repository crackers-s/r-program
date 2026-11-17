#credits to dalbah for organization 
#while loops
#ex 1
v = 2.987
while(v <= 4.987){
  v = v + 0.987
  print(c(v, v-2, v-2))
}

#ex 2
x = 10
while(x > 0){
  print(x)
  x = x - 1
}

#ex 3
x = 10
while(x > 0){
  if(x == 6){
    cat(x, "\n")
  }else{
    cat(x, " ")
  }
  x = x - 1
}

#ex 4
set.seed(123)
stock = 50
price = 50
loop <- 1
while(price > 45){
  price <- stock + sample(-10:10, 1)
  loop = loop + 1
  print(price)
}

#repeat
c = 5
repeat{
  print(c)
  c = c + 1
  if (c == 10){
    break
  }
}

#ex 2
b = 1:10
for(id in b){
  if(id == 2){
    break
  }
  print(id)
}

#extra exercises
#printing stars in order
for(i in 1:4){
  for(j in 1:i){
    cat("*")
  }
  cat("\n")
}

#printing 0 only if row and column are the same
for(i in 1:4){
  for(j in 1:i){
    if(i == j){
      cat("0", "\n")
    }else{
      cat("*")
    }
  }
}

# printing in 1 0 2
for(i in 1:4){
  for(j in 1:i){
    if (i == j){
      cat('0')
    }else if(i > j){
      cat("1")
    } else if (j > i){
      cat("2")
    }
  }
  cat("\n")
}
  





