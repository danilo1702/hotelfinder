import ballerina/ai;
import ballerina/http;

final ai:Wso2ModelProvider aiModelProvider = check ai:getDefaultModelProvider();

final http:Client httpClient = check new ("https://e8f34e4e-e9bb-4799-b725-7173d271fa62-prod.e1-us-east-azure.choreoapis.dev/integration-samples/supportticketapi/v1.0");
