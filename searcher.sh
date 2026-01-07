#!/bin/bash

#Colours
greenColour="\e[0;32m\033[1m"
endColour="\033[0m\e[0m"
redColour="\e[0;31m\033[1m"
blueColour="\e[0;34m\033[1m"
yellowColour="\e[0;33m\033[1m"
purpleColour="\e[0;35m\033[1m"
turquoiseColour="\e[0;36m\033[1m"
grayColour="\e[0;37m\033[1m"

function ctrl_c(){
  echo -e "\n\n${redColour}[!] Leaving....${endColour}\n"
  tput cnorm; exit 1
}

#ctrl_c
trap ctrl_c INT

#Global variables
main_url="https://htbmachines.github.io/bundle.js"

#Functions
function helpPanel(){
  echo -e "\n${yellowColour}[+]${endColour}${grayColour} Use mode:${endColour}\n"
  echo -e "\t${turquoiseColour}u)${endColour}${grayColour} Update database${endColour}"
  echo -e "\t${turquoiseColour}m)${endColour}${grayColour} Looking properties by machine name${endColour}"
  echo -e "\t${turquoiseColour}i)${endColour}${grayColour} Looking machine name by IP address${endColour}"
  echo -e "\t${turquoiseColour}o)${endColour}${grayColour} Get machines by OS${endColour}"
  echo -e "\t${turquoiseColour}y)${endColour}${grayColour} Get youtube video resolution${endColour}"
  echo -e "\t${turquoiseColour}d)${endColour}${grayColour} Get machines by difficulty${endColour}"
  echo -e "\t${turquoiseColour}s)${endColour}${grayColour} Get machines by Skill${endColour}"
  echo -e "\t${turquoiseColour}h)${endColour}${grayColour} Show help text${endColour}\n"

}


function searchMachine(){
  machineName=$1
  machineProperty="$(cat bundle.js | awk "/name: \"$machineName\"/,/resuelta:/" | grep -vE "id:|sku:|resuelta" | tr -d '"' | tr -d ',' | sed 's/^ *//')"

  if [ "$machineProperty" ]; then
    echo -e "\n${yellowColour}[+]${endColour}${grayColour}${endColour}${greenColour} $machineName${endColour}${grayColour} Machine propierties:${endColour}"
    echo -e "\n${grayColour}$machineProperty${endColour}"
  else
    echo -e "\n${yellowColour}[!]${endColour}${redColour} The machine doesnt exist${endColour}\n"
  fi
}

function updateFiles(){
  tput civis
  echo -e "\n${yellowColour}[!]${endColour}${grayColour} Searching pending updates....${endColour}"
  sleep 2
  if [ ! -f bundle.js ] ; then
      echo -e "\n${yellowColour}[!]${endColour}${grayColour} Downloading bundle.js database...${endColour}"
      curl -s $main_url > bundle.js 
      js-beautify bundle.js | sponge bundle.js
      echo -e "\n${yellowColour}[+]${endColour}${greenColour} Database updated${endColour}\n"
  else
      curl -s $main_url > bundle.temp.js 
      js-beautify bundle.temp.js | sponge bundle.temp.js

      md5temp="$(md5sum bundle.temp.js | awk '{print $1}')" 
      md5original="$(md5sum bundle.js | awk '{print $1}')" 

      if [ "$md5temp" == "$md5original" ]; then
        echo -e "\n${yellowColour}[!]${endColour}${greenColour} You're update${endColour}\n"
        rm bundle.temp.js
      else
        echo -e "\n${yellowColour}[!]${endColour}${grayColour} Updating......${endColour}"
        sleep 2
        rm bundle.js
        mv bundle.temp.js bundle.js
        echo -e "\n${yellowColour}[!]${endColour}${greenColour} You're update${endColour}\n"

      fi 
  fi
  tput cnorm
}


function searchIP(){
  ipAddress=$1
  machineName=$(cat bundle.js | grep "ip: \"$ipAddress\"" -B 3 | grep "name:" | awk 'NF{print $NF}' | tr -d '"' | tr -d ',')
  
  if [ "$machineName" ]; then
    echo -e "\n${yellowColour}[+]${endColour}${grayColour} The${endColour}${blueColour} $ipAddress${endColour}${grayColour} match the next machine:${endColour}${greenColour} $machineName${endColour}\n"
  else
    echo -e "\n${yellowColour}[!]${endColour}${redColour} The IP address doesnt exist${endColour}\n"
  fi
}

function youtubeLink(){

  machineName=$1
  youtube="$(cat bundle.js | awk "/name: \"$machineName\"/,/resuelta:/" | grep -vE "id:|sku:|resuelta" | tr -d '"' | tr -d ',' | sed 's/^ *//' | grep "youtube" | awk '{print $2}')"
  if [ "$youtube" ]; then
    echo -e "\n${yellowColour}[+]${endColour}${grayColour} Video resolution:${endColour} ${blueColour}$youtube${endColour}\n"    
  else 
    echo -e "\n${yellowColour}[!]${endColour}${redColour} The machine doesnt exist${endColour}\n"
    
  fi  
}

function difficulty(){
  getDifficulty="$(cat bundle.js | grep "dificultad: \"$option\"" -B 5 | grep "name:" | awk 'NF{print $NF}' | tr -d '"' | tr -d ',' | column)" 

  if [ "$getDifficulty" ]; then
    echo -e "\n${yellowColour}[+]${endColour}${grayColour} These are the machines${endColour}${greenColour} $option${endColour}${grayColour} level:${endColour}\n" 
    echo -e "${grayColour}$getDifficulty${endColour}" 
  else
    echo -e "\n${yellowColour}[!]${endColour}${grayCOlour} Put a valid difficulty${endColour}${greenColour} ( Facil, Media, Dificil, Insane )${endColour}\n"
  fi  
}

function oSystem(){
  getSystem="$(cat bundle.js | grep "so: \"$os\"" -B 4 | grep "name:" | awk 'NF{print $NF}' | tr -d ',' | tr -d '"' | column )"
  
  if [ "$getSystem" ]; then
    if [ "$os" ==  "Linux" ]; then
      echo -e "\n${yellowColour}[+]${endColour}${grayColour} Machines with Operation System${endColour}${greenColour} $os:${endColour}\n"
      echo -e "${greenColour} $getSystem ${endColour}\n"
    else
      echo -e "\n${yellowColour}[+]${endColour}${grayColour} Machines with Operation System${endColour}${greenColour} $os:${endColour}\n"
      echo -e "${blueColour} $getSystem ${endColour}\n" 
    fi  
  else
    echo -e "\n${yellowColour}[!]${endColour}${redColour} Wrong OS, Put a valid option${endColour}"
  fi 
}

function getOsDifficulty(){
  getInfo="$(cat bundle.js | grep "so: \"$os\"" -C 4 | grep "dificultad: \"$option\"" -B 5 | grep "name:" | awk '{print $2}' | tr -d ',' | tr -d '"' | column)"
  if [ "$getInfo" ]; then
    echo -e "\n${yellowColour}[+]${endColour}${grayColour} Searching by${endColour}${greenColour} $option${endColour}${grayColour} and${endColour}${greenColour} $os${endColour}\n"
    echo -e "${grayColour}$getInfo ${endColour}"
  else
    echo -e "\n${yellowColour}[!]${endColour}${redColour} Some data is no correct, check!${endColour}"
  fi  
}

function getSkills(){

  skills1="$(cat bundle.js | grep "skills: " -B 6 | grep "$skills" -i -B 6 | grep "name:" | awk 'NF {print $NF}' | tr -d ',' | tr -d '"' | column)"
  if [ "$skills1" ]; then
    echo -e "\n${yellowColour}[+]${endColour}${grayColour} Getting all machines related with${endColoir}${greenColour} $skills${endColour} \n"
    echo -e "${grayColour}$skills1${endColour}"
  else
    echo -e "\n${yellowColour}[!]${endColour}${redColour} Skill not found it! Try again${endColour}\n"
  fi  
}

#Indicators
declare -i parameter_counter=0

#Chivatos
declare -i chivato=0

while getopts "m:uhi:y:d:o:s:" arg; do 
  case $arg in
     m) machineName="$OPTARG"; let parameter_counter+=1;; 
     u) let parameter_counter+=2;; 
     h) ;;  
     i) ipAddress="$OPTARG"; let parameter_counter+=3;;
     y) machineName="$OPTARG"; let parameter_counter+=4;;
     d) option="$OPTARG"; let chivato+=1; let parameter_counter+=5;;
     o) os="$OPTARG";let chivato+=1; let parameter_counter+=6;;  
     s) skills="$OPTARG"; let parameter_counter+=7;;
  esac  
done

if [ $parameter_counter -eq 1 ]; then
  searchMachine $machineName
elif [ $parameter_counter -eq 2 ]; then
  updateFiles
elif [ $parameter_counter -eq 3 ]; then
  searchIP $ipAddress
elif [ $parameter_counter -eq 4 ]; then
  youtubeLink $machineName
elif [ $parameter_counter -eq 5 ]; then
  difficulty 
elif [ $parameter_counter -eq 6 ]; then
  oSystem 
elif [ $chivato -eq 2 ];then
  getOsDifficulty $option $os
elif [ $parameter_counter -eq 7 ]; then
  getSkills $skills
else  
  helpPanel
fi 
