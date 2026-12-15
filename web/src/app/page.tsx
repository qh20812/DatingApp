import { AppBackground } from "@/components/background/AppBackground";
import {
  GlassButton,
  GlassCard,
  GlassNavBar,
  GlassTextField,
} from "@/components/glass";
import styles from "./page.module.css";

export default function Home() {
  return (
    <div className={styles.page}>
      <AppBackground variant="full" />
      <GlassNavBar
        brand="DatingApp"
        actions={<GlassButton variant="secondary">Tải ứng dụng</GlassButton>}
      />
      <main className={styles.main}>
        <GlassCard variant="regular" className={styles.hero}>
          <p className={styles.kicker}>Glass iOS preview</p>
          <h1 className={styles.title}>
            Trải nghiệm hẹn hò tinh tế, kính mờ hiện đại.
          </h1>
          <p className={styles.description}>
            Landing page template dùng CSS thuần, CSS Modules và design tokens
            glass dùng chung với mobile.
          </p>
          <div className={styles.actions}>
            <GlassButton variant="primary">Tải ứng dụng</GlassButton>
            <GlassButton variant="ghost">Tìm hiểu thêm</GlassButton>
          </div>
        </GlassCard>
        <GlassCard variant="thin" className={styles.demo}>
          <h2 className={styles.demoTitle}>Thành phần kính mờ</h2>
          <p className={styles.demoNote}>
            Bề mặt thin/regular/thick lấy từ design/tokens.json; có fallback
            surface đặc khi giảm trong suốt.
          </p>
          <GlassTextField
            label="Email"
            type="email"
            placeholder="ban@example.com"
          />
        </GlassCard>
      </main>
    </div>
  );
}
