#!/bin/bash
DC=$(cat /home/user/naifrog-deploy/dc.txt)
for i in $(seq 1 100); do
  R=$(curl -s -X POST https://github.com/login/oauth/access_token -H "Accept: application/json" -d "client_id=178c6fc778ccc68e1d6a&device_code=$DC&grant_type=urn:ietf:params:oauth:grant-type:device_code")
  TOK=$(echo "$R" | python3 -c "import json,sys;print(json.load(sys.stdin).get('access_token',''))" 2>/dev/null)
  if [ -n "$TOK" ]; then
    curl -s -X POST https://api.github.com/user/repos -H "Authorization: token $TOK" -H "Accept: application/vnd.github+json" -d '{"name":"naifrog-christmas-tree","auto_init":false}' > repo.json
    grep -o '"full_name": "[^"]*"' repo.json
    cd /home/user/naifrog-deploy
    git remote add origin "https://1433223-ren:$TOK@github.com/1433223-ren/naifrog-christmas-tree.git"
    git push -u origin main
    git remote set-url origin "https://github.com/1433223-ren/naifrog-christmas-tree.git"
    sleep 5
    curl -s -X POST https://api.github.com/repos/1433223-ren/naifrog-christmas-tree/pages -H "Authorization: token $TOK" -H "Accept: application/vnd.github+json" -d '{"source":{"branch":"main","path":"/"}}' | head -c 300
    echo
    echo "PUSH_OK"
    exit 0
  fi
  sleep 6
done
echo TIMEOUT
