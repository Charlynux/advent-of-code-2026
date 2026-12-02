NB. Count the numbers of different items, using  #/.
a =: 57 57 55 57 76 78 57 45 43 78 43 76 43 78 57 45 57 76 43 43 76
NB. ~. = Nub = Remove duplicates items
NB. x u /. y = Key = group by Avec u = # = count
NB. Avec ça, on produit deux listes :
NB. - le compte de chaque nombre (dans l'ordre initial)
NB. - les nombres uniques (dans l'ordre initial)

NB. L'exemple de la doc officielle construit une matrice 2 x n.
NB. ,: = Laminate Ca ressemble à un "zip"
(~.a) ,: (a #/. a)

NB. En utilisant \: = Sort down, on trie les nombres par leur fréquence.
(~.a) \: (a #/. a)

NB. Ensuite, on applique un "take 3" et une multiplication et FINI.
*/ 3 {. (~.a) \: (a #/. a)

NB. Comment on convertit ça en fonction avec un seul argument ? (monadic verb)
NB. a #/. a peut s'écrire #/.~a (~ convertit le verbe #/ en verbe monadique)
NB. Le fork (u w v) applique u et v à l'argument puis combine leurs résultat avec w.
NB. (~. \: #/.~) = Verbe qui retourne les nombres triés par fréquence
*/ 3 {. (~. \: #/.~) a

NB. Pour en faire un verb v, on joue des parenthèses et de la composition (@).
NB. Cela reste le point le plus compliqué en J pour moi.
part_1 =: (*/)@(3 {. (~. \: #/.~))
part_1 a

NB. Code repris des années précédentes
readfile =: 1!:1
split_lines =: ;. _2
parse_numbers =: ".

input =: parse_numbers split_lines readfile < '/Users/charles/day2026-01.input'

part_1 input
NB. 239018234

NB. Comme la partie 1, mais \: (Sort down) devient /: (Sort up)
part_2 =: (*/)@(3 {. (~. /: #/.~))
part_2 input
NB. 136246968
