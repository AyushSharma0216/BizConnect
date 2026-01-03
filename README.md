# Entrepreneur Club Platform

Full-stack scaffold for a trust-first entrepreneur community. Stack: React + Vite + Tailwind on the client; Node.js + Express + MongoDB-ready backend with JWT auth and role guards.

## Project Structure
- `client/` – React app (public pages, member dashboard, admin UI shells)
- `server/` – Express API (auth, users, events, resources, admin moderation)

## Getting Started
1) Install dependencies
```bash
cd client && npm install
cd ../server && npm install
```

2) Environment
- `server/.env`
```
PORT=4000
MONGO_URI=mongodb://localhost:27017/entrepreneur_club
JWT_SECRET=replace-with-strong-secret
CLIENT_URL=http://localhost:5173
```
- `client/.env`
```
VITE_API_URL=http://localhost:4000
```

3) Run
```bash
# Terminal 1
cd server && npm run dev

# Terminal 2
cd client && npm run dev
```

## Feature Roadmap (MVP)
- Public: Home, About, How It Works, Events, Resources, Pricing, Contact
- Auth: register/login, pending approval flow
- Member dashboard: profile, events, resources, notifications (stub)
- Admin dashboard: approve users, CRUD events/resources, basic analytics (stub)

## Notes
- Backend routes return placeholder data; wire to MongoDB when ready.
- Tailwind is configured; adjust theme in `client/tailwind.config.js`.



