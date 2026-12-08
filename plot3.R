d <- read.table("household_power_consumption.txt", sep=";", header=TRUE, na.strings="?")
d <- d[d$Date %in% c("1/2/2007","2/2/2007"), ]
d$dt <- as.POSIXct(strptime(paste(d$Date, d$Time), "%d/%m/%Y %H:%M:%S"))
png("plot3.png", width=480, height=480)
plot(d$dt, d$Sub_metering_1, type="l", xlab="", ylab="Energy sub metering")
lines(d$dt, d$Sub_metering_2, col="red")
lines(d$dt, d$Sub_metering_3, col="blue")
legend("topright", lty=1, col=c("black","red","blue"),
       legend=c("Sub_metering_1","Sub_metering_2","Sub_metering_3"))
dev.off()