## README
This application will create a small Persistent Application Database that is locally hosted and runs locally on docker.
Selected Option 2 - Persistent Application Database
This app creates a small persistent database that runs locally on docker and managed by terraform. A flask web app counts visits to the web app and stores this number into a redis database. Redis saves the count to a docker volume for persistent access. 
To be able to run this application must have docker and terraform installed locally on your machine.
## Deploying app:  

Then to deploy the application run these commands in order: 
1. terraform init
2. terraform fmt
3. terraform validate
4. terraform plan -out=tfplan
5. terraform apply tfplan 
In step 4 -out is not needed but ensures that when terraform plan runs that the same steps are completed when running terraform plan across different runs. 
## Testing: 

Then to test that the application works run these commands: 
- docker ps - this should show the two containers for redis and flask
docker network inspect flask-redis-net - this should show network details for the flask app 
curl http://localhost:5000/health - should show status:ok when it is able to connect to the flask app 
curl http://localhost:5000/ - this command should show visits:1 on the first run and will incriment for every other subsequent run 
Testing Persistent Data: 
Once the app can be connected to and esnured that visits and health functionality is working remove the database and ensure it still contains the same amount of visits prior to removing it
- curl http://localhost:5000/count - this will display the count of visits without incrimenting the value 
- docker rm -f redis - this will delete the redis container from the application 
- terraform apply - running this terraform command will create the redis container again 
- curl http://localhost:5000/count - then running /count again will show the same value before remvoing the redis container 
## Terminating: 

To terminate the application run the command 
terraform destroy