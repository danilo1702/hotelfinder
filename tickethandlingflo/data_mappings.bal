// Maps the incoming ticket request and the AI classification result into the
// outgoing backend request payload.
function transform(TicketRequest ticketPayload, AIClassification aiClassification) returns BackendRequest => {
    ticketSource: "service-portal",
    customerId: ticketPayload.customerId,
    requester: {
        name: ticketPayload.requesterName,
        email: ticketPayload.requesterEmail
    },
    ticketType: ticketPayload.category,
    subject: ticketPayload.subject,
    details: ticketPayload.description,
    priority: ticketPayload.priority,
    aiAnalysis: {
        category: aiClassification.category,
        urgency: aiClassification.urgency,
        summary: aiClassification.summary,
        routingGroup: aiClassification.routingGroup
    }
};
