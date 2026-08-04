function score(x, y)
    distance_from_center = sqrt(x ^ 2 + y ^ 2);
    outer_circle_edge_from_center = 10;
    middle_circle_edge_from_center = 5;
    inner_circle_edge_from_center = 1;
    if distance_from_center > outer_circle_edge_from_center
        return 0;
    elseif distance_from_center > middle_circle_edge_from_center
        return 1;
    elseif distance_from_center > inner_circle_edge_from_center 
        return 5;
    elseif distance_from_center <= inner_circle_edge_from_center
        return 10;
    end
end
