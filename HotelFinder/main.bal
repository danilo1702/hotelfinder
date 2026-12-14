import ballerina/ai;
import ballerina/http;

listener ai:Listener hotelFinderAssistantListener = new (listenOn = check http:getDefaultListener());

service /hotel\-finder\-assistant on hotelFinderAssistantListener {
    resource function post chat(@http:Payload ai:ChatReqMessage request) returns ai:ChatRespMessage|error {
        string stringResult = check hotelFinderAssistantAgent.run(request.message, request.sessionId);
        return {message: stringResult};
    }
}
