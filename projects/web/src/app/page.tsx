import { appName, appSummary } from "./content";

export default function Home() {
  return (
    <main className="mx-auto flex min-h-screen max-w-3xl flex-col justify-center px-6 py-16">
      <p className="text-sm font-medium uppercase text-slate-500">
        Frontend workspace
      </p>
      <h1 className="mt-3 text-4xl font-semibold text-slate-950">{appName}</h1>
      <p className="mt-4 text-lg leading-8 text-slate-700">{appSummary}</p>
    </main>
  );
}
