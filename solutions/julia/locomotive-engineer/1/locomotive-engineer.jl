function get_vector_of_wagons(args...)
    collect(args)
end

function fix_vector_of_wagons(each_wagons_id, missing_wagons)
    fixed_vector = []
    push!(fixed_vector, 1)
    append!(fixed_vector, missing_wagons)
    append!(fixed_vector, each_wagons_id[4:end])
    append!(fixed_vector, each_wagons_id[begin:2])
end

function add_missing_stops(route, stops...)
    new_route = Dict{String, Any}(route)
    new_route["stops"] = [s.second for s in stops]
    return new_route
end

function extend_route_information(route; more_route_information...)
    new_route = merge(route, more_route_information)
    return new_route
end
