# --- स्टेज १: बिल्ड स्टेज (Build Stage) ---
FROM node:20 AS builder
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .

# --- स्टेज २: फायनल प्रोडक्शन स्टेज (Production Stage) ---
FROM node:20-alpine
WORKDIR /app
# पहिल्या स्टेजमधून फक्त आवश्यक असलेला कोड कॉपी करणे (कचरा मागे सोडणे)
COPY --from=builder /app .
CMD ["npm", "test"]