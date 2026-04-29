# 🎬 XFlix — Video Streaming Platform (Backend)

A RESTful Node.js backend for XFlix, a YouTube-inspired video streaming platform. Built with a clean layered architecture — routes, controllers, services, and models — with request validation, error handling middleware, and Cypress API tests.

🔗 **[Frontend Repo](https://github.com/sankalpboudhh/xflix-react)**  
🔗 **[Live Demo](https://sankalp-xflix.netlify.app/)**

---

## 🚀 Features

- **Video CRUD** — Create and retrieve videos with full metadata
- **Advanced Filtering** — Filter by genre (multi-select), content rating, and title search — combinable in a single query
- **Sorting** — Sort all videos by viewCount or releaseDate
- **Voting System** — Upvote/downvote individual videos
- **View Count Tracking** — Increment view count on video page visit
- **Request Validation** — Joi-based validation middleware for all inputs
- **Layered Architecture** — Routes → Controllers → Services → Models (clean separation of concerns)
- **Error Handling** — Centralized error middleware with custom `ApiError` class and `catchAsync` wrapper
- **Security** — Helmet.js headers, CORS enabled, gzip compression
- **API Tests** — Cypress-based API test suite

---

## 🛠️ Tech Stack

- Node.js + Express.js
- MongoDB + Mongoose
- Joi — Request validation
- Helmet — HTTP security headers
- Compression — gzip response compression
- CORS
- Nodemon — Dev server
- Cypress — API testing
- Jest + Supertest — Unit/integration testing

---

## 📁 Project Structure

```
backend/src/
├── app.js                        # Express app setup — middleware, routes, error handling
├── index.js                      # Server entry point + MongoDB connection
├── routes/v1/
│   └── videos.route.js           # Route definitions with validation middleware
├── controllers/
│   └── videos.controller.js      # Request handling, response formatting
├── services/
│   └── videos.service.js         # Business logic — filtering, sorting, voting, views
├── models/
│   └── videos.model.js           # Mongoose schema — votes, viewCount, contentRating
├── middlewares/
│   ├── video.validation.js       # Joi validation middleware
│   └── error.js                  # Centralized error handler
├── validations/
│   ├── video.validation.js       # Joi schema definitions
│   └── custom.validation.js      # Custom Joi validators
└── utils/
    ├── ApiError.js               # Custom error class with HTTP status
    └── catchAsync.js             # Async error wrapper for controllers
```

---

## ⚙️ Getting Started

### Prerequisites
- Node.js v16+
- MongoDB (local or Atlas)

### Run Locally

```bash
git clone https://github.com/sankalpboudhh/xflix-node.git
cd xflix-node/backend
npm install
```

Create a `.env` file:
```env
MONGODB_URL=mongodb://localhost:27017/xflix
PORT=8082
```

Seed the database with sample videos:
```bash
mongoimport --db xflix --collection videos --file data/export-xflix-videos.json --jsonArray
```

Start the server:
```bash
npm start
```

API runs at `http://localhost:8082`

---

## 🔌 API Reference

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | /v1/videos | Get all videos |
| GET | /v1/videos?sortBy=viewCount | Sort by view count |
| GET | /v1/videos?sortBy=releaseDate | Sort by release date |
| GET | /v1/videos?genres=Education,Sports | Filter by genre(s) |
| GET | /v1/videos?contentRating=12+ | Filter by age rating |
| GET | /v1/videos?title=avengers | Search by title |
| GET | /v1/videos/:videoId | Get single video |
| POST | /v1/videos | Create new video |
| PATCH | /v1/videos/:videoId/votes | Upvote or downvote |
| PATCH | /v1/videos/:videoId/views | Increment view count |

### Sample POST /v1/videos
```json
{
  "videoLink": "youtube.com/embed/abc123",
  "title": "My Video",
  "genre": "Education",
  "contentRating": "7+",
  "releaseDate": "18 Jan 2021",
  "previewImage": "https://i.ytimg.com/vi/abc123/mqdefault.jpg"
}
```

---

## 🧠 Key Concepts Demonstrated

- **Layered architecture** — strict separation between routing, business logic, and data access
- **Combinable filters** — `findVideosByQuery()` handles all 7 combinations of genre + contentRating + title filters
- **Custom ApiError class** — wraps HTTP status + message for consistent error responses
- **catchAsync wrapper** — eliminates try/catch boilerplate in every controller
- **Joi validation middleware** — validates request body and params before hitting controller
- **MongoDB seeding** — pre-populated dataset via `mongoimport` for instant local setup

---

## 👤 Author

**Sankalp Boudhh**
- GitHub: [@sankalpboudhh](https://github.com/sankalpboudhh)
- LinkedIn: [linkedin.com/in/sankalpboudhh](https://linkedin.com/in/sankalpboudhh)
