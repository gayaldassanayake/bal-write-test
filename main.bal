import ballerina/io;
import ballerina/uuid;
import ballerina/file;

string outputFilePath = "./resources/output-file";
public function main() returns error? {
    boolean fileExists = check file:test(outputFilePath, file:EXISTS);
    if fileExists {
        string lastMessage = check io:fileReadString(outputFilePath);
        io:println("Last message from file: ", lastMessage);
    } else {
        io:println("Output file does not exist. Creating a new one.");
    }
    string messageId = uuid:createRandomUuid();
    check io:fileWriteString(outputFilePath, messageId);
}
