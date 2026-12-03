# API Summary

## What is a REST API?

A REST API allows applications to communicate over the internet using HTTP requests. It enables systems to send and receive data in a standardized way, commonly using JSON format.

## HTTP Status Codes

### 200 OK
The request was successful and the server returned the requested data.

### 404 Not Found
The requested resource could not be found on the server.

## JQ Filter Used

```bash
jq '{name:.name,repos:.public_repos,followers:.followers,joined:.created_at}'
```

### Explanation

- .name extracts the GitHub account name.
- .public_repos extracts the number of public repositories.
- .followers extracts the follower count.
- .created_at extracts the account creation date.
