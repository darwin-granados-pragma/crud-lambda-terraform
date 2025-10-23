import json
import boto3
import os

ses = boto3.client("ses")


def main(event, context):
    for record in event["Records"]:
        message = json.loads(record["body"])
        user = message.get("user", {})

        recipient = user.get("email")
        name = user.get("name", "Usuario")

        if not recipient:
            print("Email not found: ", message)
            continue

        subject = f"Bienvenido {name}"
        body_text = f"Hola {name}, tu usuario ha sido creado correctamente. Gracias por registrarte 🎉"

        try:
            response = ses.send_email(
                Source=os.environ["SENDER_EMAIL"],
                Destination={"ToAddresses": [recipient]},
                Message={
                    "Subject": {"Data": subject},
                    "Body": {
                        "Text": {"Data": body_text},
                    },
                },
            )
            print(
                f"Email sent to {recipient}, MessageId: {response['MessageId']}"
            )
        except Exception as e:
            print(f"Error sending email to {recipient}: {e}")

    return {
        "statusCode": 200,
        "body": json.dumps({"message": "Message processed successfully"}),
    }
