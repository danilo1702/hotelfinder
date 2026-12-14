// Allowed priority levels for a support ticket.

// Incoming payload for creating a support ticket.
// Open record since this binds an external client payload whose exact shape is not fully controlled.

// Validated, normalized ticket data ready for downstream processing.

// Structured validation error detail describing what failed.

// Response body returned when request validation fails.

public type TicketRequest record {|
    string requesterName;
    string requesterEmail;
    string customerId;
    string category;
    string subject;
    string description;
    string priority;
|};

// Structured result produced by the AI ticket classification natural function.
public type AIClassification record {|
    string category;
    string urgency;
    string summary;
    string routingGroup;
|};

// Requester details embedded in the backend request payload.
public type BackendRequester record {|
    string name;
    string email;
|};

// AI analysis details embedded in the backend request payload.
public type BackendAiAnalysis record {|
    string category;
    string urgency;
    string summary;
    string routingGroup;
|};

// Outgoing payload sent to the external backend support ticket API.
public type BackendRequest record {|
    string ticketSource;
    string customerId;
    BackendRequester requester;
    string ticketType;
    string subject;
    string details;
    string priority;
    BackendAiAnalysis aiAnalysis;
|};

// Response payload returned by the external backend support ticket API.
public type BackendResponse record {|
    string ticketId;
    string status;
    string assignedGroup;
|};

