mkdir -p ~/os-lab/s2/2A
cd ~/os-lab/s2/2A
printf "Permission demo\n" > access.txt
ls -l access.txt
chmod u=rw,g=r,o= access.txt
ls -l access.txt
chmod 640 access.txt
ls -l access.txt

chmod u+x access.txt
ls -l access.txt
chmod go-w access.txt
ls -l access.txt
chmod 600 access.txt
ls -l access.txt

id
ls -l access.txt
chown "$(id -un):$(id -gn)" access.txt
ls -l access.txt

(umask 022; mkdir -p mask022; touch mask022/new.txt; ls -ld mask022; ls -l mask022/new.txt)
(umask 077; mkdir -p mask077; touch mask077/new.txt; ls -ld mask077; ls -l mask077/new.txt)

ps
ps -f
top

sleep 120 &
jobpid=$!
ps -p "$jobpid"
jobs -l
fg
# Press Ctrl+Z to suspend
jobs
bg
jobs
kill "$jobpid"
wait "$jobpid"
jobs

mkdir -p ~/os-lab/s2/2B/script-lab
cd ~/os-lab/s2/2B/script-lab
touch a.txt b.txt
chmod u+x backup.sh
./backup.sh
ls backup
./backup.sh
