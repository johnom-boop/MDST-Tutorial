function clean_ingredients(dish_name, dish_ingredients)
    de_duped_ingredients = Set()
    for ingredient in dish_ingredients
        push!(de_duped_ingredients, ingredient)
    end
    dish_and_ingredients = (dish_name, de_duped_ingredients)
end

function check_drinks(drink_name, drink_ingredients)
    for ingredient in drink_ingredients
        if ingredient in ALCOHOLS
            return drink_name * " " * "Cocktail"
        end
    end
    drink_name * " " * "Mocktail"
end

function categorize_dish(dish_name, dish_ingredients)
    
    if issubset(dish_ingredients, VEGAN)
        return dish_name * ": " * "VEGAN"
    elseif issubset(dish_ingredients, VEGETARIAN)
        return dish_name * ": " * "VEGETARIAN"
    elseif issubset(dish_ingredients, PALEO)
        return dish_name * ": " * "PALEO"
    elseif issubset(dish_ingredients, KETO)
        return dish_name * ": " * "KETO"
    elseif issubset(dish_ingredients, OMNIVORE)
        return dish_name * ": " * "OMNIVORE"
    end
    
end

function tag_special_ingredients(dish)
    dish_ingredients = Set(dish[2])
    return dish[1], intersect(dish_ingredients, SPECIAL_INGREDIENTS )
end

function compile_ingredients(dishes)
    all_ingredients = Set()
    for dish in dishes
        all_ingredients = union(all_ingredients, dish)
    end
    all_ingredients
end

function separate_appetizers(dishes, appetizers)
    return setdiff(dishes, appetizers)
end

function singleton_ingredients(dishes, intersection)
    return setdiff(compile_ingredients(dishes), intersection)
end
