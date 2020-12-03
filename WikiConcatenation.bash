rm out;
echo "This page is a concatenation of all the others for easy ctrl-f." >> out;
echo "The underlined text ending by .md represents the name of the file containing the text that follows" >> out;
echo "___" >> out;
rm One-Page-Wiki.md;
for f in *.md; do
 echo "<ins>"
 echo "$f"
 echo "</ins>"
 echo "___" >> out;
 echo "";
 echo "";
 cat "$f";
 echo "";
 echo "";
 echo "___" >> out;
done >> out && mv out One-Page-Wiki.md
grep -v "\[\[" One-Page-Wiki.md > out
mv out One-Page-Wiki.md
grep -v "<img" One-Page-Wiki.md > out
mv out One-Page-Wiki.md
grep -v ".png" One-Page-Wiki.md > out
mv out One-Page-Wiki.md
grep -v ".jpg" One-Page-Wiki.md > out
mv out One-Page-Wiki.md
