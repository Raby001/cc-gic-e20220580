# Cloud Lab 7 Submission — API Gateway and DynamoDB

- **Student name: HAN Raby**
- **Student ID: e20220580**
- **Learner Lab user name: HAN Raby**
- **Date completed: 18/12/2026**

---

## 1. DynamoDB table

![Fruits table](images/01-dynamodb-table.png)

## 2. Table items

![Items in the Fruits table](images/02-dynamodb-items.png)

## 3. REST API resources

![API resources and methods](images/03-api-resources.png)

## 4. GET mapping template

![GET mapping template](images/04-get-mapping-template.png)

## 5. POST /fruit

![POST request](images/05-post-request.png)

## 6. GET /fruit/{name}

![GET request](images/06-get-request.png)

## 7. Stage and Invoke URL

![Stage v1](images/07-stage.png)

## Scripts

- [populate_table.py](populate_table.py)
- [get_fruit.py](get_fruit.py)
- [add_fruit.py](add_fruit.py)

---

## Questions

1. `Apple / Red` and `Apple / Green` are two separate items. Why does DynamoDB accept two items with the same `Name`?

        DynamoDB accepts them because the table uses a composite primary key, consisting of a partition key (Name) and a sort key (Color). Each combination must be unique. Therefore, Apple / Red and Apple / Green are two different items.

2. Your API's `GET` method sends a `POST` request to DynamoDB. Explain why.

        DynamoDB uses HTTP POST requests for its API operations, including read operations. The actual operation is specified by the action name, such as GetItem, rather than the HTTP method. Therefore, API Gateway receives a GET request from the client and translates it into a POST request to DynamoDB.

3. What does a mapping template do? Use your GET template as the example: where does each value come from?

        A mapping template transforms the incoming API request into the JSON format expected by DynamoDB.

        In the GET template:
        - TableName: A fixed value, Fruits.
        - Name: Comes from the API's path parameter {name} using $input.params('name').
        - Color: Comes from the URL query parameter color using $input.params('color').
        - S: Specifies that the attribute value is a String.
        The template converts these values into the format required by DynamoDB's GetItem operation.

4. What happened when you called `GET /fruit/Apple` **without** the `color` parameter? Why?

        The API Gateway request fails because the color query parameter is configured as required. Without it, the API cannot provide the complete primary key required by DynamoDB to retrieve the item.

5. This API has no server and no Lambda function. Name one advantage and one limit of integrating API Gateway directly with DynamoDB.

        Advantage: It reduces infrastructure complexity and operational costs because there is no need to manage a server or Lambda function.

        Limit: It provides limited flexibility for business logic and complex data processing because API Gateway communicates directly with DynamoDB without an intermediate application layer.
