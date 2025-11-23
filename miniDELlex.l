%{  
    #include <stdio.h>
    #include <stdlib.h>
    #include "globals.h" 
    #include "miniDELsyt.tab.h"
    extern YYSTYPE yylval;
    

%}

%option noyywrap 
%option yylineno
<<<<<<< HEAD
=======

>>>>>>> ccd4abd324532fe2541d6ea44f65f7b1fe413d2d
lettre [a-zA-Z]
chiffre [1-9][0-9]*|0
idf {lettre}({lettre}|{chiffre})*
entier -?{chiffre}+
real {entier}\.{chiffre}+
<<<<<<< HEAD

string '\''([^'\n]|'')*'\''  
COMMENTAIRE "//".*|"/\*".*"\*/"


%%
"PROGRAMME" {
    printf("PROGRAMME ");
    colonne += strlen(yytext);
    inserer2(yytext, "MOT CLE"); 
    return mc_prog; }

"VAR" {
    printf("VAR \n");
    colonne += strlen(yytext);
    inserer2(yytext, "MOT CLE");
    return mc_var;}
=======
string ['].*[']
chaine_commentaire (%%[^\n]*)

%%
"PROGRAM" {printf("PROGRAM ");colonne += strlen(yytext);inserer2(yytext, "MOT CLE");return mc_prog; }

"VAR" {printf("VAR ");colonne += strlen(yytext);inserer2(yytext, "MOT CLE");return mc_var;}
>>>>>>> ccd4abd324532fe2541d6ea44f65f7b1fe413d2d

"BEGIN" {printf("BEGIN ");colonne += strlen(yytext);inserer2(yytext, "MOT CLE"); return mc_beg; }

"END." {
    printf("END. ");
    colonne += strlen(yytext);
    inserer2(yytext, "MOT CLE");
    return mc_endp; }

"INTEGER" {
    printf("INTEGER");
    colonne += strlen(yytext);
    inserer2(yytext, "MOT CLE");
    return mc_integer; }

"FLOAT" {
    printf("FLOAT ");
    colonne += strlen(yytext);
    inserer2(yytext, "MOT CLE");
    return mc_float; }

"CONST" {
    printf("CONST ");
    colonne += strlen(yytext);
    inserer2(yytext, "MOT CLE");
     return mc_cst; }


"IF" {
    printf("IF ");
    colonne += strlen(yytext);
    inserer2(yytext, "MOT CLE");
     return mc_if; }

"ELSE" {
    printf("ELSE ");
    colonne += strlen(yytext);
    inserer2(yytext, "MOT CLE");
     return mc_else; }

"FOR" {
    printf("FOR ");
    colonne += strlen(yytext);
    inserer2(yytext, "MOT CLE");
     return mc_for; }

"WHILE" {
    printf("WHILE ");
    colonne += strlen(yytext);
    inserer2(yytext, "MOT CLE");
     return mc_while; }

"ReadIn" {
    printf("ReadIn ");
    colonne += strlen(yytext);
    inserer2(yytext, "MOT CLE");
     return mc_readln; }
"WriteLn" {
    printf("WriteLn ");
    colonne += strlen(yytext);
    inserer2(yytext, "MOT CLE");
    return mc_writeln; }


{idf} {  
    if (strlen(yytext) > 7) 
    {
      printf("Erreur Lexical : %s dans la ligne %d et a la colonne %d est trop long ",yytext ,yylineno ,colonne);    }
    else 
    {
        printf("%s ", yytext);
        inserer(yytext, "IDF", "\0", 0, "\0");
        yylval.str = strdup(yytext);
        colonne += strlen(yytext);
        return (idf);
    }
}

{entier} {
    int valeur = atoi(yytext);
    if (valeur < -32768 || valeur > 32767) {
        printf("Erreur Lexical : %s est trop long dans la ligne %d et a la colonne %d.",yytext ,yylineno ,colonne); 
    }
     else {
        printf("%s", yytext);
        inserer(yytext, "CST", "INTEGER", atoi(yytext), "\0");
        colonne += strlen(yytext);
        return (entier);
    }
}


{real} {
       int partieEntiere = atoi(yytext);
      char *PartieDecimal = strchr(yytext, '.');
 if (partieEntiere >= -32768 && partieEntiere < 32768) {
    if (PartieDecimal != NULL) {
        int ValeurDecimal = atoi(PartieDecimal + 1);
        if (ValeurDecimal >= 0 && ValeurDecimal < 32768) {
            printf("%s", yytext);
            colonne += strlen(yytext);
        } else {
            printf("Erreur Lexical dans la ligne %d et a la colonne %d :la partie decimale de reel %s depasse la limite !\n",yylineno, colonne, yytext); 
        }
    } else {
        printf("REEL : %s\n", yytext);
        colonne += strlen(yytext);
    }
 } else {
            printf("Erreur Lexical dans la ligne %d et a la colonne %d :la partie entiere de reel %s depasse la limite !\n",yylineno, colonne, yytext); 
       }
 inserer(yytext, "CST", "INTEGER", atof(yytext), "\0");
 return(real);
}

{string} {
    colonne += strlen(yytext);
    printf("%s", yytext); 
    inserer(yytext, "CST", "CHARACTER", 0, yytext); 
    return(string);
}

<<<<<<< HEAD
{COMMENTAIRE} {
    printf("COMMENTAIRE\n");
    int i = 0;
    for (i = 0; i < strlen(yytext); i++) {
        if (yytext[i] == '\n') {
            colonne = 1;} 

         else  colonne++;
    }
}
=======
>>>>>>> ccd4abd324532fe2541d6ea44f65f7b1fe413d2d


            
"=" {printf("=");
    colonne += 1;
    inserer2(yytext, "SEPARATEUR");
     return aff; }

"!=" {printf("!=");
      colonne= colonne + strlen(yytext); 
      inserer2(yytext, "SEPARATEUR"); 
      return diff; }

"==" {printf("==");
      colonne= colonne + strlen(yytext); 
      inserer2(yytext, "SEPARATEUR");
       return egal; }

"<" {printf("<");
      colonne= colonne + strlen(yytext); 
      inserer2(yytext, "SEPARATEUR");
       return inf; }

"<=" {printf("<=");
      colonne= colonne + strlen(yytext); 
      inserer2(yytext, "SEPARATEUR");
       return infegl; }

">" {printf(">");
      colonne= colonne + strlen(yytext); 
      inserer2(yytext, "SEPARATEUR");
       return sup; }

">=" {printf(">=");
      colonne= colonne + strlen(yytext); 
      inserer2(yytext, "SEPARATEUR");
       return supegl; }

"," {printf(",");
      colonne= colonne + strlen(yytext); 
      inserer2(yytext, "SEPARATEUR");
       return vrg; }

";" {printf(";");
      colonne= colonne + strlen(yytext); 
      inserer2(yytext, "SEPARATEUR");
       return pntvg; }



"+" {printf("+");
      colonne= colonne + strlen(yytext); 
      inserer2(yytext, "SEPARATEUR");
       return som; }

"-" {printf("-");
      colonne= colonne + strlen(yytext); 
      inserer2(yytext, "SEPARATEUR");
       return soustr; }

"*" {printf("*");
      colonne= colonne + strlen(yytext); 
      inserer2(yytext, "SEPARATEUR");
      return mult; }

"/" {printf("/");
      colonne= colonne + strlen(yytext); 
      inserer2(yytext, "SEPARATEUR");
       return mc_div; }

"&&" {printf("&&");
      colonne= colonne + strlen(yytext); 
      inserer2("AND", "SEPARATEUR");
       return etlog; }

"||" {printf("||");
      colonne= colonne + strlen(yytext); 
      inserer2("OU", "SEPARATEUR");
       return oulog; }

"!" {printf("!");
      colonne= colonne + strlen(yytext); 
      inserer2(yytext, "SEPARATEUR");
      return negt; }

"(" {printf("(");
      colonne= colonne + strlen(yytext); 
      inserer2(yytext, "SEPARATEUR");
       return parto; }

")" {printf(")");
      colonne= colonne + strlen(yytext); 
      inserer2(yytext, "SEPARATEUR");
       return partf; }

"{" {printf("{");
      colonne= colonne + strlen(yytext); 
      inserer2(yytext, "SEPARATEUR");
       return acco; }

"}" {printf("}");
      colonne= colonne + strlen(yytext); 
      inserer2(yytext, "SEPARATEUR");
       return accf; }

"[" {printf("[");
      colonne= colonne + strlen(yytext); 
      inserer2(yytext, "SEPARATEUR");
      return cro; }

"]" {printf("]");
      colonne= colonne + strlen(yytext); 
      inserer2(yytext, "SEPARATEUR");
       return crf; }

":" {printf(":");
      colonne= colonne + strlen(yytext); 
      inserer2(yytext, "SEPARATEUR");
       return dpt; }


[ \t] {
    colonne += strlen(yytext);
}
\n {
    colonne = 1;
}

{chaine_commentaire} {colonne= colonne + strlen(yytext); }

. {
    printf("Erreur lexical dans la Ligne  %d: colonne: %d: %s \n", yylineno, colonne, yytext);
    colonne += strlen(yytext);
}
%%
