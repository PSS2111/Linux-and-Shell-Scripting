#!/bin/bash

read -p "Please Enter the Name :" naam
names=("john" "Marry" "Marshal")

echo ${names[0]}

for i in ${names[@]}
do
        echo $i
done

if [ $naam == "Marry" ]
then
        echo "Name is $naam"
else
        echo "Name not Found"
fi
