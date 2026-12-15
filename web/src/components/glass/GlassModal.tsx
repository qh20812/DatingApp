"use client";

import { useEffect, useId, type ReactNode } from "react";
import styles from "./glass-overlay.module.css";
import { GlassSurface } from "./GlassSurface";

export type GlassModalProps = {
  open: boolean;
  title: string;
  onClose: () => void;
  children: ReactNode;
  footer?: ReactNode;
};

export function GlassModal({
  open,
  title,
  onClose,
  children,
  footer,
}: GlassModalProps) {
  const titleId = useId();

  useEffect(() => {
    if (!open) return;
    const handleKeyDown = (event: KeyboardEvent) => {
      if (event.key === "Escape") onClose();
    };
    window.addEventListener("keydown", handleKeyDown);
    return () => window.removeEventListener("keydown", handleKeyDown);
  }, [open, onClose]);

  if (!open) return null;

  return (
    <div
      className={styles.overlay}
      role="presentation"
      onMouseDown={(event) => {
        if (event.target === event.currentTarget) onClose();
      }}
    >
      <GlassSurface
        variant="thick"
        role="dialog"
        aria-modal="true"
        aria-labelledby={titleId}
        className={styles.panel}
      >
        <div className={styles.header}>
          <h2 id={titleId} className={styles.title}>
            {title}
          </h2>
          <button
            type="button"
            className={styles.closeButton}
            onClick={onClose}
            aria-label="Đóng"
          >
            ×
          </button>
        </div>
        <div>{children}</div>
        {footer ? <div className={styles.footer}>{footer}</div> : null}
      </GlassSurface>
    </div>
  );
}
