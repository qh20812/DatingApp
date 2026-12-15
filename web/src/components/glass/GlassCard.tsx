import type { HTMLAttributes } from "react";
import styles from "./glass-card.module.css";
import { GlassSurface, type GlassVariant } from "./GlassSurface";

export type GlassCardProps = HTMLAttributes<HTMLDivElement> & {
  variant?: GlassVariant;
};

export function GlassCard({
  variant = "regular",
  className,
  ...props
}: GlassCardProps) {
  return (
    <GlassSurface
      variant={variant}
      className={[styles.card, className].filter(Boolean).join(" ")}
      {...props}
    />
  );
}
