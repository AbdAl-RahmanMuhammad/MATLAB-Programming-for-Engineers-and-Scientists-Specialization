function sumintup( )
total = 0 ; 
    for n = randi([0 10],1,10) % "=" HERE like "in" IN python
        total = total + n;
    end
    fprintf('total equals %d\n',total);

    for n = 1: 10 % you can use n as iterator also like in c\c++
        fprintf("n = %d\n",n)
    end
end