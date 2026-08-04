function collatz_steps(n)
    if n <= 0
        throw(DomainError(n, "Input must be a positive integer"));
    end
    
    count = 0;
    number = n;
    while number != 1
        if number % 2 == 0
            number = div(number, 2);
        else
            number = 3*number + 1;
        end
        count += 1;
    end
    return count;
end
