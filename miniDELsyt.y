%{
#include "globals.h" 
#include <stdio.h>
#include <stdlib.h>
#include <string.h>


extern FILE *yyin;
char* file_name;
extern int yylineno;
int yylex(void);
int yywrap(void);
void yyerror(const char* s);
%}

%union {
    int     entier;
    char*   str;
    float   reel;
}

%token <str>mc_prog <str>mc_var <str>mc_beg <str>mc_endp 
%token <str>mc_if <str>mc_else <str>mc_for <str>mc_while <str>mc_readln <str>mc_writeln
%token <str>aff <str>diff <str>egal <str>inf <str>infegl <str>sup <str>supegl
%token <str>som <str>soustr <str>mult <str>mc_div <str>etlog 
<str>oulog <str>negt
%token <str>vrg <str>pntvg  <str>parto <str>partf <str>acco <str>accf <str>cro <str>crf <str>dpt 
%token <str>mc_integer  <str>mc_float <str>mc_cst 
%token <str>idf <entier>entier <reel>real 
%token <str>string
%type <str> type_var operat_arthmq
%type <str> dec_tableau

<<<<<<< HEAD
%start PROGRAMME
=======


%start S
>>>>>>> ccd4abd324532fe2541d6ea44f65f7b1fe413d2d

%left mult mc_div
%left som soustr
%left sup supegl egal diff infegl inf
%left oulog  
%left etlog
%left negt

%%

<<<<<<< HEAD
PROGRAMME : mc_prog idf mc_var acco declaration_var accf mc_beg code mc_endp {
    printf("\n Syntaxe correcte \n");
    YYACCEPT;
}
=======
S : mc_prog idf
    mc_var acco
       declaration_var  
       accf
       mc_beg 
       code 
       mc_endp
 {printf("Programme reconnu: %s\n", $2); printf("\n Syntaxe correcte \n"); YYACCEPT;}
;

declaration_var :
    dec declaration_var 
    | dec
    ;

dec :
    dec_simple 
    | dec_tableau 
    | dec_cst 
>>>>>>> ccd4abd324532fe2541d6ea44f65f7b1fe413d2d
;

declaration_var : dec ;

dec : dec_simple | dec_tableau | dec_cst ;

<<<<<<< HEAD
dec_simple : type_var idf_var pntvg ;

type_var : mc_float | mc_integer ;

idf_var : idf vrg idf_var { /* gestion des tableaux ou multiples variables */ }
        | idf 
        ;

dec_tableau : type_var idf cro entier crf pntvg ;
=======
idf_var:
    idf vrg idf_var  {if(doubledeclaration($1)==0){ insererType($1,sauvtype); printf("Variable: %s\n", $1); }
					 else printf("Erreur semantique: double declaration de %s a la ligne et colonne %d\n",$1,yylineno,colonne);
          }
    | idf {if(doubledeclaration($1)==0){ insererType($1,sauvtype); printf("Variable: %s\n", $1); }
					 else printf("Erreur semantique: double declaration de %s a la ligne et colonne %d\n",$1,yylineno,colonne); }
;
    

dec_tableau :
    type_var idf cro entier crf pntvg    {
        if($4<=0) printf("Erreur semantique: la taille de tableau %s doit etre positive a la ligne %d et colonne\n",$4,yylineno,colonne);
		    else {				
			    if ( doubledeclaration($2)==0)
                {insererType($2,sauvtype);}
				    else {
                        printf("Erreur semantique: double declaration de %s a la ligne et colonne %d\n",$1,yylineno,colonne); 
                        } 
                 }
    } 
;

valeur_cst :
    entier {  printf("Valeur constante: %d\n", $1); }
    | real {  printf("Valeur constante: %.2f\n", $1); }
;

dec_cst :
    mc_cst idf aff valeur_cst pntvg {
        printf("Constante: %s \n", $2);
    }
;
;
>>>>>>> ccd4abd324532fe2541d6ea44f65f7b1fe413d2d

valeur_cst : entier | real ;

dec_cst : mc_cst idf aff valeur_cst pntvg ;

code : instruction code
     | ;

<<<<<<< HEAD
instruction : affectation | boucle | if_cond | readln | writeln ;

boucle : while_boucle | for_boucle ;

affectation : idf aff expression_arthmtq pntvg ;

expression_arthmtq : operande operat_arthmq operande
                  | parto operande partf operat_arthmq operande ;

operande : valeur_cst | idf ;

operat_arthmq : som | soustr | mc_div | mult ;
=======
affectation :
    idf aff expression_arthmtq pntvg  { if(doubledeclaration($1)==0)
                                            {insererType($1,sauvtype); printf("idf: %s\n", $1); }
                                        else if (doubledeclaration($1)!=0)
		                                   printf("Erreur semantique: %s non declarer a la ligne %d et colonne %d\n", $1,yylineno,colonne);
								        else {
                                         const char* var_type= getSymbolType($1);
                                          const char* value_type= getSymbolType($3);
                                          if (check_type_compatibility(var_type,value_type)==0){
                                           printf("erreur semantique:incompatibilité de type dans la ligne %s et la colonne %s",yylineno,colonne)
                                          }

    }
    }
    |idf aff valeur_cst pntvg {if (ConstanteValeur($1)==0)
						printf(" Erreur Semantique: On ne peut pas affecter a une constante '%s' a la ligne %d\n",$1, nb_ligne);
					else { 
							if(ConstanteValeur($1)==1){
								sprintf(val,"%d",$3);
								insererType($1,sauvtype);
							}
						}
					if (doubledeclaration($1) == 1)
						printf(" Erreur Semantique: variable pas declaree %s, a la ligne %d \n", $1, nb_ligne);
			        else {
                          const char* var_type= getSymbolType($1);
                           const char* value_type= getSymbolType($3);
                            if (check_type_compatibility(var_type,value_type)==0){
                             printf("erreur semantique:incompatibilité de type dans la ligne %s et la colonne %s",yylineno,colonne)
         }
            }
    }
;
expression_arthmtq: 
    operande operat_arthmq operande { if ($2 == mc_div && $3 == 0) 
                                        printf("Erreur semantique: division par zéro à la ligne %d et colonne %d\n", yylineno, colonne); 

                                    }
    
    | parto operande partf operat_arthmq operande {if($4== mc_div && $5== 0) 
                                                        printf("Erreur semantique: division par zéro à la ligne %d et colonne %d\n", yylineno, colonne); 
                                                  }
; 

operande:
    valeur_cst { printf("operande: %d \n", $1); }
    | idf { printf("operande: %s \n", $1); }
;

operat_arthmq :
    som { $$ = som; }
    | soustr { $$ = soustr; }
    | mc_div { $$ = mc_div; }
    | mult { $$ = mult; } 
;
condition :
    conditionlogcomp condition { printf("Condition logique composée\n"); }
    | conditionlogcomp { printf("Condition logique simple\n"); }
;
;

conditionlogcomp :
    conditionlog { printf("Condition logique\n"); }
    | conditionsimpl { printf("Condition simple\n"); }
    | negt expression_arthmtq { printf("Négation de condition\n"); }
;

conditionsimpl :
    expression_arthmtq operateurcomp conditionsimpl {if($1 == idf  && doubledeclaration($1)==0) 
                                                       { insererType($1,sauvtype); printf("IDF: %s\n", $1); }
                                                       else
			                                            printf("\nErreur semantique: %s variable non declaree a la ligne %d\n",$1,yylineno);
		                                            }

    | expression_arthmtq operateurcomp expression_arthmtq { if($1 == idf && doubledeclaration($1)==0){
                                                               { insererType($1,sauvtype); printf("IDF: %s\n", $1); }
                                                               else{
			                                                 printf("Erreur semantique: %s non declarer a la ligne %d et colonne %d\n", $1,yylineno,colonne);
                                                               }
                                                                else{
                                                                    if($3 == idf && doubledeclaration($3)==0)
                                                                    { insererType($3,sauvtype); printf("IDF: %s\n", $3); }
                                                                    else {
			                                                        printf("Erreur semantique: %s non declarer a la ligne %d et colonne %d\n", $3,yylineno,colonne);
                                                                   }
                                                                }
                                                            } 
                                                          }
;
>>>>>>> ccd4abd324532fe2541d6ea44f65f7b1fe413d2d

condition : conditionlogcomp condition
          | conditionlogcomp ;

conditionlogcomp : conditionlog | conditionsimpl | negt expression_arthmtq ;

<<<<<<< HEAD
conditionsimpl : expression_arthmtq operateurcomp conditionsimpl
              | expression_arthmtq operateurcomp expression_arthmtq ;

operateurcomp : sup | supegl | inf | infegl | egal | diff ;

operateurlog : etlog | oulog ;

conditionlog : expression_arthmtq operateurlog conditionlog
             | expression_arthmtq operateurlog expression_arthmtq ;

if_cond : mc_if parto condition partf acco code accf if_else ;
=======
conditionlog :
    expression_arthmtq operateurlog conditionlog {if($1==idf && doubledeclaration($1)==0) 
                                                     { insererType($1,sauvtype); printf("Variable: %s\n", $1); }
                                                     else
			                                            printf("\nErreur semantique: %s variable non declaree a la ligne %d\n",$1,yylineno);
		                                            }
    | expression_arthmtq operateurlog expression_arthmtq  { if($1 == idf && doubledeclaration($1)==0){
                                                               { insererType($1,sauvtype); printf("IDF: %s\n", $1); }
                                                               else{
			                                                 printf("Erreur semantique: %s non declarer a la ligne %d et colonne %d\n", $1,yylineno,colonne);
                                                               }
                                                                else{
                                                                    if($3 == idf && doubledeclaration($3)==0)
                                                                    { insererType($3,sauvtype); printf("IDF: %s\n", $3); }
                                                                    else {
			                                                        printf("Erreur semantique: %s non declarer a la ligne %d et colonne %d\n", $3,yylineno,colonne);
                                                                   }
                                                                }
                                                            } 
                                                          }
;

if_cond:  
    mc_if parto condition partf acco code accf if_else { printf("Condition IF\n"); }
    ;

if_else:
    | mc_else acco code accf { printf("Bloc ELSE\n"); }
;

while_boucle :
    mc_while parto condition partf acco code accf { printf("Boucle WHILE\n"); }
;

for_boucle:
    mc_for parto idf dpt expression_arthmtq dpt expression_arthmtq partf acco code accf {if(doubledeclaration($3)==0) 
                                                                                            { insererType($3,sauvtype); printf("IDF: %s\n", $3); }
                                                                                            else
			                                                                                 printf("Erreur semantique: %s non declarer a la ligne %d et colonne %d\n", $3,yylineno,colonne);
		                                            }
       
;
>>>>>>> ccd4abd324532fe2541d6ea44f65f7b1fe413d2d

if_else : | mc_else acco code accf ;

<<<<<<< HEAD
while_boucle : mc_while parto condition partf acco code accf ;

for_boucle : mc_for parto idf dpt expression_arthmtq dpt expression_arthmtq partf acco code accf ;

readln : mc_readln parto idf partf pntvg ;

writeln : mc_writeln parto string vrg idf partf pntvg
        | mc_writeln parto string partf pntvg ;
=======
writeln :
    mc_writeln parto  string vrg idf  partf pntvg { printf("Constante: %s \n", $4);}
    |mc_writeln parto  string   partf pntvg 
;
>>>>>>> ccd4abd324532fe2541d6ea44f65f7b1fe413d2d

%%

int main(int argc, char** argv) {
    if (argc > 1) {
        file_name = argv[1];
        FILE* file = fopen(argv[1], "r");
        if (!file) {
            perror("Cannot open input file");
            return EXIT_FAILURE;
        }
        yyin = file;
    }

    yyparse();
<<<<<<< HEAD

=======
    initialisation();
    afficher();
    afficher2();
    //afficherQuad();
    yywrap();
    
>>>>>>> ccd4abd324532fe2541d6ea44f65f7b1fe413d2d
    if (yyin != stdin) {
        fclose(yyin);
    }
    return 0;
}

void yyerror(const char *s) {
    fprintf(stderr, "\n Erreur syntaxique: %s a la ligne %d et la colonne %d\n", s, yylineno, colonne);
}

int yywrap() {
    return 1;
}