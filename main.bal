import ballerina/ai;
import ballerina/http;

listener ai:Listener math_tutorListener = new (listenOn = check http:getDefaultListener());

service /math_tutor on math_tutorListener {
    private final ai:Agent math_tutorAgent;

    function init() returns error? {
        self.math_tutorAgent = check new (
            systemPrompt = {role: string `Math Tutor`, instructions: string `You are an intelligent math tutor. You may have answer the math related queries promptly`}, model = math_tutorModel, tools = [getAdd]
        );
    }

    resource function post chat(@http:Payload ai:ChatReqMessage request) returns ai:ChatRespMessage|error {
        string stringResult = check self.math_tutorAgent.run(request.message, request.sessionId);
        return {message: stringResult};
    }
}
