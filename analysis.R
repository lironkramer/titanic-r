library(ggplot2)

# 1. Loading titanic.csv:
df = read.csv("titanic.csv")

# 2. Printing number of rows and average age:
print(nrow(df))
print(mean(df$Age, na.rm = TRUE))

# 3. Creating and saving histogram:
my_histogram = ggplot(df,aes(x = Age)) + 
geom_histogram()+
ggtitle("Age of passengers")
ggsave("age_hist.png", plot = my_histogram)