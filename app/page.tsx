'use client';

import { useEffect, useState } from 'react';

export default function Home() {
  const [location, setLocation] = useState('Requesting location...');
  const [error, setError] = useState('');

  useEffect(() => {
    if (!navigator.geolocation) {
      setError('Geolocation not supported');
      return;
    }
    navigator.geolocation.getCurrentPosition(
      (pos) => {
        setLocation(`Near you: ${pos.coords.latitude.toFixed(4)}, ${pos.coords.longitude.toFixed(4)}`);
      },
      () => setError('Location permission denied. Using mock Nairobi area.')
    );
  }, []);

  return (
    <main className="flex min-h-screen flex-col items-center justify-center p-8 text-white">
      <h1 className="text-5xl font-bold mb-4">Pendo Mtaani 💕</h1>
      <p className="text-xl mb-6 text-center max-w-2xl">
        Location-based dating for Kenya. Match with people near you by county, distance, interests, tribe, and vibes.
      </p>

      <div className="bg-white/20 backdrop-blur rounded-2xl p-6 mb-8 text-center">
        <p className="text-lg">Your location: {location}</p>
        {error && <p className="text-yellow-200 mt-2">{error}</p>}
        <p className="mt-4 text-sm">County filters • Distance • Student / Pro / Church modes • M-Pesa ready</p>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-2 gap-4 max-w-2xl w-full">
        <div className="bg-white/10 rounded-xl p-4">
          <h3 className="font-bold">Nairobi</h3>
          <p>Techies, students, professionals nearby</p>
        </div>
        <div className="bg-white/10 rounded-xl p-4">
          <h3 className="font-bold">Mombasa</h3>
          <p>Beach vibes & coastal connections</p>
        </div>
        <div className="bg-white/10 rounded-xl p-4">
          <h3 className="font-bold">Kisumu</h3>
          <p>Lake region real talk</p>
        </div>
        <div className="bg-white/10 rounded-xl p-4">
          <h3 className="font-bold">Kiambu & more</h3>
          <p>All 47 counties supported</p>
        </div>
      </div>

      <footer className="mt-12 text-center text-sm opacity-80">
        <p>18+ only • Meet in public • Report unsafe profiles</p>
        <p className="mt-2">Powered by Next.js + Supabase + Netlify</p>
      </footer>
    </main>
  );
}
