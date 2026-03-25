# MedSimply 🩺

MedSimply is a production-grade, AI-powered healthcare application designed to simplify complex medical reports into plain, easy-to-understand language. By breaking down jargon, providing clear summaries, and identifying key actionable insights, it empowers patients to take charge of their health.

Built with performance, accessibility, and robust security in mind, this project is designed for real-world usability across devices and varying connection conditions.

## 🚀 Features

- **Auth System**: Email/Password and Google OAuth with secure, medical-grade UI using Supabase.
- **Smart Uploads**: Upload PDFs, paste raw text, or take photos, all processed seamlessly.
- **AI Simplification**: Integrates with advanced AI to extract, organize, and summarize medical jargon into clear patient-friendly language.
- **Dashboard & History**: A comprehensive view of saved reports, stats, and personalized health tips.
- **Secure Sharing & PDF Export**: Allows generating public links to simplified reports using unique access tokens, or saving as beautifully formatted PDF documents.
- **Progressive Web App (PWA)**: Built to be installable on mobile devices with local manifest definitions.
- **Accessible & SEO Ready**: Includes screen-reader compliance, robust error boundaries, and dynamic meta-tags for public pages.

## Tech Stack

- **Frontend Framework**: React 18, React Router v6
- **Styling**: Tailwind CSS 4, Lucide React (Icons), framer-motion (Animations)
- **State Management**: Zustand (Global state), React Suspense
- **Backend & Database**: Supabase (Auth, Postgres DB, Edge Functions, Row-Level-Security policies)
- **Deployment & Building**: Vite 

## Setup Instructions

### Prerequisites
Make sure you have Node JS and npm installed on your machine.
A Supabase account/project to host the PostrgreSQL database.

### 1. Clone & Install Dependencies
\`\`\`bash
npm run install
\`\`\`

### 2. Environment Variables
Copy the `.env.example` file and configure it with your Supabase credentials:
\`\`\`bash
cp .env.example .env
\`\`\`

Add the following to your \`.env\` file:
\`\`\`env
VITE_SUPABASE_URL=your_supabase_project_url
VITE_SUPABASE_ANON_KEY=your_supabase_anon_key
VITE_OPENAI_API_KEY=your_openai_api_key
VITE_APP_URL=http://localhost:5173
VITE_APP_NAME=MedSimply
\`\`\`

### 3. Database Setup
Run the SQL queries found in `schema.sql` and `schema_part6.sql` in your Supabase SQL editor to create the necessary tables, triggers, and Row Level Security (RLS) policies.

### 4. Run Development Server
\`\`\`bash
npm run dev
\`\`\`
Your app will be running at \`http://localhost:5173\`.

## Folder Structure

\`\`\`text
src/
├── components/       # Reusable UI elements and sections (buttons, cards, layout, landing page)
│   ├── landing/      # Landing page specific sections
│   ├── layout/       # Shared structural elements (Navbar, ProtectedRoutes)
│   └── ui/           # Generic Atoms (Buttons, Inputs, Modals, SEO wrapper, Toast)
├── hooks/            # Custom React Hooks (e.g. useAnalytics)
├── lib/              # Utility functions, supabase client, API error handlers, mock AI wrappers
├── pages/            # Application routes (Dashboard, Upload, ReportView, Auth pages, etc.)
├── stores/           # Zustand stores for state management (auth, reports)
├── styles/           # Global CSS variables, custom Tailwind configurations
└── types/            # Global TypeScript definitions
\`\`\`

## Available Scripts

- \`npm run dev\`: Start the development server
- \`npm run build\`: Build the app for production (combines Vite optimization with Typescript checking)
- \`npm run lint\`: Run ESLint to catch syntax and coding style errors
- \`npm run preview\`: Locally preview the production build

## License
MIT
