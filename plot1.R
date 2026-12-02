hpc <- read.table("household_power_consumption.txt", header = TRUE,
                  sep = ";", na.strings = "?", stringsAsFactors = FALSE)
df <- hpc[hpc$Date %in% c("1/2/2007", "2/2/2007"), ]
df$datetime <- strptime(paste(df$Date, df$Time),
                        format = "%d/%m/%Y %H:%M:%S")

png("plot1.png", width = 480, height = 480, type = "cairo")
hist(df$Global_active_power, col = "red",
     main = "Global Active Power",
     xlab = "Global Active Power (kilowatts)")
dev.off()
