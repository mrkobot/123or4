import Link from "next/link";
import { LanguageMenu } from "@/components/LanguageMenu";
import { getLocale } from "@/utils/language";
import { getMessages } from "@/i18n/messages";

const LANES = [
  { key: "executive", n: 1, bg: "bg-lane-1", ink: "text-lane-1-ink" },
  { key: "phd", n: 2, bg: "bg-lane-2", ink: "text-lane-2-ink" },
  { key: "ground", n: 3, bg: "bg-lane-3", ink: "text-lane-3-ink" },
  { key: "capital", n: 4, bg: "bg-lane-4", ink: "text-lane-4-ink" },
] as const;

// The empty library. Checkpoint 7 fills it with the category bar, the
// featured project and rows of cards.
export default async function Home() {
  const locale = await getLocale();
  const t = await getMessages(locale);

  return (
    <div className="flex min-h-screen flex-col">
      <header className="w-full">
        <div className="mx-auto flex w-full max-w-7xl items-center justify-between gap-4 px-5 py-6 sm:px-10">
          <Link href="/" className="text-title font-bold tracking-tight text-foreground">
            123or4
          </Link>
          <LanguageMenu current={locale} label={t.header.language} />
        </div>
      </header>

      <main className="mx-auto w-full max-w-7xl flex-1 px-5 pb-24 sm:px-10">
        <section className="max-w-4xl pt-10 pb-16 sm:pt-20">
          <h1 className="text-headline font-bold tracking-tight text-foreground">
            {t.home.question}
          </h1>
          <p className="mt-8 max-w-2xl text-lead text-foreground-muted">{t.home.intro}</p>
        </section>

        <section aria-labelledby="lanes-title">
          <h2 id="lanes-title" className="text-title font-bold text-foreground">
            {t.home.lanesTitle}
          </h2>
          <ul className="mt-8 grid grid-cols-1 gap-5 sm:grid-cols-2 lg:grid-cols-4">
            {LANES.map((lane) => (
              <li key={lane.key} className="overflow-hidden rounded-3xl bg-surface shadow-[var(--shadow-card)]">
                <div className={`${lane.bg} ${lane.ink} flex aspect-[3/2] items-end p-6`}>
                  <span className="text-headline font-bold">{lane.n}</span>
                </div>
                <div className="p-6">
                  <p className="text-pitch font-bold text-foreground">{t.lanes[lane.key].name}</p>
                  <p className="mt-2 text-body text-foreground-muted">{t.lanes[lane.key].who}</p>
                </div>
              </li>
            ))}
          </ul>
        </section>

        <section className="mt-20 rounded-3xl bg-surface-muted px-8 py-16 text-center sm:px-16">
          <h2 className="text-title font-bold text-foreground">{t.home.emptyTitle}</h2>
          <p className="mx-auto mt-4 max-w-xl text-lead text-foreground-muted">{t.home.emptyBody}</p>
        </section>
      </main>
    </div>
  );
}
