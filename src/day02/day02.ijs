NB. Ordre du pattern : r o y g b v
NB. Si on traduit chaque instruction par son indice dans le pattern,
NB. on trouve que la distance correspond à une somme (b - a) au modulo 6
NB. avec une subtilité qui dit que 0 = 6.

NB. On veut donc d'abord convertir un "programme" en positions.
NB. i. = Index Of, ça ressemble à la bonne solution.
1 2 3 i. 2 1 3 2 1 1
NB. Donne : 1 0 2 1 0 0
NB. Marche sans modification avec des "strings"
'roygbv' i. 'obbvb'

pattern =: 'roygbv'

NB. Pour soustraire 2 à 2, on utilise 2 -~/\ (Infix dans le glossaire J)
NB. -~/ correspond à un verbe qui transforme a b en b - a (~ = Swap)
2 -~/\ pattern i. 'r', 'obbvb'

NB. Si on ramène tout au modulo 6, on est bon hormis les 0 qui devraient être des 6.
6| 2 -~/\ pattern i. 'r', 'obbvb'
NB. On tente un 1 + (mod n-1 6)
mod =: >:@(6 | <:)
mod 6 NB. Vaut bien 6
mod i:5

NB. On peut déplacer "mod" avec la soustraction.
d =: mod@-~/

NB. On a plus qu'à faire la somme.
+/ 2 d\ pattern i. 'r', 'obbvb'
+/ 2 d\ pattern i. 'r', 'roygbv'
+/ 2 d\ pattern i. 'r', 'vbgyor'
+/ 2 d\ pattern i. 'r', 'vvvvvv'

readfile =: 1!:1

input =: }: 'r', readfile < './input'

+/ 2 d\ pattern i. input
NB. 3858 "Too high" ==> Caractère de fin de ligne !!! On corrige avec {:
NB. 3856 La solution

NB. Partie 2
NB. On convertit les indices à 0 en 6 avec mod
NB. On trie du plus grand au plus petit (avec \:~)
NB. et on refait notre calcul de distance

+/ 2 d\ \:~ mod pattern i. 'r', 'rybryb'

+/ 2 d\ \:~ mod pattern i. input
NB. 6415
