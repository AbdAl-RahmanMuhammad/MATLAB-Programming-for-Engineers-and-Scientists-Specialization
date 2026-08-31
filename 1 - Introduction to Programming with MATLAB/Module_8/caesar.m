function  code = caesar(txt,shift)
shift = mod(shift,(126-32+1)); %  *Very important line*

for ii = 1 : length(txt)
    if ((txt(ii) + shift)  > 126)

        newShift = shift - (126 - txt(ii)) - 1;
       txt(ii) =  char( 32  + newShift);

    elseif ( (txt(ii) + shift)  < 32)

        newShift = shift + (txt(ii) - 32 + 1);
        txt(ii) =  char(126 + newShift);

    else

        txt(ii) =  char(txt(ii) + shift);
        
    end
end
code = txt;
end