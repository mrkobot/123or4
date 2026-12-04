"use client";

import { useTransition } from "react";
import { useRouter } from "next/navigation";
import { setLanguage } from "@/app/actions/language";
import { LOCALES, type Locale } from "@/i18n/config";

// A plain menu of every supported language. Checkpoint 10 gives it its
// final interaction; the list itself comes from src/i18n/config.ts.
export function LanguageMenu({ current, label }: { current: Locale; label: string }) {
  const router = useRouter();
  const [pending, startTransition] = useTransition();

  return (
    <label className="flex items-center gap-3 text-body">
      <span className="sr-only">{label}</span>
      <select
        value={current}
        disabled={pending}
        aria-label={label}
        onChange={(e) => {
          const next = e.target.value;
          startTransition(async () => {
            await setLanguage(next);
            router.refresh();
          });
        }}
        className="cursor-pointer appearance-none rounded-lg bg-transparent py-2 pr-1 pl-3 text-right text-body font-medium text-foreground hover:bg-surface-muted disabled:opacity-60"
      >
        {LOCALES.map((l) => (
          <option key={l.tag} value={l.tag} lang={l.tag}>
            {l.label}
          </option>
        ))}
      </select>
      <svg width="12" height="12" viewBox="0 0 12 12" aria-hidden className="-ml-2 text-foreground">
        <path d="M2.5 4.5 6 8l3.5-3.5" fill="none" stroke="currentColor" strokeWidth="1.6" strokeLinecap="round" strokeLinejoin="round" />
      </svg>
    </label>
  );
}
