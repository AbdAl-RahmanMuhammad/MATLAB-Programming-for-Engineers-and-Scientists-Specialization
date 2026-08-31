function output = echo_gen(input , fs , delay , amp)
echO = input *amp;
Ts = 1/fs ;
n_shift = round(delay / Ts);
echO = [zeros(n_shift  , 1 ) ; echO ];

output = [echO(1:length(input)) + input ;  echO(length(input)+ 1 : end) ];
maX= max(output); miN = min(output);
while (maX > 1 || miN < -1)
    if(maX > 1)
        output = output / maX;
        maX= max(output);
        miN = min(output);
    end
    if (miN < -1)
        output = output / (abs(miN));
        maX= max(output);
        miN = min(output);
    end
end
%maX
%miN