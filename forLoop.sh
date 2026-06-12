#!/bin/bash

fun(){
        for ((i=0;i<5;i++))
        do
                echo "$i Loop is running"
        done
}

fun

echo "Loop is Ended"
