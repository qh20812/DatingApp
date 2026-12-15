import type { HTMLAttributes } from "react";
import styles from "./glass-surface.module.css";

export type GlassVariant = "thin" | "regular" | "thick";

export type GlassSurfaceProps = HTMLAttributes<HTMLDivElement> & {
  variant?: GlassVariant;
};

export function GlassSurface({
  variant = "regular",
  className,
  ...props
}: GlassSurfaceProps) {
  return (
    <div
      className={[styles.surface, styles[variant], className]
        .filter(Boolean)
        .join(" ")}
      {...props}
    />
  );
}
