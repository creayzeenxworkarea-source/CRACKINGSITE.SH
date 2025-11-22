#!/bin/bash
# Bash Script for Hide SITE URL Created by KP

url_checker() {
    if [ ! "${1//:*}" = http ]; then
        if [ ! "${1//:*}" = https ]; then
            echo -e "\e[31m[!] Invalid URL. Please use http or https.\e[0m"
            exit 1
        fi
    fi
}


echo -e "\n\e[38;5;82m███████████████████████\e[0m"
echo -e "\e[38;5;82m███\e[0m   \e[1;37mCRACKING SITE\e[0m   \e[38;5;82m███\e[0m"
echo -e "\e[38;5;82m███████████████████████\e[0m"
echo -e "\e[38;5;82m      ▄████████▄      \e[0m"
echo -e "\e[38;5;82m    ▄█▀        ▀█▄    \e[0m"
echo -e "\e[38;5;82m   █▀   ▄▄▄▄     ▀█   \e[0m"
echo -e "\e[38;5;82m  █    █▀  ▀█     █  \e[0m"

# ---- Neon Key (center decoration) ----
echo -e "\e[38;5;82m  █\e[0m    \e[1;31m   ▄▄▄   \e[1;33m==>\e[0m\e[38;5;82m █  \e[0m"
echo -e "\e[38;5;82m  █\e[0m    \e[1;31m  █   █  \e[1;33m|====\e[0m\e[38;5;82m█  \e[0m"
echo -e "\e[38;5;82m  █\e[0m    \e[1;31m   ▀▀▀   \e[1;33m'----\e[0m\e[38;5;82m█  \e[0m"
# --------------------------------------

echo -e "\e[38;5;82m   █     ▀██▀      █   \e[0m"
echo -e "\e[38;5;82m    █             █    \e[0m"
echo -e "\e[38;5;82m     ▀█▄       ▄█▀     \e[0m"
echo -e "\e[38;5;82m       ▀████████▀      \e[0m\n"
echo -e "\e[1;31;42m ### SITE URL ###\e[0m \n"
echo -n "Paste SITE URL here (with http or https): "
read SITE
url_checker $SITE
sleep 1
echo "Processing and Modifying SITE URL"
echo ""
short=$(curl -s https://is.gd/create.php\?format\=simple\&url\=${phish})
shorter=${short#https://}
echo -e "\n\e[1;31;42m ### CRACKING Domain ###\e[0m"
echo 'Domain to CRACKING the SITE URL (with http or https), ex: https://google.com, http://anything.org :'
echo -en "\e[32m=>\e[0m "
read CRACKING
url_checker $CRACKING
echo -e '\nType social engineering words: (like free-money, best-pubg-tricks)'
echo -e "\e[31mDon't use space just use '-' between social engineering words\e[0m"
echo -en "\e[32m=>\e[0m "
read words
if [[ -z "$words" ]]; then
echo -e "\e[31m[!] No words.\e[0m"
echo -e "\nGenerating CRACKING SITE Link...\n"
final=$CRACKING@$shorter
echo -e "Here is the CRACKING SITE URL:\e[32m ${final} \e[0m\n"
exit
fi
if [[ "$words" =~ " " ]]; then
echo -e "\e[31m[!] Invalid words. Please avoid space.\e[0m"
echo -e "\nGenerating CRACKINGSITE Link...\n"
final=$CRACKING@$shorter
echo -e "Here is the CRACKING SITE URL:\e[32m ${final} \e[0m\n"
exit
fi
# Minor fix: Trim trailing newline from shorter variable to avoid malformed URL
shorter=$(echo -n "$shorter")
echo -e "\nGenerating CRACKING SITE Link...\n"
final=$CRACKING-$words@$shorter
echo -e "Here is the CRACKING SITE URL:\e[32m ${final} \e[0m\n"