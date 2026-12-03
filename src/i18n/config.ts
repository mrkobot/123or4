// The launch list of languages. Adding a language means adding an entry
// here and a message file in src/messages; nothing else changes.
// The final launch list is still an open decision in build-scope.md.
export const LOCALES = [
  { tag: "en", label: "English", script: "latin" },
  { tag: "zh-Hant", label: "繁體中文", script: "hant" },
  { tag: "zh-Hans", label: "简体中文", script: "hans" },
] as const;

export type Locale = (typeof LOCALES)[number]["tag"];
export type Script = (typeof LOCALES)[number]["script"];

export const DEFAULT_LOCALE: Locale = "en";
export const LOCALE_COOKIE = "lang";

export function isLocale(value: unknown): value is Locale {
  return LOCALES.some((l) => l.tag === value);
}

// Reads the cookie value. The old site stored "zh" for Traditional
// Chinese, so that value is carried over rather than reset.
export function localeFromCookie(value: string | undefined): Locale {
  if (value === "zh") return "zh-Hant";
  return isLocale(value) ? value : DEFAULT_LOCALE;
}

export function scriptFor(locale: Locale): Script {
  return LOCALES.find((l) => l.tag === locale)!.script;
}
