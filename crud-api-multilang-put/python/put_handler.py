import json
import boto3
import os

dynamodb = boto3.resource('dynamodb')
table = dynamodb.Table(os.environ['TABLE_NAME'])

def main(event, context):
    user_id = event['pathParameters']['id']
    data = json.loads(event['body'])
    table.update_item(
        Key={'id': user_id},
        UpdateExpression="set #n = :n, email = :e",
        ExpressionAttributeNames={'#n': 'name'},
        ExpressionAttributeValues={':n': data['name'], ':e': data['email']}
    )
    return {'statusCode': 200, 'body': json.dumps({'source': 'Python', 'updated': user_id})}