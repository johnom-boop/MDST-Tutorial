function create_inventory(items)
    items_copy = copy(items)
    inventory = Dict()
    for item in items_copy
        if !(item in keys(inventory))
            inventory[item] = 1
        else
            inventory[item] = inventory[item] + 1
        end
    end
    return inventory
    
end

function add_items(inventory, items)
    for item in items
        if !(item in keys(inventory))
            inventory[item] = 1
        else
            inventory[item] = inventory[item] + 1
        end
    end
    return inventory
end

function decrement_items(inventory, items)
    for item in items
        if !(item in keys(inventory))
            continue
        elseif (inventory[item] == 0)
            inventory[item] = 0
        else
            inventory[item] = inventory[item] - 1
        end
    end
    return inventory
end

function remove_item(inventory, item)
    delete!(inventory, item)
    inventory
end

function list_inventory(inventory)
    vector_of_pairs = []
    for item in inventory
        if inventory[item.first] > 0
            push!(vector_of_pairs, item)
        else
            continue
        end
    end
    return sort(vector_of_pairs)
end
