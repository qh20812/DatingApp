"use client";

import type { ButtonHTMLAttributes } from "react";
import styles from "./glass-button.module.css";

export type GlassButtonVariant = "primary" | "secondary" | "ghost";

export type GlassButtonProps = ButtonHTMLAttributes<HTMLButtonElement> & {
  variant?: GlassButtonVariant;
};

export function GlassButton({
  variant = "primary",
  className,
  type = "button",
  ...props
}: GlassButtonProps) {
  return (
    <button
      type={type}
      className={[styles.button, styles[variant], className]
        .filter(Boolean)
        .join(" ")}
      {...props}
    />
  );
}
