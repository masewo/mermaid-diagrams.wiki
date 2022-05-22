git ls-files -o | xargs rm &> /dev/null; \
git status --short | findstr -v ? | cut -b 4- | awk '{
x=$0; gsub(":","꞉", $0); y=$0;
system("git show HEAD^:'\''"x"'\''>'\''"y"'\''")
}' &> /dev/null; \
git add -A &> /dev/null; \
git commit -m "Renamed some file names with a colon that windows accepts" &> /dev/null; \
echo done;