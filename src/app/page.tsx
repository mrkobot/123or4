import Link from "next/link";
import { LanguageMenu } from "@/components/LanguageMenu";
import { BadgeSquare, type LaneNumber } from "@/components/BadgeSquare";
import { getLocale } from "@/utils/language";
import { getMessages } from "@/i18n/messages";

const LANES: { key: "executive" | "phd" | "ground" | "capital"; n: LaneNumber }[] = [
  { key: "executive", n: 1 },
  { key: "phd", n: 2 },
  { key: "ground", n: 3 },
  { key: "capital", n: 4 },
];

// The empty library. Checkpoint 7 fills it with the category bar, the
// featured project and rows of cards.
export default async function Home() {
  const locale = await getLocale();
  const t = await getMessages(locale);

  return (
    <div className="flex min-h-screen flex-col">
      <header className="mx-auto flex w-full max-w-6xl items-center justify-between gap-4 px-6 pt-7 sm:px-10">
        <Link href="/" className="text-[1.375rem] font-semibold tracking-[-0.03em] text-foreground">
          123or4
        </Link>
        <LanguageMenu current={locale} label={t.header.language} />
      </header>

      <main className="mx-auto w-full max-w-6xl flex-1 px-6 pb-32 sm:px-10">
        <section className="pt-24 pb-28 sm:pt-36 sm:pb-36">
          <h1 className="max-w-[16ch] text-headline font-semibold tracking-[-0.035em] text-balance text-foreground">
            {t.home.question}
          </h1>
          <p className="mt-8 max-w-[58ch] text-lead text-foreground-muted">{t.home.intro}</p>
        </section>

        <section aria-labelledby="lanes-title">
          <h2 id="lanes-title" className="text-pitch font-semibold tracking-[-0.02em] text-foreground">
            {t.home.lanesTitle}
          </h2>
          <ol className="mt-12 grid grid-cols-1 gap-x-10 gap-y-14 sm:grid-cols-2 lg:grid-cols-4">
            {LANES.map((lane) => (
              <li key={lane.key} className="flex flex-col">
                <div className="flex items-center justify-between">
                  <span className="text-[3.5rem] leading-none font-semibold tracking-[-0.04em] text-foreground tabular-nums">
                    {lane.n}
                  </span>
                  <BadgeSquare verified={[lane.n]} size={26} />
                </div>
                <p className="mt-6 text-pitch font-semibold tracking-[-0.015em] text-foreground">
                  {t.lanes[lane.key].name}
                </p>
                <p className="mt-2 text-body text-foreground-muted">{t.lanes[lane.key].who}</p>
              </li>
            ))}
          </ol>
        </section>

        <p className="mt-32 text-lead text-foreground-muted">{t.home.empty}</p>
      </main>
    </div>
  );
}
