

include('SET001-0.ax').

fof(dirimg, axiom, 
       ![A,Y]:(?[X]:( member(X,A) & role(X,Y)) <=>  member(Y, dirimg(A)))          
    ).

fof(valres, axiom, 
    ![B,X]:( ![Y]:((role(X,Y) => member(Y,B))) <=> member(X, valres(B))  )
    ).

fof(conjecture, conjecture, 
    ![A,B]:( (equal_sets(dirimg(A),B) | subset(dirimg(A),B) ) 
    <=>
     ( equal_sets(A,valres(B)) | subset(A,valres(B))))).
