
```
curl -L -o opa https://openpolicyagent.org/downloads/latest/opa_darwin_arm64 # For macOS
chmod 777 opa

add it to the path, if using bash,

vi ~/.bash_profile
look for 'export PATH' and add the path of opa file

reload the profile
source ~/.bash_profile
```

go to the folder where you have main.tf
terraform plan -out=tfplan.binary
terraform show -json tfplan.binary > tfplan.json

opa eval -d policies/levels.rego -i tfplan.json "data"

opa eval -d policies/ -i tfplan.json "data.policies.violation"