#exercise(create an excel file, containg three sheets) :)
path = ("~/Desktop/dsp R/score_data.xlsx")

ali = read_excel(path, sheet = "Sheet1")
amal = read_excel(path, sheet = "Sheet2")
rawan = read_excel(path, sheet = "Sheet3")


ali_score1 = sum(ali[1,1:4])
ali_score2 = sum(ali[2,1:4])
ali_score3 = sum(ali[3,1:4])
ali_score4 = sum(ali[4,1:4])

ali $ score = c(ali_score1,ali_score2,ali_score3,ali_score4)

amal_score1 = sum(amal[1,1:4])
amal_score2 = sum(amal[2,1:4])
amal_score3 = sum(amal[3,1:4])

amal $ score = c(amal_score1,amal_score2,amal_score3)

rawan_score1 = sum(rawan[1,1:4])
rawan_score2 = sum(rawan[2,1:4])
rawan_score3 = sum(rawan[3,1:4])
rawan_score4 = sum(rawan[4,1:4])

rawan $ score = c(rawan_score1,rawan_score2,rawan_score3,rawan_score4)

amal = rbind(amal, c(0,0,0,0,0))

v1 = c(0,0,0,0)
v2 = c(0,0,0,0)
v3 = c(0,0,0,0)
v4 = c(0,0,0,0)
score = c(0,0,0,0)
all_df = data.frame(v1, v2, v3, v4, score)

for(i in 1:4){ #column
  for(j in 1:4){ #rows
    all_df[i,j]= (ali[i,j] + amal[i,j] + rawan[i,j]) / 3
  }
}

allOne = sum(all_df[1, 1:4])
allTwo = sum(all_df[2, 1:4])
allThree = sum(all_df[3, 1:4])
allFour = sum(all_df[4, 1:4])

all_df $ score = c(allOne, allTwo, allThree, allFour)





