#ifndef GLOBALS_H
#define GLOBALS_H

extern int colonne;
extern int yylineno;
extern int numQuad;
extern char* sauvtype;

void initialisation();
void *rechercher(char* entite);
void inserer(char* entite, char* code, char* type, float val, char* charVal);
void afficher() ;
void libererListe();
char* getSymbolType(char* entite);
int doubledeclaration(char* entite);
void insererType(char* entite, char* type);
char *strdup(const char* str);

void initialisation2();
void *rechercher2(char* entite);
void inserer2(char* entite, char* code);
void afficher2();

void ajouterQuad(int num_quad , int colon_quad , char val[]);
void insererQuadComplet(char operation[], char operande1[] , char operande2[] , char res[]);
void afficherQuad();


#endif
