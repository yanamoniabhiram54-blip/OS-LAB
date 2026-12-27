python3 3a.py
printf "Linux\nOperating Systems\n" > source.txt
python3 3b.py source.txt destination.txt
cat destination.txt
cmp source.txt destination.txt && echo "Files match"
