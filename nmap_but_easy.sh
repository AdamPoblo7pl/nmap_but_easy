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
echo "choose your scan technique:"
echo "1. -sS TCP SYN port scan (Default)--------sends a SYN packet to find open ports without completing the 3-way handshake."
echo " "
echo "2. -sT TCP connect port scan--------------performs full 3-way handshake."
echo " "
echo "3. -sU UDP port scan----------------------does not perform handshake."
echo " "
echo "4. -sA TCP ACK port scan------------------Sends ACK packets. RST reply means unfiltered (no firewall). No reply means filtered (firewall blocks it)."
echo " "
echo "5. -sW TCP Window port scan---------------Sends ACK. Checks RST window size: positive means open, zero means closed. Works only on legacy systems."
echo " "
echo "6. -sM TCP Maimon port scan---------------Sends FIN/ACK. No reply means open/filtered. RST reply means closed. Works only on legacy BSD systems."
echo ""
read choice
if [[ $choice == 2 ]]; then
	arguments=" -sT"
elif [[ $choice == 3 ]]; then
	arguments=" -sU"
elif [[ $choice == 4 ]]; then
	arguments=" -sA"
elif [[ $choice == 5 ]]; then
	arguments=" -sW"
elif [[ $choice == 6 ]]; then
	arguments=" -sM"
else
	arguments=" -sS"
fi
nmap $target $arguments
