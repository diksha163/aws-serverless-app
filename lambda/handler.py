import json
import uuid
import boto3
import os

dynamodb = boto3.resource('dynamodb')
table = dynamodb.Table('serverless-demo')

def lambda_handler(event, context):

    method = event.get("httpMethod")

    if event["httpMethod"] == "POST":
        user_id = str(uuid.uuid4())
        body = json.loads(event.get("body", "{}"))

        item = {
            "user_id": user_id,
            "name": body.get("name", "unknown")
        }

        table.put_item(Item=item)

        return {
            "statusCode": 201,
            "body": json.dumps({
                "message": "User created",
                "user": item
            })
        }
    
    if method == "GET":
        response = table.scan()
        return {
            "statusCode": 200,
            "body": json.dumps(response.get("Items", []))
        }
    return {
        "statusCode": 400,
        "body": json.dumps({"message": "Unsupported Method"})
    }