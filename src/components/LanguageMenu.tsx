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
        className="cursor-pointer rounded-full bg-surface px-5 py-2.5 text-body font-medium text-foreground shadow-[var(--shadow-card)] outline-offset-2 disabled:opacity-60"
      >
        {LOCALES.map((l) => (
          <option key={l.tag} value={l.tag} lang={l.tag}>
            {l.label}
          </option>
        ))}
      </select>
    </label>
  );
}
