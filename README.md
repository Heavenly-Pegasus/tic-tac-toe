# **Tic Tac Toe Pro Game 🕹️**

Welcome to the **Tic Tac Toe Pro Game**! This is a comprehensive, full-stack application featuring multiplayer Tic Tac Toe gameplay, AI integration, user profiles, leaderboards, and more. The backend is built with **Node.js**, **Express**, and **MongoDB**, while the frontend leverages **React** and **Material-UI** for a polished, responsive user interface.

> [!NOTE]
> **Tech Stack**: **MERN-T** (MongoDB, **Express**, **React**, Node.js with TypeScript)

## **Table of Contents**

- [Overview](#overview)
- [Live Deployment](#live-deployment)
- [Features](#features)
- [Technologies](#technologies)
- [User Interface](#user-interface)
- [File Structure](#file-structure)
- [API Endpoints](#api-endpoints)
- [Setup Instructions](#setup-instructions)
- [Containerization](#containerization)
- [Contributing](#contributing)
- [License](#license)
- [Author](#author)

## **Features**

### **Frontend**

- **Dynamic Gameplay**: Play against friends locally on your own device or AI with varying difficulty levels.
- **Online PvP**: Compete in real-time multiplayer matches against players worldwide with matchmaking support.
- **Leaderboard**: View top-ranked players and search for specific users.
- **Profile Management**: Update your profile with a bio, social media links, and more.
- **Responsive Design**: Optimized for mobile, tablet, and desktop screens.
- **Dark Mode Support**: Smooth toggling between light and dark themes.

### **Backend**

- **User Authentication**: Secure registration, login, and password reset.
- **ELO System**: Dynamic player rankings based on game results and difficulty.
- **Swagger Documentation**: Interactive API documentation for developers.
- **OpenAPI Specification**: Standardized API schema for easy integration.
- **Game Stats**: Record game results and track wins, losses, and draws.
- **Socket.io Integration**: Real-time updates for multiplayer matches and AI moves.

### **AI Integration**

- **Minimax Algorithm**: AI opponent with optimal move selection.
- **Difficulty Levels**: Choose from easy, medium, and hard AI modes.
- **Real-Time Updates**: Instant feedback on AI moves and game results.

## **Technologies**

### **Frontend**

- React
- Material-UI
- Axios
- React Router
- React Hook Form
- Local Storage for theme persistence

### **Backend**

- Node.js
- Express.js
- MongoDB
- Mongoose ODM
- Socket.io
- JWT Authentication
- Swagger UI
- dotenv
- CORS Middleware

### CI/CD

- **GitHub Actions**: Automated workflows for linting, testing, and deployment.
- **Jest & React Testing Library**: For unit and integration testing of React components.
- **ESLint & Prettier**: Linting and code formatting for maintaining code quality.
- **Jenkins**: Continuous integration and deployment for backend services.
- **Docker & Kubernetes**: Containerization and orchestration for scalable deployments.

## **File Structure**

```
Tic-Tac-Toe-Fullstack-Game/
├── backend/
│   ├── models/
│   │   ├── Match.js
│   │   ├── User.js
│   │   ├── LeaderboardEntry.js
│   │   ├── Token.js
│   ├── routes/
│   │   ├── auth.js
│   │   ├── profile.js
│   │   ├── leaderboard.js
│   ├── middleware/
│   │   ├── authMiddleware.js
│   ├── swagger/
│   │   ├── config.js
│   ├── server.js
│   ├── package.json
│   ├── Dockerfile
│   ├── .env
├── frontend/
│   ├── public/
│   │   ├── favicon.ico
│   │   ├── manifest.json
│   │   ├── sitemap.xml
│   │   ├── robots.txt
│   │   ├── index.html
│   ├── src/
│   │   ├── components/
│   │   │   ├── Board.tsx
│   │   │   ├── Cell.tsx
│   │   │   ├── Navbar.tsx
│   │   │   ├── Footer.tsx
│   │   │   ├── Leaderboard.tsx
│   │   │   ├── Profile.tsx
│   │   │   ├── ForgotPassword.tsx
│   │   │   ├── Login.tsx
│   │   │   ├── Register.tsx
│   │   │   ├── Settings.tsx
│   │   ├── pages/
│   │   │   ├── Home.tsx
│   │   │   ├── LandingPage.tsx
│   │   ├── utils/
│   │   │   ├── api.ts
│   │   │   ├── ai.ts
│   │   │   ├── helpers.ts
│   │   ├── App.tsx
│   │   ├── index.tsx
│   │   ├── index.css
│   │   ├── styles.css
│   │   ├── App.test.tsx
│   │   ├── reportWebVitals.ts
│   ├── package.json
│   ├── tsconfig.json
│   ├── Dockerfile
│   ├── .env
├── kubernetes/
│   ├── configmap.yaml
│   ├── backend-deployment.yaml
│   ├── backend-service.yaml
│   ├── frontend-deployment.yaml
│   ├── frontend-service.yaml
├── nginx/
│   ├── nginx.conf
│   ├── Dockerfile
├── images/
│   ├── landing.png
│   ├── leaderboard.png
│   ├── profile.png
│   ├── game.png
│   ├── mobile-view.png
├── README.md
├── LICENSE
├── .gitignore
├── Dockerfile
├── Jenkinsfile
├── jenkins_cicd.sh
├── openapi.yaml
├── docker-compose.yml
├── package.json
```

## **API Endpoints**

| Endpoint                          | Method | Description                                                                           |
|-----------------------------------|--------|---------------------------------------------------------------------------------------|
| `/auth/register`                  | POST   | Register a new user with email, password, and username.                               |
| `/auth/login`                     | POST   | Login a user and generate a JWT token.                                                |
| `/auth/forgot-password`           | POST   | Verify if a user with the given email exists.                                         |
| `/auth/reset-password`            | POST   | Reset the password for a user.                                                        |
| `/profile`                        | GET    | Fetch the authenticated user's profile.                                               |
| `/profile`                        | PUT    | Update the authenticated user's profile (bio, date of birth, and social media links). |
| `/profile/games`                  | PUT    | Increment the number of games played by the user.                                     |
| `/profile/search`                 | GET    | Search for a user by username.                                                        |
| `/leaderboard`                    | GET    | Fetch the global leaderboard, sorted by ELO.                                          |
| `/leaderboard/match`              | POST   | Report a match result between two players and update their ELO ratings.               |
| `/leaderboard/ai-match`           | POST   | Report a match result against AI and update the player's ELO rating.                  |
| `/leaderboard/search`             | GET    | Search for a user in the leaderboard by username.                                     |
| `/leaderboard/matchmaking`        | POST   | Put the player in matchmaking mode to find an online opponent.                        |
| `/leaderboard/match/move`         | POST   | Report a move in an online match and update the game state.                           |
| `/leaderboard/match/finish`       | POST   | Finish an online match and update the game result.                                    |
| `/leaderboard/matchmaking/status` | GET    | Check the status of the player's matchmaking request.                                 |
| `/leaderboard/match/timeout`      | POST   | Handle a timeout in an online match and update the game result.                       |
| `/leaderboard/match/state`        | GET    | Fetch the current game state for an online match.                                     |
| `/leaderboard/matchmaking/cancel` | POST   | Cancel the player's matchmaking request.                                              |

### **API Documentation**

The backend API is documented using Swagger UI, providing an interactive interface to explore the available endpoints and test requests.

Here is the Swagger UI for the **Tic Tac Toe Pro Game**:

<p align="center">
  <img src="images/api-docs.png" alt="Swagger UI" width="100%" style="border-radius: 8px">
</p>

### **Backend**

1. Clone the repository and navigate to the backend folder:
   ```bash
   git clone https://github.com/chinmay/Tic-Tac-Toe-Fullstack-Game.git
   cd Tic-Tac-Toe-Fullstack-Game/backend
   ```
2. Install dependencies:
   ```bash
   npm install
   ```
3. Set up environment variables in a `.env` file:
   ```plaintext
   MONGO_URI=your-mongodb-uri
   JWT_SECRET=your-jwt-secret
   ```
4. Start the server:
   ```bash
   npm start
   ```

### **Frontend**

1. Navigate to the frontend folder:
   ```bash
   cd Tic-Tac-Toe-Fullstack-Game/frontend
   ```
2. Install dependencies:
   ```bash
   npm install
   ```
3. Start the React app:
   ```bash
   npm start
   ```

### **Access the App**

- Frontend: `http://localhost:3000`
- Backend API: `http://localhost:4000`
- Swagger UI: `http://localhost:4000/api-docs`
- Live: `https://tictactoe-ai-app.vercel.app/`
- Live API: `https://tic-tac-toe-fullstack-game.onrender.com/`

## **Containerization**

The **Tic Tac Toe Pro Game** can be containerized using Docker for easy deployment and scaling. Below are the steps to build and run the app in a Docker container:

1. **Build and Run the Docker Image**:

   ```bash
   docker-compose up --build
   ```

2. **Access the App**: Visit `http://localhost:3000` to access the frontend and `http://localhost:4000` for the backend API.

## **Author**

- **Chinmay**
- Feel free to reach out with any questions or suggestions.

---

**Created in 2025 with ❤️ by Chinmay**

[🔝 Back to Top](#docuthinker---ai-powered-document-analysis-and-summarization-app)
