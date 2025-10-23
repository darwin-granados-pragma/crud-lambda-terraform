const AWS = require("aws-sdk");
const dynamo = new AWS.DynamoDB.DocumentClient();
const TABLE = process.env.TABLE_NAME;

module.exports.main = async () => {
  const result = await dynamo.scan({ TableName: TABLE }).promise();
  return { statusCode: 200, body: JSON.stringify({ source: "Node.js", users: result.Items }) };
};