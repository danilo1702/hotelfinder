import ballerina/ai;

// Simulated hotel directory used by the searchHotels and checkAvailability tools.
final readonly & Hotel[] hotelDirectory = [
    {
        name: "City Center Inn",
        city: "Paris",
        pricePerNight: 120.00,
        rating: 4.2,
        amenities: ["Free WiFi", "Breakfast included", "Air conditioning"]
    },
    {
        name: "Le Grand Palais Hotel",
        city: "Paris",
        pricePerNight: 250.00,
        rating: 4.7,
        amenities: ["Free WiFi", "Pool", "Spa", "Room service"]
    },
    {
        name: "Montmartre Boutique Stay",
        city: "Paris",
        pricePerNight: 95.00,
        rating: 3.9,
        amenities: ["Free WiFi", "Pet friendly"]
    }
];

# Searches the simulated hotel directory for hotels located in the given city.
# + city - the city to search hotels in
# + return - a list of hotels found in the city, or an empty list if none are found
@ai:AgentTool
isolated function searchHotels(string city) returns Hotel[]|error {
    Hotel[] matchingHotels = from Hotel hotel in hotelDirectory
        where hotel.city.equalsIgnoreCaseAscii(city)
        select hotel;
    return matchingHotels;
}

# Checks availability and total cost for a specific hotel across a date range.
# + hotelName - the name of the hotel to check
# + checkInDate - the check-in date, e.g. "March 20"
# + checkOutDate - the check-out date, e.g. "March 23"
# + return - the availability details and total cost for the stay
@ai:AgentTool
isolated function checkAvailability(string hotelName, string checkInDate, string checkOutDate) returns Availability|error {
    Hotel[] matchingHotels = from Hotel hotel in hotelDirectory
        where hotel.name.equalsIgnoreCaseAscii(hotelName)
        select hotel;

    if matchingHotels.length() == 0 {
        return {
            hotelName: hotelName,
            available: false,
            checkInDate: checkInDate,
            checkOutDate: checkOutDate,
            totalCost: 0.00
        };
    }

    Hotel hotel = matchingHotels[0];
    decimal totalCost = hotel.pricePerNight * 3;

    return {
        hotelName: hotel.name,
        available: true,
        checkInDate: checkInDate,
        checkOutDate: checkOutDate,
        totalCost: totalCost
    };
}
