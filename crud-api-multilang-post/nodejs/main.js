const { DynamoDBClient } = require("@aws-sdk/client-dynamodb");
const { DynamoDBDocumentClient, PutCommand } = require("@aws-sdk/lib-dynamodb");
const { v4: uuidv4 } = require("uuid");
const { SQSClient, SendMessageCommand } = require("@aws-sdk/client-sqs");

const client = new DynamoDBClient({});
const dynamo = DynamoDBDocumentClient.from(client);
const sqs = new SQSClient({});

const { TABLE_NAME, SQS_QUEUE_URL } = process.env;

module.exports.handler = async (event) => {
  const body = JSON.parse(event.body);
  const item = { 
    id: uuidv4(), 
    name: body.name, 
    email: body.email 
  };

  await dynamo.send(
    new PutCommand({
      TableName: TABLE_NAME,
      Item: item,
    })
  );

  const message = {
      action: "USER_CREATED",
      user: item,
      source: "node-lambda",
    };

    await sqs.send(
      new SendMessageCommand({
        QueueUrl: SQS_QUEUE_URL,
        MessageBody: JSON.stringify(message),
        MessageAttributes: {
          source: { DataType: "String", StringValue: "node-lambda" },
        },
      })
    );

  return { 
    statusCode: 201, 
    body: JSON.stringify({ source: "Node.js", user: item }) 
  };
};