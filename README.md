## README
This application will create a small Persistent Application Database that is locally hosted and runs locally on docker.
Selected Option 2 - Persistent Application Database
This app creates a small persistent database that runs locally on docker and managed by terraform. A flask web app counts visits to the web app and stores this number into a redis database. Redis saves the count to a docker volume for persistent access. 
Now building on top of the previous terraform infrastructure incorporating Github actions to introduce a CI/CD pipeline. 

On every push or pull request to the git repository will trigger the actions below.

Checkout repository: will copy all files from the repo 

Check Docker set up: Will display docker version and docker ps to show no docker containers running yet 

Build Docker Flask image: Will build the Flask image specified in main.tf

Set up Terraform: Will download Terraform so it can be used within github actions 

Terraform init: Will run terraform init

Terraform format: Will run terraform fmt

Terraform Validate: Will run terraform validate

Terraform Plan: Will run terraform plan

Terraform Apply: Will run terraform apply 

Show deployed resources: Will show both docker containers and docker network details 

Wait for application to start before sending requests: Will wait for 10 seconds so all containers all running before sending requests and causing incorrect behavior 

Test health check of application: Will send a request to the flask app and if successful return status: ok

Test Counter Results: Will send requests to the flask app and then incriment the counter

Test Data Persistence full functionallity: Will check that the data persists if successful should show the same count before and after value

Terraform Destroy: Will run terraform destroy 


Below is a more in depth walk through of important steps mentioned above: 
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