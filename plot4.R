hpc <- read.table("household_power_consumption.txt", header = TRUE,
                  sep = ";", na.strings = "?", stringsAsFactors = FALSE)
df <- hpc[hpc$Date %in% c("1/2/2007", "2/2/2007"), ]
df$datetime <- strptime(paste(df$Date, df$Time),
                        format = "%d/%m/%Y %H:%M:%S")

png("plot4.png", width = 480, height = 480)
par(mfrow = c(2, 2))

plot(df$datetime, df$Global_active_power, type = "l",
     xlab = "", ylab = "Global Active Power")

plot(df$datetime, df$Voltage, type = "l",
     xlab = "datetime", ylab = "Voltage")

plot(df$datetime, df$Sub_metering_1, type = "l",
     xlab = "", ylab = "Energy sub metering")
lines(df$datetime, df$Sub_metering_2, col = "red")
lines(df$datetime, df$Sub_metering_3, col = "blue")
legend("topright", lty = 1, bty = "n", col = c("black", "red", "blue"),
       legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"))

plot(df$datetime, df$Global_reactive_power, type = "l",
     xlab = "datetime", ylab = "Global_reactive_power")

dev.off()
