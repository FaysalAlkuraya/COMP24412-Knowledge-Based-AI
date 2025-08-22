

% run_vampire pets.p -ep off -sa fmb --bad_option off



%definition of rooms
fof(1, axiom, $distinct(r1,r2,r3,r4,r5,r6)).


%location
fof(rooms, axiom, ~next(r1,r1)
         & next(r1,r2)
         & ~next(r1,r3)
         & ~next(r1,r4)
         & ~next(r1,r5)
         & ~next(r1,r6)
         & ~next(r2,r1)
         & ~next(r2,r2)
         & next(r2,r3)
         & ~next(r2,r4)
         & ~next(r2,r5)
         & ~next(r2,r6)
         & ~next(r3,r1)
         & ~next(r3,r2)
         & ~next(r3,r3)
         & next(r3,r4)
         & ~next(r3,r5)
         & ~next(r3,r6)
         & ~next(r4,r1)
         & ~next(r4,r2)
         & ~next(r4,r3)
         & ~next(r4,r4)
         & next(r4,r5)
         & ~next(r4,r6)
         & ~next(r5,r1)
         & ~next(r5,r2)
         & ~next(r5,r3)
         & ~next(r5,r4)
         & ~next(r5,r5)
         & next(r5,r6)
         & ~next(r6,r1)
         & ~next(r6,r2)
         & ~next(r6,r3)
         & ~next(r6,r4)
         & ~next(r6,r5)
         & ~next(r6,r6)
).

%6  rooms
fof(rooms, axiom, ![X]:(X=r1|X=r2|X=r3|X=r4|X=r5|X=r6) 
).

%The hamster is in room 6 and it is not lit 
fof(ham_in_6, axiom, ![X]:( (X=r6) => (hamster(X)) &
                            (X=r6) => (~lit(X)))
    ).

%dogs and cats should be use rooms 1-5
fof(no_empty,axiom,
       ![X]:( (dog(X)|cat(X)) =>( (X=r1) | (X=r2)  | (X=r3) | (X=r4) | (X=r5))
       &
       (( (X=r1) | (X=r2)  | (X=r3) | (X=r4) | (X=r5))=>(dog(X)|cat(X)) ))).


%No multiple animals in one room
fof(animals,axiom,
    ![Y]:( dog(Y) => ~cat(Y) & ~hamster(Y)  )
    ).
fof(animals,axiom,
    ![Y]:( cat(Y) => ~dog(Y) & ~hamster(Y)  )
    ).

fof(animals,axiom,
    ![Y]:( hamster(Y) => ~dog(Y) & ~cat(Y))
    ).


%Cat is nervouse if there exist an adjacent cat
fof(cat_is_nervous, axiom, ![X,Y]:(((next(X,Y)|next(Y,X)) & cat(X) & cat(Y) & (X!=Y))  
                               => lit(X))       
).
fof(cat_is_not_nervous, axiom, ![X,Y]:(cat(X) & ~((next(X,Y)|next(Y,X)) & cat(Y) & (X!=Y))  
                                => ~lit(X))       
    ).


%Dog is nervouse if there both adjacent rooms have dogs
fof(dog_nervous, axiom, ![X,Y,Z]:( ( next(X,Y) & next(Y,Z) & dog(X) & dog(Y) & dog(Z) & (X!=Y)  & (Z!=Y)  & (X!=Z)) 
                               => lit(Y))           
   ).
fof(dog_not_nervous, axiom, ![X]:( (dog(X) & ~(?[Z]:(next(Z,X) & dog(Z) ) & ?[Y]:(next(X,Y) & dog(Y))  )  ) 
                        => ~lit(X))  
).

% One room is lit other format
fof(check_if_lit, axiom, ?[X]:lit(X) ).
fof(check_if_lit, axiom,  ![X,Y]:( lit(X) & lit(Y) => X=Y )
  ).
fof(if_lit_need_to_be_possible,axiom,
    ![X]:( ~lit(X) | ((X=r1) | (X=r2)  | (X=r3) | (X=r4) | (X=r5)) & (dog(X)|cat(X)) )
    ).
%---------------------------------------------------

