# sql-always-encrypted-db

## Run Locally

```sh
export $(cat .env | xargs)

docker compose -f ./docker-compose.yml up -d

sqlcmd -S localhost -U sa -P ${SA_PASSWORD} -i ./migrations/001_create_schema.sql  -e
sqlcmd -S localhost -U sa -P ${SA_PASSWORD} -d SecurePaymentsDb -i ./migrations/002_roles.sql  -e
sqlcmd -S localhost -U sa -P ${SA_PASSWORD} -d SecurePaymentsDb -i ./migrations/003_always_encrypted.sql  -e
sqlcmd -S localhost -U sa -P ${SA_PASSWORD} -d SecurePaymentsDb -i ./migrations/004_stored_procedures.sql  -e
```

## Encrypt columns

Update SA password and run:

```ps1
.\scripts\encrypt.ps1
```

## Test

Run queries in:

- ***./scripts/seed_data.sql***
- ***./scripts/verify_permission.sql***
