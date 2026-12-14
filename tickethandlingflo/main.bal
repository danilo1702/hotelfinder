import ballerina/http;

listener http:Listener httpDefaultListener = http:getDefaultListener();

listener http:Listener httpDefaultListener1 = http:getDefaultListener();

service /service\-requests on httpDefaultListener1 {
    resource function post ticket(@http:Payload TicketRequest ticketPayload) returns json|error {
        do {
            AIClassification aiClassification = check classifyTicket(ticketPayload.description);

            BackendRequest backendPayload = transform(ticketPayload, aiClassification);

            BackendResponse serviceResponse = {ticketId: "", status: "", assignedGroup: ""};

            match aiClassification.routingGroup {
                "IAM-Support" => {
                    BackendResponse backendResponse = check httpClient->/request.post(backendPayload);
                    serviceResponse = backendResponse;
                }
                "IT-Infrastructure" => {
                    BackendResponse backendResponse = check httpClient->/request.post(backendPayload);
                    serviceResponse = backendResponse;
                }
                "Service-Desk" => {
                    BackendResponse backendResponse = check httpClient->/request.post(backendPayload);
                    serviceResponse = backendResponse;
                }
                _ => {
                    fail error("Unrecognized routing group: " + aiClassification.routingGroup);
                }
            }

            json acknowledgement = {
                ticketId: serviceResponse.ticketId,
                status: "created",
                message: "Service request submitted successfully",
                assignedGroup: serviceResponse.assignedGroup
            };

            return acknowledgement;
        } on fail error err {
            // handle error
            return error("unhandled error", err);
        }
    }

}
