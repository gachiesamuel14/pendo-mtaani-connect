# Pendo Mtaani 💕

Location-based matchmaking for people in Kenya. Connect with singles nearby by county (Nairobi, Mombasa, Kisumu, Kiambu…), distance, interests, tribe, religion, and lifestyle modes (Student / Professional / Church).

## Core Features
- User registration & login (Supabase Auth)
- Profile setup (photos, age, bio, interests, county, tribe, religion)
- GPS / location tracking (browser Geolocation API)
- Nearby matching using PostGIS distance queries
- Swipe / Like / Match
- Real-time chat (Supabase Realtime)
- Photo uploads (Supabase Storage)
- Notifications (email + in-app)
- Safety / report system
- Premium features + M-Pesa (Daraja API) optional

## Tech Stack
- **Frontend**: Next.js (App Router) + TypeScript + Tailwind CSS
- **Backend / DB**: Supabase (PostgreSQL + PostGIS + Auth + Realtime + Storage)
- **Hosting**: Netlify (GitHub continuous deploy)
- **Payments**: M-Pesa (Safaricom Daraja) — later

## Quick Start

1. **Clone & install**
   ```bash
   git clone https://github.com/gachiesamuel14/pendo-mtaani-connect.git
   cd pendo-mtaani-connect
   npm install
   ```

2. **Create Supabase project**
   - Go to [supabase.com](https://supabase.com) → New project
   - Enable **PostGIS** extension (Database → Extensions)
   - Run the SQL in `supabase/schema.sql` in the SQL Editor
   - Create Storage bucket `avatars` (public or with RLS)

3. **Environment variables**
   Copy `.env.example` to `.env.local`:
   ```
   NEXT_PUBLIC_SUPABASE_URL=your-project-url
   NEXT_PUBLIC_SUPABASE_ANON_KEY=your-anon-key
   ```

4. **Run locally**
   ```bash
   npm run dev
   ```

5. **Deploy to Netlify**
   - Connect this GitHub repo in Netlify
   - Build command: `npm run build`
   - Publish directory: `.next` (Netlify Next.js runtime handles it automatically)
   - Add the two `NEXT_PUBLIC_` env vars in Netlify UI (Site configuration → Environment variables)
   - Redeploy after adding env vars

## Database Schema Highlights
- `profiles` table with `location geography(POINT)`
- RPC function `nearby_profiles(lat, lng, radius_km)` using `ST_DWithin`
- Matches, likes, messages, reports tables
- RLS policies for security

## Localization for Kenya
- County filters (47 counties)
- Sheng-friendly UI copy
- M-Pesa ready (Daraja integration later)
- Modes: Student / Professional / Church / Casual

## Safety
This is for adults 18+. Always meet in public places. Report suspicious profiles. Location is approximate (never exact street address).

## Next Steps
- [ ] Wire Supabase Auth
- [ ] Profile creation form + photo upload
- [ ] Discover / swipe page with real nearby query
- [ ] Match + chat screens
- [ ] Report system
- [ ] M-Pesa premium

Built with ❤️ for Kenya 🇰🇪
