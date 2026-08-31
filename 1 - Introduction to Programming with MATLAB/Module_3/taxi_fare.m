function fare = taxi_fare(d,t)
Time_Cost = 0.25*ceil(t);
distance_Cost = 5 + ceil(d-1)*2;
fare = Time_Cost + distance_Cost;



end