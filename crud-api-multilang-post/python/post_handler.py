import json
import boto3
import os, uuid

dynamodb = boto3.resource('dynamodb')
table = dynamodb.Table(os.environ['TABLE_NAME'])
sqs = boto3.client('sqs')
QUEUE_URL = os.environ['SQS_QUEUE_URL']

def main(event, context):
    data = json.loads(event['body'])
    item = {'id': str(uuid.uuid4()), 'name': data['name'], 'email': data['email']}
    table.put_item(Item=item)
    message = {
        "action": "USER_CREATED",
        "user": item
    }
    sqs.send_message(
        QueueUrl=QUEUE_URL,
        MessageBody=json.dumps(message),
        MessageAttributes={
            "source": {"DataType": "String", "StringValue": "python-lambda"}
        }
    )
    return {'statusCode': 201, 'body': json.dumps({'source': 'Python', 'user': item})}