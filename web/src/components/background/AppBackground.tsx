import styles from "./app-background.module.css";

export type AppBackgroundVariant = "full" | "subtle";

export function AppBackground({
  variant = "full",
}: {
  variant?: AppBackgroundVariant;
}) {
  return (
    <div
      aria-hidden="true"
      className={`${styles.background} ${variant === "subtle" ? styles.subtle : ""}`}
    />
  );
}
