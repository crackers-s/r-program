#steps to installing dplyr library:
 # 1- tools
 # 2- install packages
 # 3- write name of library, then press install

#data manipulation with library(dplyr):
library(dplyr)
df_primary <- tribble( ~ID, ~Y, # ~ used for column headers
                       'A', 5,
                       "B", 5,
                       "C", 8,
                       "D", 0,
                       "F", 9)

df_secondary <- tribble( ~ID, ~Z,
                         "A", 30,
                         "B", 21,
                         "C", 22,
                         "D", 25,
                         "E", 29)
df_secondary
df_primary

# 1.left join: (takes everything on the left side on the table that is also similiar on the right table and joins them,
 #if one element is not present on right its replaced by NA. table order does matter in join)
left_join(df_primary, df_secondary, by = "ID") # column 'ID' is shared in both tables, so they were joined by it, and since 'E' isn't in the left table, it is ignored


# 2.right join (similiar as left join but everything is using the right table)
right_join(df_primary, df_secondary, by = "ID")# column 'ID' is shared in both tables, so they were joined by it, and since 'F' isn't in the right table, it is ignored

# 3.inner join (intersection, takes everything that is similiar in both tables without NA)
inner_join(df_primary, df_secondary, by = "ID")# column 'ID' is shared in both tables, so they were joined by it, and 'E' and 'F' are both ignored

# 4.full join(union takes everything in both tables even if there are missing variables)
full_join(df_primary, df_secondary, by = "ID")

#exercise 1:
m1 <- tribble( ~ID, ~X,
                         "A", 3,
                         "B", 4,
                         "C", 7,
                         "D", 8)
m1
m2 <- tribble( ~ID, ~Y,
                         "A", 14,
                         "B", 10,
                         "C", 12,
                         "F", 11)
m2
m3 <- tribble( ~ID, ~Z,
                         "A", 30,
                         "B", 40,
                         "L", 50,
                         "M", 60)

full_join(m1, full_join(m2, m3, by = "ID"), by = "ID")


#exercise 2: (using left&right join to join both tables as a full join)
lj = left_join(df_primary, df_secondary, by = "ID")
lj
rj = right_join(df_primary, df_secondary, by = "ID")
rj
fj = cbind(lj, subset(rj, subset = is.na(Y))) #is.na -> combines the original condition with a check that filters out NA values.
fj









                        






