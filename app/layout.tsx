import type { Metadata } from 'next';
import './globals.css';

export const metadata: Metadata = {
  title: 'Pendo Mtaani | Kenya Dating',
  description: 'Location-based dating for Kenyans. Match nearby by county and vibes.',
};

export default function RootLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <html lang="en">
      <body className="min-h-screen bg-gradient-to-br from-pink-500 via-red-500 to-yellow-500">{children}</body>
    </html>
  );
}
