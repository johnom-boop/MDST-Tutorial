function message(msg)
    vector_of_words = split(msg);
    return strip(join(vector_of_words[2:end], " "));
end

function log_level(msg)
    vector_of_words = split(msg);
    return lowercase((strip(vector_of_words[1]))[2:end-2]);
end

function reformat(msg)
    return message(msg) * " (" * log_level(msg) * ")";
end
