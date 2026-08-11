using Statistics

function rationalize(successes, trials)
    return successes .// trials
end

function probabilities(successes, trials)
    float.(rationalize(successes, trials))
end

function checkmean(successes, trials)
    if !(float(mean(rationalize(successes, trials))) == mean(probabilities(successes, trials))) || return true
        return mean(rationalize(successes, trials))
    end
end

function checkprob(successes, trials)
    if !(float(prod(rationalize(successes, trials))) == prod(probabilities(successes, trials))) || return true
        return prod(rationalize(successes, trials))
    end
end
