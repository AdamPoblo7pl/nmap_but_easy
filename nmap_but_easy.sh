#!/bin/bash
if [[ $(whoami) != root ]]; then
	echo "pleas run as root"
	exit
fi
target=$1
if [[ $1 == "" ]]; then
	echo "enter target ip: "
	read target
fi
echo "choose port scanning technique:"
echo "1.  -sS TCP SYN port scan (Default)--------sends a SYN packet to find open ports without completing the 3-way handshake."
echo " "
echo "2.  -sT TCP connect port scan--------------performs full 3-way handshake."
echo " "
echo '3.  -sI TCP Idle scan----------------------uses a "Zombie" host IP ID changes to scan targets blindly, hiding your IP completely'
echo " "
echo "4.  -sA TCP ACK port scan------------------Sends ACK packets. RST reply means unfiltered (no firewall). No reply means filtered (firewall blocks it)."
echo " "
echo "5.  -sW TCP Window port scan---------------Sends ACK. Checks RST window size: positive means open, zero means closed. Works only on legacy systems."
echo " "
echo "6.  -sM TCP Maimon port scan---------------Sends FIN/ACK. No reply means open/filtered. RST reply means closed. Works only on legacy BSD systems."
echo " "
echo "7.  -sL No Scan. List targets only---------It performs reverse DNS lookups to list hostnames/IPs but sends zero packets to targets."
echo " "
echo "8.  -sn Disable port scanning--------------It performs host discovery (ping sweep) to find live IPs but completely skips the port scan."
echo " "
echo "9.  -sN TCP Null scan----------------------sends packets with zero TCP flags. No reply means open/filtered; RST means closed. Fails on Windows."
echo " "
echo "10. -sX TCP Xmas scan----------------------sends FIN/PSH/URG flags. No reply means open/filtered; RST means closed. Fails completely on Windows."
read choice
if [[ $choice == 2 ]]; then
	arguments=" -sT"
elif [[ $choice == 3 ]]; then
	arguments=" -sI"
elif [[ $choice == 4 ]]; then
	arguments=" -sA"
elif [[ $choice == 5 ]]; then
	arguments=" -sW"
elif [[ $choice == 6 ]]; then
	arguments=" -sM"
elif [[ $choice == 7 ]]; then
        arguments=" -sL"
elif [[ $choice == 8 ]]; then
        arguments=" -sn"
elif [[ $choice == 9 ]]; then
        arguments=" -sN"
elif [[ $choice == 10 ]]; then
        arguments=" -sX"
else
	arguments=" -sS"
fi
echo " "
echo "Service and version Detection. choose number from -1 to 9 | -1 = off | 0 = lowest intensity | 9 = highest intensity(default 7)"
read SaVDetection
if [[ $SaVDetection > -1 && $SavDetection < 10 ]]; then
	arguments="${arguments} -sV -version-intensity ${SaVDetection}"
fi
echo " "
echo "OS Detection | 1 = on | 0 = off"
read OSDetection
if [[ $OSDetection = 1 ]]; then
	arguments="${arguments} -O"
fi
echo "Timing and Performance. Adjust scan speed and stealth based on your target environment and detection risk from 0(lovest speed and detection risk) to 5(highest speed and detection risk. 5 may miss open ports due to speed)"
read -p "default=3. choose from 0 to 5: " speed
arguments="${arguments} -T${speed}"
echo " "
echo "Port Specification. choose ports to scan(example. from 1 to 1000)"
read -p "first port(default=1)(min=1): " first
read -p "last port(default=100)(max=65535): " last
arguments="${arguments} -p ${first}-${last}"
echo " "
echo "sudo nmap ${target} ${arguments}"
sudo nmap $target $arguments
