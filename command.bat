
Remove-Item "lex.yy.c", "miniDELsyt.tab.c", "miniDELsyt.tab.h"
flex miniDELlex.l
bison -d miniDELsyt.y 
gcc lex.yy.c miniDELsyt.tab.h -o miniDELlex -lfl -ly
gcc lex.yy.c miniDELsyt.tab.c miniDELtabS.h miniDELtabS2.h globals.c -o miniDELlex -lfl -ly
./miniDELlex.exe exemple.txt 