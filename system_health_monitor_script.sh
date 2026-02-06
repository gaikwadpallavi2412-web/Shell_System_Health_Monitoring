#!/bin/bash
# Project 1: Linux System Health Monitoring Script
# Requirement :
<< comment
Create a Bash script that:
				1. Monitors Disk, Memory, CPU
				2. Checks service status
				3. Logs warnings using logger
comment

# defining disk_threshold and memory_threshold
disk_threshold=80
memory_threshold=75
cpu_threshold=75
log_file=/mnt/c/users/pallavi/desktop/courses/Linux/shellscript/Shell_Project/system_health_monitor/logs/system_health_monitor_log.log


# Function for Checking the disk utilization for drive C and D
disk_check(){
	disk_c=$(df -h | grep -F 'C:\' | awk '{print $5}' | sed 's/%//' | awk 'NR==1{print}')
	disk_d=$(df -h | grep -F 'D:\' | awk '{print $5}' | sed 's/%//' | awk 'NR==2{print}')
	if [[ $disk_c -gt $disk_threshold  ]]
	then 
		#logger "[$(date)] : DISK SPACE ALERT on $(hostname) : C:\ : ${disk_c}% used"	
		echo "[$(date)] : DISK ALERT : C:\ : ${disk_c}%" >> $log_file
	elif [[ $disk_d -gt $disk_threshold ]]
	then
		#logger "[$(date)] : DISK SPACE ALERT on $(hostname): D:\ : ${disk_d}% used"
                echo "[$(date)] : DISK ALERT : D:\ : ${disk_d}%" >> $log_file
	
	else
		#logger "[$(date)] : DISK SPACE USAGE on $(hostname): C:\ : ${disk_c}% used"
		#logger "[$(date)] : DISK SPACE USAGE on $(hostname): D:\ : ${disk_d}% used"
		echo "[$(date)] : DISK OK : C:\ : ${disk_c}%" >> $log_file
		echo "[$(date)] : DISK OK : D:\ : ${disk_d}%" >> $log_file
	fi
}

# Function for Checking memory health
mem_check(){
	mem_usage=$(free | awk '/Mem/ {printf "%.0f", $3/$2 * 100}')
	if [[ $mem_usage -gt $memory_threshold  ]]
        then
                #logger "[$(date)] : MEMORY SPACE ALERT on $(hostname) : ${mem_usage}% used"
                echo "[$(date)] : MEMORY ALERT : ${mem_usage}%" >> $log_file
        else
                #logger "[$(date)] : MEMORY SPACE USAGE on $(hostname) : ${mem_usage}% used"
                echo "[$(date)] : MEMORY OK : ${mem_usage}%" >> $log_file
        fi

}

# Function for checking CPU load
cpu_check(){
	cpu_usage=$(uptime | awk -F'load average:' '{print $2}' | cut -d, -f1 | awk -F. '{print $1}')
	if [[ $cpu_usage -gt $cpu_threshold ]]
	then
		 #logger "[$(date)] : CPU SPACE ALERT on $(hostname) : ${cpu_usage}% used"
                echo "[$(date)] : CPU SPACE ALERT : ${cpu_usage}%" >> $log_file
        else
                #logger "[$(date)] : CPU SPACE USAGE on $(hostname) : ${cpu_usage}% used"
                echo "[$(date)] : CPU SPACE OK : ${cpu_usage}%" >> $log_file
        fi
}

service_check() {
	service_name="ssh"
	systemctl is-active --quiet $service_name
	if [[ $? -ne 0 ]]
	then
		#logger "[$(date)] : SERVICE ALERT : $service_name is down on $(hostname)"
                echo "[$(date)] : SERVICE ALERT : ${service_name} is DOWN" >> $log_file
	else
		#logger "[$(date)] : SERVICE OK : $service_name is OK $(hostname)"
                echo "[$(date)] : SERVICE OK : ${service_name} is OK" >> $log_file
	fi


}

#to loop all the check we can use loop (for/while/until) here
disk_check
mem_check
cpu_check
service_check


