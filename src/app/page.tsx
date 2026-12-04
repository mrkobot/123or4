import Link from "next/link";
import { LanguageMenu } from "@/components/LanguageMenu";
import { Wordmark } from "@/components/Wordmark";
import { getLocale } from "@/utils/language";
import { getMessages } from "@/i18n/messages";
import { scriptFor } from "@/i18n/config";

// The front page, set word for word from the brief's "Front page"
// section: wordmark, headline, gate line. Nothing else is added. The
// request-an-invitation form joins below the gate line once its admin
// queue exists; the library home moves behind sign-in at checkpoint 2.
export default async function FrontPage() {
  const locale = await getLocale();
  const t = await getMessages(locale);
  // Han text is set without Latin display tracking and measured in em
  // (one character is roughly two ch wide).
  const han = scriptFor(locale) !== "latin";

  return (
    <div className="flex min-h-svh flex-col">
      <header className="mx-auto flex w-full max-w-6xl items-center justify-between gap-4 px-6 pt-7 sm:px-10">
        <Link href="/" className="text-[1.375rem] font-semibold tracking-[-0.03em] text-foreground">
          <Wordmark />
        </Link>
        <LanguageMenu current={locale} label={t.header.language} />
      </header>

      <main className="mx-auto flex w-full max-w-6xl flex-1 flex-col items-center justify-center px-6 pt-16 pb-[16vh] text-center sm:px-10">
        <h1
          className={`mx-auto text-headline text-balance text-foreground ${
            han
              ? "max-w-[10em] leading-[1.2] font-medium"
              : "max-w-[15ch] leading-[1.02] font-normal tracking-[-0.04em]"
          }`}
        >
          {t.front.headline}
        </h1>
        <p className="mx-auto mt-8 max-w-[44ch] text-lead text-pretty text-foreground-muted">{t.front.gate}</p>
      </main>
    </div>
  );
}
