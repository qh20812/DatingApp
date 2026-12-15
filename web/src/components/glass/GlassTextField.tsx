"use client";

import { useId, type InputHTMLAttributes } from "react";
import styles from "./glass-text-field.module.css";

export type GlassTextFieldProps = InputHTMLAttributes<HTMLInputElement> & {
  label?: string;
};

export function GlassTextField({
  label,
  className,
  id,
  ...props
}: GlassTextFieldProps) {
  const generatedId = useId();
  const inputId = id ?? generatedId;

  return (
    <div className={[styles.wrapper, className].filter(Boolean).join(" ")}>
      {label ? (
        <label className={styles.label} htmlFor={inputId}>
          {label}
        </label>
      ) : null}
      <input id={inputId} className={styles.input} {...props} />
    </div>
  );
}
