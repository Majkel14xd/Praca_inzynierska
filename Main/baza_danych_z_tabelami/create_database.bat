@echo off

REM Set MySQL connection parameters
set MYSQL_HOST=192.168.100.12
set MYSQL_PORT=3306
set MYSQL_USER=Majkel14xd
set MYSQL_PASSWORD=***REMOVED_DB_PASSWORD***

REM Set database name
set DATABASE_NAME=rain_measurement_system

REM Set the path to the mysql executable
set MYSQL_EXECUTABLE=C:\xampp\mysql\bin\mysql.exe

REM Create the database
%MYSQL_EXECUTABLE% -h %MYSQL_HOST% -P %MYSQL_PORT% -u %MYSQL_USER% -p%MYSQL_PASSWORD% -e "CREATE DATABASE IF NOT EXISTS %DATABASE_NAME%;"

REM Switch to the database
%MYSQL_EXECUTABLE% -h %MYSQL_HOST% -P %MYSQL_PORT% -u %MYSQL_USER% -p%MYSQL_PASSWORD% -e "USE %DATABASE_NAME%;"

REM Create water_sensor table
%MYSQL_EXECUTABLE% -h %MYSQL_HOST% -P %MYSQL_PORT% -u %MYSQL_USER% -p%MYSQL_PASSWORD% -D %DATABASE_NAME% -e "CREATE TABLE IF NOT EXISTS `water_sensor` (`ID` INT NOT NULL AUTO_INCREMENT,`Data_odczytu` DATE NOT NULL, `Godzina_odczytu` TIME NOT NULL,`Wartosc` INT NOT NULL,`Wartosc_tekstowa` VARCHAR(255) NOT NULL,`Alert` VARCHAR(255) NOT NULL,PRIMARY KEY (`ID`)) ENGINE = InnoDB;"

REM Create rain_gauge table
%MYSQL_EXECUTABLE% -h %MYSQL_HOST% -P %MYSQL_PORT% -u %MYSQL_USER% -p%MYSQL_PASSWORD% -D %DATABASE_NAME% -e "CREATE TABLE IF NOT EXISTS `rain_gaugae` (`ID` INT NOT NULL AUTO_INCREMENT,`Data_odczytu` DATE NOT NULL, `Godzina_odczytu` TIME NOT NULL,`Wartosc` INT NOT NULL,PRIMARY KEY (`ID`)) ENGINE = InnoDB;"

REM Create rain_sensor table
%MYSQL_EXECUTABLE% -h %MYSQL_HOST% -P %MYSQL_PORT% -u %MYSQL_USER% -p%MYSQL_PASSWORD% -D %DATABASE_NAME% -e "CREATE TABLE IF NOT EXISTS `rain_sensor` (`ID` INT NOT NULL AUTO_INCREMENT,`Data_odczytu` DATE NOT NULL,`Godzina_odczytu` TIME NOT NULL, `Wartosc` INT NOT NULL,`Wartosc_tekstowa` VARCHAR(255) NOT NULL,PRIMARY KEY (`ID`)) ENGINE = InnoDB;"

REM Create rain_sensor table
%MYSQL_EXECUTABLE% -h %MYSQL_HOST% -P %MYSQL_PORT% -u %MYSQL_USER% -p%MYSQL_PASSWORD% -D %DATABASE_NAME% -e "CREATE TABLE `rain_measurement_system`.`logs` (`ID` INT NOT NULL AUTO_INCREMENT , `Data_zdarzenia` DATE NOT NULL , `Godzina_zdarzenia` TIME NOT NULL , `Opis_zdarzenia` VARCHAR(255) NOT NULL , PRIMARY KEY (`ID`)) ENGINE = InnoDB;"

REM Create device_info table
%MYSQL_EXECUTABLE% -h %MYSQL_HOST% -P %MYSQL_PORT% -u %MYSQL_USER% -p%MYSQL_PASSWORD% -D %DATABASE_NAME% -e "CREATE TABLE rain_measurement_system.device_info (`ID` INT NOT NULL AUTO_INCREMENT , `Device_mac_address` VARCHAR(17) NOT NULL , `Network_ssid` VARCHAR(30) NOT NULL , `Network_ip` VARCHAR(30) NOT NULL , `Database_name` VARCHAR(50) NOT NULL , `Database_ip` VARCHAR(30) NOT NULL , `Database_port` INT(10) NOT NULL , `Database_user_name` VARCHAR(50) NOT NULL , `Data_aktualizacji` DATE NOT NULL , `Czas_aktualizacji` TIME NOT NULL , PRIMARY KEY (`ID`) ) ENGINE = InnoDB;"

REM Confirm completion
echo Database and tables created successfully.
pause