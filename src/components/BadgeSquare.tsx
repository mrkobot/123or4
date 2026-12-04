import type { CSSProperties } from "react";

export type LaneNumber = 1 | 2 | 3 | 4;

const FILL: Record<LaneNumber, string> = {
  1: "var(--lane-1)",
  2: "var(--lane-2)",
  3: "var(--lane-3)",
  4: "var(--lane-4)",
};

// The four-slot badge square: 1 2 on top, 3 4 below. Verified slots fill
// in their lane color, pending slots are outlined, empty slots are quiet.
// Same proportions everywhere it appears.
export function BadgeSquare({
  verified = [],
  pending = [],
  size = 28,
  label,
}: {
  verified?: LaneNumber[];
  pending?: LaneNumber[];
  size?: number;
  label?: string;
}) {
  const gap = Math.max(2, Math.round(size / 12));
  const style: CSSProperties = { width: size, height: size, gap };

  return (
    <span
      role={label ? "img" : undefined}
      aria-label={label}
      aria-hidden={label ? undefined : true}
      className="grid shrink-0 grid-cols-2 grid-rows-2"
      style={style}
    >
      {([1, 2, 3, 4] as LaneNumber[]).map((n) => {
        const isVerified = verified.includes(n);
        const isPending = !isVerified && pending.includes(n);
        return (
          <span
            key={n}
            className="rounded-[2px]"
            style={
              isVerified
                ? { background: FILL[n] }
                : isPending
                  ? { boxShadow: `inset 0 0 0 1.5px ${FILL[n]}` }
                  : { background: "var(--surface-muted)" }
            }
          />
        );
      })}
    </span>
  );
}
