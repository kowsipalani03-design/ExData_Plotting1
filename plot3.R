hpc <- read.table("household_power_consumption.txt", header = TRUE,
                  sep = ";", na.strings = "?", stringsAsFactors = FALSE)
df <- hpc[hpc$Date %in% c("1/2/2007", "2/2/2007"), ]
df$datetime <- strptime(paste(df$Date, df$Time),
                        format = "%d/%m/%Y %H:%M:%S")

png("plot3.png", width = 480, height = 480)
plot(df$datetime, df$Sub_metering_1, type = "l",
     xlab = "", ylab = "Energy sub metering")
lines(df$datetime, df$Sub_metering_2, col = "red")
lines(df$datetime, df$Sub_metering_3, col = "blue")
legend("topright", lty = 1, col = c("black", "red", "blue"),
       legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"))
dev.off()

