import Link from "next/link";
import { requireStaff } from "@/utils/staff";

const NAV = [
  { href: "/staff", label: "Work queue" },
  { href: "/staff/restaurants/new", label: "Add restaurant" },
  { href: "/staff/restaurants/import", label: "Batch import" },
  { href: "/staff/listings", label: "Listings" },
  { href: "/staff/reviews", label: "Reviews" },
  { href: "/staff/requests", label: "Client requests" },
  { href: "/staff/flags", label: "Flagged content" },
  { href: "/staff/editors", label: "Editors" },
];

export default async function StaffLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  const { user } = await requireStaff();

  return (
    <div className="flex min-h-screen flex-col items-center">
      <div className="sticky top-0 z-20 w-full">
        <div className="w-full bg-foreground text-white">
          <div className="mx-auto flex w-full max-w-6xl items-center justify-between px-8 py-2">
            <span className="flex items-center gap-2 text-xs font-extrabold uppercase tracking-wider">
              <span className="inline-block h-1.5 w-1.5 rounded-full bg-coral" aria-hidden />
              Staff portal
            </span>
            <div className="flex items-center gap-4 text-xs font-medium text-white/70">
              {user.email && <span>{user.email}</span>}
              <Link href="/" className="font-bold text-white hover:text-white/80">
                Back to site
              </Link>
            </div>
          </div>
        </div>
        <header className="w-full bg-page-tint">
          <div className="mx-auto flex w-full max-w-6xl items-center px-8 py-6">
            <Link href="/staff" className="text-xl font-extrabold text-foreground">
              123or4 staff
            </Link>
          </div>
          <nav className="mx-auto flex w-full max-w-6xl gap-2 px-8 pb-4">
            {NAV.map((item) => (
              <Link
                key={item.href}
                href={item.href}
                className="rounded-full bg-surface px-4 py-2 text-sm font-bold text-foreground shadow-[var(--shadow-card)] hover:bg-surface-muted"
              >
                {item.label}
              </Link>
            ))}
          </nav>
        </header>
      </div>
      <main className="w-full max-w-6xl px-8 pb-16 pt-6">{children}</main>
    </div>
  );
}
