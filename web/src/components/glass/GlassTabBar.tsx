"use client";

import type { ReactNode } from "react";
import styles from "./glass-nav.module.css";
import { GlassSurface } from "./GlassSurface";

export type GlassTabItem = {
  id: string;
  label: string;
  icon?: ReactNode;
};

export type GlassTabBarProps = {
  items: GlassTabItem[];
  activeId: string;
  onChange: (id: string) => void;
  ariaLabel?: string;
};

export function GlassTabBar({
  items,
  activeId,
  onChange,
  ariaLabel = "Điều hướng",
}: GlassTabBarProps) {
  return (
    <nav className={styles.tabWrap} aria-label={ariaLabel}>
      <GlassSurface variant="thin" className={styles.tabBar}>
        {items.map((item) => {
          const active = item.id === activeId;
          return (
            <button
              key={item.id}
              type="button"
              className={`${styles.tabItem} ${active ? styles.tabItemActive : ""}`}
              onClick={() => onChange(item.id)}
              aria-current={active ? "page" : undefined}
            >
              {item.icon}
              <span>{item.label}</span>
            </button>
          );
        })}
      </GlassSurface>
    </nav>
  );
}
