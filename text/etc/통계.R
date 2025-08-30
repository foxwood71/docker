mydata <- read.csv("examscore.csv")
head(mydata)
mydata$gender

# Pie chart
mytable <- table(mydata$gender)
mytable
names(mytable)
names(mytable) <- c("여자", "남자")
mytable

pie(mytable)

pie(mytable, main="학생 성별분포")

text(0.3, 0.3, "33.3%")
text(-0.3, -0.3, "66.7%")

set.seed(1234)
x <- sample(1:10, 6)
x

# x의 분산
x_bar <- mean(x)
my_var <- sum((x-x_bar)^2)/(6-1)
my_var

var(x)

# x의 표준편차
sqrt(var(x))

sd(x)


# Sample Data 만들기
x1 <- rep(5,10)
y1 <- c(1:10)
z1 <- c(3,4,5,6,7,4,5,6,5,5)

# 히스토그램
hist(x1, breaks = 0:10)
hist(y1, breaks = 0:10)
hist(z1, breaks = 0:10)

# 표준편차
sd(x1)
sd(y1)
sd(z1)

# 평균값
mean(x1)
mean(y1)
mean(z1)

# 중간값
median(x1)
median(y1)
median(z1)

# 사용자 정의 함수
# 방법1
(67 - 32 ) * 5 / 9
(45 - 32 ) * 5 / 9
(92 - 32 ) * 5 / 9
(83 - 32 ) * 5 / 9
(70 - 32 ) * 5 / 9

# 방법2 Vector 계산
tempF <- c(67,45,92,83,70)
(tempF - 32 ) * 5 / 9

# 사용자 정의함수
convFtoC <- function(tempF){
  result <- (tempF - 32) * 5 / 9
  return(result)
}

convFtoC(67)
convFtoC(c(67,45,92,83,70)) # Vector
