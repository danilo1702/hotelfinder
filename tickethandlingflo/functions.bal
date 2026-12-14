import ballerina/ai;

final string:RegExp & readonly whitespaceOnlyPattern = re `^\s*$`;
final string[] & readonly allowedCategories = ["BILLING", "TECHNICAL", "GENERAL", "ACCOUNT"];

// Validates a ticket creation request, returning the normalized ticket on success
// or a list of validation error details on failure.

// Creates a ticket from the validated data. Downstream processing (e.g. persistence,
// notifications) is to be implemented here.

function classifyTicket(string description) returns AIClassification|error {
    ai:Prompt prompt = `You are an IT service desk assistant. Analyze the following customer request
    and return only a valid JSON object with the following fields:
    - "category": The type of issue. Must be one of: ["Access", "Hardware", "Network",
    "Software", "General"]
    - "urgency": Must be one of: ["Low", "Medium", "High", "Critical"]
    - "summary": A concise 1-sentence summary of the issue.
    - "routingGroup": The team responsible. Must match the category:
    - If category is "Access", routingGroup must be "IAM Support"
    - If category is "Hardware" or "Network", routingGroup must be "ITInfrastructure"
    - If category is "Software" or "General", routingGroup must be "Service-Desk"
    If a field value cannot be determined, return "Unknown".
    Request: ${description}`;

    AIClassification classification = check aiModelProvider->generate(prompt);

    return classification;
}
