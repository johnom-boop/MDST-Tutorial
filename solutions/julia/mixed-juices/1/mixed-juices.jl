function time_to_mix_juice(juice)
    
    if juice == "Pure Strawberry Joy"
        return 0.5;
    elseif (juice == "Energizer") || (juice == "Green Garden")
        return 1.5;
    elseif juice == "Tropical Island"
        return 3;
    elseif juice == "All or Nothing"
        return 5;
    else
        return 2.5;
    end
end

function wedges_from_lime(size)
    if size == "small"
        return 6;
    elseif size == "medium"
        return 8;
    elseif size == "large"
        return 10;
    end
end

function limes_to_cut(needed, limes)
    total_wedges = 0;
    current_index = 1;
    while (total_wedges < needed) && (current_index <= length(limes))
        total_wedges += wedges_from_lime(limes[current_index]);
        current_index += 1;
    end
    return current_index - 1;
end

function order_times(orders)
    vector_of_times = [];
    for order in orders
        push!(vector_of_times, time_to_mix_juice(order));
    end
    return vector_of_times;
end

function remaining_orders(time_left, orders)
    total_time_left = time_left;
    index = 1;
    times_of_orders = order_times(orders);
    orders_cannot_make = orders;
    while (total_time_left > 0) && (index <= length(orders_cannot_make))
        total_time_left -= times_of_orders[index];
        popfirst!(times_of_orders);
        popfirst!(orders_cannot_make);
    end
    return orders_cannot_make;
end
