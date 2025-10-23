const { DynamoDBClient } = require("@aws-sdk/client-dynamodb");
const { DynamoDBDocumentClient, DeleteCommand } = require("@aws-sdk/lib-dynamodb");

const client = new DynamoDBClient({});
const dynamo = DynamoDBDocumentClient.from(client);

const TABLE_NAME = process.env.TABLE_NAME;

module.exports.main = async (event) => {
  const id = event.pathParameters.id;
  await dynamo.send(
    new DeleteCommand({
      TableName: TABLE_NAME,
      Key: {
        id: id,
      },
    })
  );
  return { 
    statusCode: 200, 
    body: JSON.stringify({ source: "Node.js", deleted: id }) 
  };
};