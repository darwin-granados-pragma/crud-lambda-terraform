const { DynamoDBClient } = require("@aws-sdk/client-dynamodb");
const { DynamoDBDocumentClient, UpdateCommand } = require("@aws-sdk/lib-dynamodb");

const client = new DynamoDBClient({});
const dynamo = DynamoDBDocumentClient.from(client);

const TABLE_NAME = process.env.TABLE_NAME;

module.exports.main = async (event) => {
  const id = event.pathParameters.id;
  const body = JSON.parse(event.body);

  await dynamo.send(
    new UpdateCommand({
      TableName: TABLE_NAME,
      Key: { id },
      UpdateExpression: "set #n = :n, email = :e",
      ExpressionAttributeNames: { "#n": "name" },
      ExpressionAttributeValues: {
        ":n": body.name,
        ":e": body.email,
      },
    })
  );
  
  return { 
    statusCode: 200, 
    body: JSON.stringify({ source: "Node.js", updated: id }) 
  };
};