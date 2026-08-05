function bob(stimulus)
    if endswith(strip(stimulus), "?") && stimulus == uppercase(stimulus) && any(isletter, stimulus)
        return "Calm down, I know what I'm doing!";
    elseif endswith(strip(stimulus), "?")
        return "Sure.";
    elseif all(isspace, stimulus)
        return "Fine. Be that way!";
    elseif stimulus == uppercase(stimulus) && any(isletter, stimulus)
        return "Whoa, chill out!";
    else
        return "Whatever.";
    end
end
