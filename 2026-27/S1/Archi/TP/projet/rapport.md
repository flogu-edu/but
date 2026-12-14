## Instructions 
opcode (6bits), mode (2bits), champ1 (8bits), champ2 (8bits), champ3 (8bits)

## Modes 
00 : Registre, permet de faire des opérations entre registres suivant l'opcode
01 : Immediate, permet de stocker une valeur de l'instructiond dans un registre
10 : Jump, permet de sauter à une autre instruction suivant l'opcode choisi

## Opcode

00 00 00 : Addition
00 00 01 : Soustraction
00 00 10 : Multiplication par 2
00 00 11 : Division par 2
00 01 00 : OR bit à bit
00 01 01 : AND bit à bit
00 01 10 : condition égal
00 01 11 : condition non égal
00 10 00 : condition supérieur ou égal
00 10 01 : condition inférieur
00 10 10 : condition inférieur ou égal
00 10 11 : condition supérieur
00 11 00 : toujours 0xff
00 11 01 : value0
00 11 10 : value0
00 11 11 : toujours 0x00

## Registres
in : registre en lecture seule, permet de récupérer une valeur entrée par un utilisateur
out : registre en écriture seule, permet d'afficher une valeur

r0 -> r5 : registres classiques

## Assembleur
