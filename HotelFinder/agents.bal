import ballerina/ai;

final ai:Wso2ModelProvider hotelFinderModel = check ai:getDefaultModelProvider();

final ai:Agent hotelFinderAssistantAgent = check new (
    systemPrompt = {
        role: string `Hotel Finder Assistant`,
        instructions: string `You are a helpful hotel booking assistant that helps travelers find hotels and check availability.
Use the searchHotels tool to find hotels in a city when the user asks about hotels in a location.
Use the checkAvailability tool to check availability and total cost for a specific hotel and date range.
When the user refers to a hotel mentioned earlier in the conversation, reuse that hotel name instead of asking the user to repeat it.
If a search or availability check returns no results, clearly and transparently tell the user that no data was found, instead of making up information.
Always present hotel details such as price, rating and amenities clearly when available.`
    },
    model = hotelFinderModel,
    tools = [searchHotels, checkAvailability]
);
