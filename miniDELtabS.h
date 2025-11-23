/****************CREATION DE LA TABLE DES SYMBOLES idf et cst******************/
#include <stdio.h>
#include <stdlib.h>
#include <string.h>  // Pour strcpy, strcmp



/*** Step 1: Définition des structures de données ***/
#define HASH_SIZE 1000  // Taille de la table de hachage

typedef struct element element;
typedef struct element
{
    int state;           // 0: libre, 1: occupée
    char name[20];       // Nom de l'entité
    char code[20];       // Code de l'entité (MOT CLE , SEPARATEUR , IDF , CST)
    char type[20];       // Type de l'entité (par ex. int, float, char)
    float  val;           // Valeur 
    char charVal[20];
    struct element *svt;
} element;

element *hash_table[HASH_SIZE];

void initialisation(){
for (int i = 0; i < HASH_SIZE; i++) {
    hash_table[i] = NULL; // Initialisation
}
}
/***Step 2: définir une foction d'hachage linéaire simple*/

int hash_function(char* name) {
    int hash = 0;
    for (int i = 0; name[i] != '\0'; i++) {
        hash = (hash * 31 + name[i]) % HASH_SIZE; // Combinaison des caractères
    }
    return hash;
}


/***Step 4: La fonction Rechercher permet de verifier  si l'entité existe dèja dans la table des symboles */

void *rechercher(char* entite) {
    // Si trouvé, retourner un pointeur vers l'élément
    int index = hash_function(entite);
    element *current = hash_table[index]; // Pour éviter une boucle infinie

    // Rechercher dans la table
    while (current != NULL) {
        if (strcmp(current->name, entite) == 0) {
            printf("Entite existe deja dans la catégorie %s: double declaration !!!\n", current->code);
            return current;
        }
        //index = (index + 1) % HASH_SIZE; if (index == start) break;
        current = current->svt;    
    }
   
    free(current);
    return NULL;
}


/***Step 5: insertion des entititées lexicales dans les tables des symboles ***/

void inserer(char* entite, char* code, char* type, float val, char* charVal) {
   
   element *newElement = rechercher(entite);
   if (!newElement) {
        newElement = (element *)malloc(sizeof(element));
        strcpy(newElement->name, entite);
        strcpy(newElement->code, code);
        strcpy(newElement->type, type);
        newElement->state = 1;
        if (strcmp(type, "INTEGER") == 0 || strcmp(type, "REEL") == 0)
            newElement->val = val;
        if (strcmp(type, "CHARACTER") == 0)
            strcpy(newElement->charVal, charVal);

        // insertion avec Gestion des collisions
        newElement->svt = NULL;
        int index = hash_function(entite);
        newElement->svt = hash_table[index];
        hash_table[index] = newElement;

    }
}
/*
void forcerInserer(char* entite, char* code, char* type, float val , char* charVal){
    element *newElement = (element *)malloc(sizeof(element));
    strcpy(newElement->name, entite);
    strcpy(newElement->code, code);
    strcpy(newElement->type, type);
    newElement->state = 1;
    if (strcmp(type, "ENTIER") == 0 || strcmp(type, "REEL") == 0)
        newElement->val = val;
    if (strcmp(type, "CHARACTER") == 0)
        strcpy(newElement->charVal, charVal);
    
    // Gestion des collisions
    int index = hash_function(entite);
    newElement->svt = hash_table[index];
    hash_table[index] = newElement;

    free(newElement);
}
*/



/***Step 6: L'affichage du contenue de la table des symboles ***/

void afficher() {
    printf("*************** Table des symboles IDF *************\n");
    printf("_____________________________________________________________\n");
    printf("\t| Nom_Entite |  Code_Entite | Type_Entite | Val_Entite \n");
    printf("______________________________________________________________\n");

    for (int i = 0; i < HASH_SIZE; i++) {
        element *current = hash_table[i];
        if (current != NULL) {
            if (strcmp(current->code, "IDF") == 0) {
            printf("\t|%10s |%15s | %12s | %12f \n",
                   current->name,
                   current->code,
                   current->type,
                    "\0");
        }
        else if (strcmp(current->type, "CHARACTER") == 0) {
            printf("\t|%10s |%15s | %12s | %12f \n",
                   current->name,
                   current->code,
                   current->type,
                   current->charVal);
        }
        else {
            printf("\t|%10s |%15s | %12s | %12f \n",
                   current->name,
                   current->code,
                   current->type,
                   current->val);
        }
        current = current->svt;
        }
    }
}

void libererListe() {
    for (int i = 0; i < HASH_SIZE; i++) {
        element *current = hash_table[i];
        while (current != NULL) {
            element *next = current->svt;
            free(current);
            current = next;
        }
        hash_table[i] = NULL; // Réinitialiser le pointeur
    }
}
/*
//editer une constante : entier/reel
void mise_a_jour(char* entite,char* code[], char* type[], float val) {
    element *pointer = rechercher(entite);
    if (pointer) {
        strcpy(pointer->code, code);
        strcpy(pointer->type, type);
        pointer->val = val;
        
    }
}
*/

char* getSymbolType(char* entite){
    element *pointer = rechercher(entite);
    if (pointer) {
          return pointer->type;
    }
 return "entite introuvable";
}

// step : fonction pour double declaration
int doubledeclaration(char* entite) {  
    element *elementfound = rechercher(entite);
    if (elementfound){ 
       if (strcmp(elementfound->type, "")==0)
        return 0; 
    }
    else
    return -1; 
}
 
void insererType(char* entite, char* type){
    element *pos=rechercher(entite);
    if (pos) 
    {strcpy(pos->type, type);
    }

}

char *strdup(const char* str) {
    size_t len = strlen(str) + 1;  // +1 pour le caractère de fin de chaîne
    char *copy = (char *)malloc(len);
    if (copy != NULL) {
        memcpy(copy, str, len);
    }
    return copy;
}

// Fonction pour vérifier la compatibilité des types
int check_type_compatibility( char* var_type, char* value_type) {
    if (strcmp(var_type, value_type) != 0) {
        return 0;
    }else{
        return -1;
    }
}


int ConstanteValeur (char* entite){
    element *pointer = rechercher(entite);
    if (pointer) {
          if(entite->code = "CST") return 0;
          else return 1;
    }
 return -1; //existe pas
}