import type { Metadata } from "next";
import { Geist, Noto_Sans_TC, Noto_Sans_SC } from "next/font/google";
import "./globals.css";
import { LanguageProvider } from "@/components/LanguageProvider";
import { getLocale } from "@/utils/language";
import { getMessages } from "@/i18n/messages";
import { scriptFor, type Script } from "@/i18n/config";

const geist = Geist({
  variable: "--font-geist",
  subsets: ["latin"],
});

// Other scripts load only for readers who choose them: the font files are
// not preloaded, and the class is applied only for that reader's locale.
const notoTC = Noto_Sans_TC({
  variable: "--font-script",
  weight: ["400", "500", "700"],
  subsets: ["latin"],
  preload: false,
});
const notoSC = Noto_Sans_SC({
  variable: "--font-script",
  weight: ["400", "500", "700"],
  subsets: ["latin"],
  preload: false,
});

const SCRIPT_FONT: Record<Script, string> = {
  latin: "",
  hant: notoTC.variable,
  hans: notoSC.variable,
};

export async function generateMetadata(): Promise<Metadata> {
  const messages = await getMessages(await getLocale());
  return { title: "123or4", description: messages.meta.description };
}

export default async function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  const locale = await getLocale();

  return (
    <html
      lang={locale}
      className={`${geist.variable} ${SCRIPT_FONT[scriptFor(locale)]} h-full antialiased`}
    >
      <body className="flex min-h-full flex-col">
        <LanguageProvider locale={locale}>{children}</LanguageProvider>
      </body>
    </html>
  );
}
