# Dockerfile - Backend (Node.js)
FROM node:18

# Crear directorio de trabajo
WORKDIR /app

# Copiar archivos y dependencias
COPY package*.json ./
RUN npm install

# Copiar todo el código
COPY . .

# Variable de entorno para producción
ENV PORT=8000

# Exponer puerto
EXPOSE 8000

# Comando de ejecución
CMD ["npm", "start"]
