import type { Locale } from "@/i18n/config";
import en from "@/messages/en.json";

// Interface text lives in one message file per language. English is the
// reference shape; every other file must provide the same keys.
export type Messages = typeof en;

const loaders: Record<Locale, () => Promise<Messages>> = {
  en: async () => en,
  "zh-Hant": () => import("@/messages/zh-Hant.json").then((m) => m.default),
  "zh-Hans": () => import("@/messages/zh-Hans.json").then((m) => m.default),
};

export function getMessages(locale: Locale): Promise<Messages> {
  return loaders[locale]();
}
