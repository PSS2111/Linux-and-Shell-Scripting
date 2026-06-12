#!/bin/bash

# this is shaabam code #!/bin/bash 

fun(){
i=0
while [ $i -le 5 ]

do
        echo "loop is running"
        (($i++))
done

}

fun

echo "Loop is Ended"
