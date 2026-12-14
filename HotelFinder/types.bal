// Represents a hotel returned by a city search, including pricing, rating and amenities.
public type Hotel record {|
    string name;
    string city;
    decimal pricePerNight;
    decimal rating;
    string[] amenities;
|};

// Represents the availability and total cost for a specific hotel and date range.
public type Availability record {|
    string hotelName;
    boolean available;
    string checkInDate;
    string checkOutDate;
    decimal totalCost;
|};
