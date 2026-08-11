function today(birds_per_day)
    return birds_per_day[end]
end

function increment_todays_count(birds_per_day)
    birds_per_day[end] += 1
    return birds_per_day
end

function has_day_without_birds(birds_per_day)
    if 0 in birds_per_day || return false
        return true
    end
end

function count_for_first_days(birds_per_day, num_days)
    return sum(birds_per_day[1:num_days])
end

function busy_days(birds_per_day) 
    counter = 0
    for day in birds_per_day
        if day >= 5
            counter += 1
        end
    end
    return counter
end

function average_per_day(week1, week2)
    return (week1 + week2) ./ 2
end
