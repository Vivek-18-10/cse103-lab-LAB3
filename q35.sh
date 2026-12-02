#!/bin/bash

echo "===== TOOL VERSIONS ====="
curl --version | head -1
jq --version

echo "===== SINGLE POST ====="
curl -s https://jsonplaceholder.typicode.com/posts/1 | jq .

echo "===== POST KEYS ====="
curl -s https://jsonplaceholder.typicode.com/posts/1 | jq 'keys'

echo "===== TOTAL POSTS ====="
curl -s https://jsonplaceholder.typicode.com/posts | jq length

echo "===== USER DETAILS ====="
curl -s https://jsonplaceholder.typicode.com/users/1 | jq .

echo "===== USER NAME AND EMAIL ====="
curl -s https://jsonplaceholder.typicode.com/users/1 | jq '.name, .email'

echo "===== COMMENTS FOR POST 1 ====="
curl -s 'https://jsonplaceholder.typicode.com/comments?postId=1' | jq length

echo "===== GITHUB PROFILE ====="
curl -s https://api.github.com/users/Vivek-18-10 | jq '.name, .public_repos, .followers'

echo "===== SAVING USERS.JSON ====="
curl -s https://jsonplaceholder.typicode.com/users > users.json

echo "===== ALL USER NAMES ====="
jq '.[].name' users.json

echo "===== USER NAMES AND CITIES ====="
jq '.[] | {name: .name, city: .address.city}' users.json

echo "===== GWENBOROUGH COUNT ====="
jq '[.[] | select(.address.city=="Gwenborough")] | length' users.json

echo "===== COMPLETED ====="
