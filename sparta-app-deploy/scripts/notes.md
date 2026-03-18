![](image.png)

npm start

ls
copy and paste ip into browser, add ':3000' to the end of the link 

or node app.js and it opens

^c



----

Copy from local into VM:
```bash
marty@Martyna MINGW64 ~/.ssh
$ scp -i "tech601-martyna-aws.pem" "C:/Users/marty/Documents/SpartaGlobal/Devops/Training/github/tech601_cloud/sparta-app-deploy/nodejs20-sparta-test-app.zip" ubuntu@ec2-46-137-142-194.eu-west-1.compute.amazonaws.com:~
```

Inside VM:
* `ls -l` to check if it's there
* `sudo apt install unzip`
* `unzip nodejs20-sparta-test-app.zip`
* `cd app`
* `npm install`
* `npm start`
* go on http://46.137.142.194:3000/
* remove zipped file: `rm ~/nodejs20-sparta-test-app.zip`

