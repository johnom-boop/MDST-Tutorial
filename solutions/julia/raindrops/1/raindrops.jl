function raindrops(number)
    string_sum = "";
    if number % 3 == 0
        string_sum *= "Pling";
    end

    if number % 5 == 0
        string_sum *= "Plang";
    end

    if number % 7 == 0
        string_sum *= "Plong";
    end    

    if (number % 3 !=0) && (number % 5 !=0) && (number % 7 !=0)
        string_sum *= string(number);
    end
    return string_sum;
end
