# 🐳 Docker Support

## Build and Run with Docker

### Prerequisites
- Docker installed on your system
- Docker Compose (optional)

### Using Docker Compose (Recommended)

```bash
# Start both services
docker-compose up

# Stop services
docker-compose down

# View logs
docker-compose logs -f
```

### Using Docker only

#### Backend
```bash
# Build
docker build -t ppu-chatbot-backend ./backend

# Run
docker run -p 5000:5000 \
  -e MONGODB_URI=mongodb://mongo:27017/ppu-chatbot \
  -e JWT_SECRET=your_secret \
  -e OPENAI_API_KEY=your_key \
  ppu-chatbot-backend
```

#### Frontend
```bash
# Build
docker build -t ppu-chatbot-frontend .

# Run
docker run -p 5173:5173 \
  -e VITE_API_URL=http://localhost:5000/api \
  ppu-chatbot-frontend
```

### Environment Variables in Docker

Use `.env` file or pass as environment variables:

```bash
docker run --env-file .env -p 5000:5000 ppu-chatbot-backend
```

---

Generated Docker support files are available in the project.
