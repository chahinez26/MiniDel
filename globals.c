#include "globals.h"
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include "miniDELtabS.h"
#include "miniDELtabS2.h"
#include "quadruples.h"

int colonne = 1;      // Définition de Col et initialisation
// on a remplacer nb_ligne par yylineno qui une variable globale qui suit le numéro de ligne actuel dans l'entrée.
int numQuad = 0;
char* sauvtype;