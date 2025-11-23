/****************CREATION DE LA TABLE DES SYMBOLES des MC et SEP ******************/
#include <stdio.h>
#include <stdlib.h>
#include <string.h>  // Pour strcpy, strcmp


/*** Step 1: Définition des structures de données ***/
#define HASH_SIZE 1000  // Taille de la table de hachage

typedef struct elt elt;
typedef struct elt
{
    int state;           // 0: libre, 1: occupée
    char name[20];       // Nom de l'entité
    char code[20];       // Code de l'entité
    struct elt *svt;
} elt;

elt *hash_table2[HASH_SIZE]; // Une seule table de hachage globale

void initialisation2(){
for (int i = 0; i < HASH_SIZE; i++) {
    hash_table2[i] = NULL; // Initialisation
}
}


/***Step 2: définir une foction d'hachage linéaire simple*/

int hash_function2(char* name) {
    int hash = 0;
    for (int i = 0; name[i] != '\0'; i++) {
        hash = (hash * 31 + name[i]) % HASH_SIZE; // Combinaison des caractères
    }
    return hash;
}



/***Step 4: La fonction Rechercher permet de verifier  si l'entité existe dèja dans la table des symboles */

void *rechercher2(char* entite) {
    // Si trouvé, retourner un pointeur vers l'élément
    int index = hash_function2(entite);
    elt *current = hash_table2[index]; // Pour éviter une boucle infinie

    // Rechercher dans la table
    while (current != NULL) {
        if (strcmp(current->name, entite) == 0) {
            printf("Entité existe déjà dans la catégorie %s\n", current->code);
            return current;
        }
        current = current->svt;    
    }
   
    // Si non trouvée, insérer
    //inserer(entite, code, type, val, category);
    return NULL;
}


/***Step 5: insertion des entititées lexicales dans les tables des symboles ***/

void inserer2(char* entite, char* code) {
    if (!rechercher2(entite)) {  
        elt *newElt = (elt *)malloc(sizeof(elt));
        strcpy(newElt->name, entite);
        strcpy(newElt->code, code);
        newElt->state = 1;  
        newElt->svt = NULL;

        int index = hash_function2(entite);  
        newElt->svt = hash_table2[index];    
        hash_table2[index] = newElt;
    }
    
}


/***Step 6: L'affichage du contenue de la table des symboles ***/

void afficher2() {
    printf("\n ********Table des mots cles et des separateurs********\n");
    printf("___________________________\n");
    printf("| NomEntite |  CodeEntite | \n");
    printf("___________________________\n");
    
    for (int i = 0; i < HASH_SIZE; i++) {
        elt *current = hash_table2[i];
        while (current != NULL) {
            printf("|%10s |%12s | \n", current->name, current->code);
            current = current->svt;
        }
    }
} 
void libererListe2() {
    for (int i = 0; i < HASH_SIZE; i++) {
        elt *current = hash_table2[i];
        while (current != NULL) {
            elt *next = current->svt;
            free(current);
            current = next;
        }
        hash_table2[i] = NULL; // Réinitialiser le pointeur
    }
}
/*
void mise_a_jour2(char* entite,char* code) {
    elt *pointer = rechercher(entite);
    if (pointer) {
        strcpy(pointer->code, code);
        
    }
}
*/

