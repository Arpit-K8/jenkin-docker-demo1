FROM node:18

WORKDIR /app

# Step 1: copy only package files
COPY package*.json ./

# Step 2: install dependencies
RUN npm install

# Step 3: copy remaining files
COPY . .

EXPOSE 3000

CMD ["npm", "start"]
