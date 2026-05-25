import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "Quote App",
  description: "A Next.js frontend workspace for Quote App.",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  );
}
