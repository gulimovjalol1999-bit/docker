# FROM => bu yerda imageni ko'rsatamiz

# WORKDIR /app => ishchi papkamiz default qilib /app papkasini ko'rsatyapmiz 
# containerimiz ichida dasturimiz qayerga yuklashini ko'rsatyapmiz

# COPY package*.json . yoki COPY package*.json /app => barcha packagedan 
# boshlanadigan va json bilan tugaydigan fayllarni /appga ko'chirib beradi

# RUN npm install => package.json ichidagi kerakli paketlarni 
# container ichiga o'rnatish

# COPY . . => bu yerdagi birinchi nuqta Dockerfile yonidagi barcha fayllar degani va
# ikkinchi nuqta bilan ko'rsatilgan containerdagi papkaga saqlash yo'li

# CMD [ "node", "index" ] => loyihani ishga tushiradigan buyriq

# docker build -t node_docker:1.0 . => bu yerda Dokerfileni ishga tushirib yuboryapmiz
# docker build = docker imageni yaratish uchun ishlatiladi
# -t yoki --tag deb yozilishi mumkin. Bu imageni nomlaydi
# nuqta Dockerfileni qayerda turganini bildiradi 

# docker run -d --name node_docker -p 3001:3000 node_docker:1.0 => containerni 
# ishga tushirish

# //////////////// project

FROM node:alpine AS builder
WORKDIR /app
COPY /*.json ./
RUN npm install
COPY . .
RUN npm run build

FROM node:alpine
WORKDIR /app
COPY --from=builder /app .
EXPOSE 3000
CMD [ "npm", "run", "start:prod" ]
