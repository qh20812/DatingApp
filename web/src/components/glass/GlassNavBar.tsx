import type { ReactNode } from "react";
import styles from "./glass-nav.module.css";
import { GlassSurface } from "./GlassSurface";

export type GlassNavBarProps = {
  brand: ReactNode;
  children?: ReactNode;
  actions?: ReactNode;
};

export function GlassNavBar({
  brand,
  children,
  actions,
}: GlassNavBarProps) {
  return (
    <header className={styles.navWrap}>
      <GlassSurface variant="thin" className={styles.navBar}>
        <div className={styles.brand}>{brand}</div>
        {children ? <div className={styles.links}>{children}</div> : null}
        {actions ? <div className={styles.actions}>{actions}</div> : null}
      </GlassSurface>
    </header>
  );
}
