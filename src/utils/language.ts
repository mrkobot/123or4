import { cookies } from "next/headers";
import { LOCALE_COOKIE, localeFromCookie, type Locale } from "@/i18n/config";

// The reader's chosen language, from the header menu (and, from
// checkpoint 3, the member's reading-language setting).
export async function getLocale(): Promise<Locale> {
  const store = await cookies();
  return localeFromCookie(store.get(LOCALE_COOKIE)?.value);
}

// Two-way language for screens kept from the old site (sign-in, photo
// dropzone) until they are rebuilt on message files.
export async function getLanguage(): Promise<"en" | "zh"> {
  return (await getLocale()).startsWith("zh") ? "zh" : "en";
}

export function pick(lang: "en" | "zh", en: string, zh: string) {
  return lang === "zh" ? zh : en;
}
