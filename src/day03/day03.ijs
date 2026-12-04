NB. On veut faire des sous-carrés d'une matrice.
NB. On regarde la doc de Subarray
NB. https://code.jsoftware.com/wiki/Vocabulary/semidot3#dyadic
]a =. a. {~ (a. i. 'a') + i. 4 4   NB. A 4x4 array

MovementVector =: 1 1
TileSize=: 2 2

(MovementVector ,: ) <;._3 a

] x=: MovementVector ,: TileSize

x <;._3 a NB. Sort tous les sous-carrés de 2x2

NB. On cherche les tailles des carrés donc on prend le plus grand dans n x m.
NB. On fait de 0 à n puis on retire 0 et 1 (les carrés font 2 minimum).
u =: }.@}.@i.@>:@>./@$
u a

xs =: u a
tiling =: < ;._3
tiling&a x

NB. ],] est une fork que n -> n n
tiling&a (MovementVector&,:)@(],])/. > </. u a
NB. On obtient presque ce qu'on veut (des carrés de 2, des carrés de 3 et 1 carré de 4)
NB. Mais tout est "boxé"

NB. On cherche les coins de la matrice et on les somme.
NB. Si on stocke des 0 et des 1, ceux qui valent 4 sont des carrés.
fl =: {. , {:
ff =: {. , {.
ll =: {: , {:
s =: +/@(fl@ff , fl@ll)
s i.4 4

NB. On obtient presque ce qu'on veut.
NB. On a tous les sous-carrés, mais ils sont rangés dans des matrices...
NB. On voudrait "aplatir" pour appliquer "s" sur chaque carré.
a =: i.4 4

NB. On met un "filter 10" pour l'expérience, mais on a globalement le bon algo.
+/ 10&= > s each , tiling&a (MovementVector&,:)@(],])/. > </. u a

NB. L'objectif, maintenant, c'est de n'avoir qu'un "a" dans l'expression.
NB. La stratégie semble être un fork (v tiling ]).
NB. Il faut définir un verbe v.
v =: (MovementVector&,:)@(],])/.@>@</.@u
NB. L'abus de @ m'agace, mais au moins ça fonctionne.
v a
+/ 10&= > s each , (v tiling ]) a

NB. Parsing
example_1 =: '#'&= '#..#' , '.##.' , '.##.' ,: '#..#'
example_2 =: '#'&= '#####' , '#####' , '#####' , '#####' ,: '#####'

+/ 4&= > s each , (v tiling ]) example_1
+/ 4&= > s each , (v tiling ]) example_2

NB. Code repris des années précédentes
readfile =: 1!:1
split_lines =: ;. _2

input =: '#'&=  split_lines readfile < '../day03/input'

+/ 4&= > s each , (v tiling ]) input
NB. 279
