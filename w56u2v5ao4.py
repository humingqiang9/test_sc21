import json

def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Args:
        event: The event data passed to the Lambda function
        context: The runtime information of the Lambda function
    
    Returns:
        A dictionary containing the response with status code and body
    """
    return {
        'statusCode': 200,
        'body': json.dumps({
            'message': 'Success! Lambda function executed successfully.',
            'status': 'success'
        }),
        'headers': {
            'Content-Type': 'application/json'
        }
    }
