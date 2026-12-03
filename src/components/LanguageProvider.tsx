"use client";

import { createContext, useContext } from "react";
import type { Locale } from "@/i18n/config";

const LanguageContext = createContext<Locale>("en");

export function LanguageProvider({
  locale,
  children,
}: {
  locale: Locale;
  children: React.ReactNode;
}) {
  return (
    <LanguageContext.Provider value={locale}>{children}</LanguageContext.Provider>
  );
}

export function useLocale() {
  return useContext(LanguageContext);
}

// Two-way language for screens kept from the old site until they move
// onto message files.
export function useLanguage(): "en" | "zh" {
  return useLocale().startsWith("zh") ? "zh" : "en";
}

export function Bi({
  en,
  zh,
  className,
  zhClassName,
}: {
  en: string;
  zh: string;
  className?: string;
  zhClassName?: string;
}) {
  const lang = useLanguage();
  return lang === "zh" ? (
    <span className={zhClassName ?? className}>{zh}</span>
  ) : (
    <span className={className}>{en}</span>
  );
}
