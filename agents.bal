import ballerina/ai;

# Define a function
@ai:AgentTool
@display {label: "", iconPath: ""}
isolated function getAdd(int a, int b) returns int {
    int result = add(a, b);
    return result;
}
