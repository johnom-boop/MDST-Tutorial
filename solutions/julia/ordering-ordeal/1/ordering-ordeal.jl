function sortquantity!(qty)
    descending_indices = sortperm(qty, rev = true);
    sort!(qty, rev = true);
    return descending_indices;
end

function sortcustomer(cust, srtperm)
    return cust[srtperm];
end

function production_schedule!(cust, qty)
    descending_indices = sortquantity!(qty);
    return sortcustomer(cust, descending_indices), invperm(descending_indices);
end
