// Sinh CSS custom properties cho web và Dart constants cho mobile từ design/tokens.json.
// Chạy: node design/build-tokens.mjs
// Không thêm dependency ngoài; file sinh ra được commit và không sửa tay.

import { readFileSync, writeFileSync, mkdirSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const scriptDir = dirname(fileURLToPath(import.meta.url));
const rootDir = dirname(scriptDir);
const tokensPath = join(scriptDir, "tokens.json");
const tokens = JSON.parse(readFileSync(tokensPath, "utf8"));

const cssOut = join(rootDir, "web", "src", "styles", "tokens.css");
const dartOut = join(rootDir, "mobile", "lib", "design", "tokens.dart");

const HEADER =
  "GENERATED FILE - DO NOT EDIT.\nSource: design/tokens.json\nRun: node design/build-tokens.mjs";

function kebab(name) {
  return name
    .replace(/([a-z0-9])([A-Z])/g, "$1-$2")
    .replace(/([A-Z])([A-Z][a-z])/g, "$1-$2")
    .toLowerCase();
}

function cssValue(value) {
  if (typeof value === "number") return `${value}px`;
  return String(value);
}

function hexToArgb(hex) {
  const raw = hex.trim().replace(/^#/, "");
  if (!/^(?:[0-9a-fA-F]{3}|[0-9a-fA-F]{6})$/.test(raw)) {
    throw new Error(`Unsupported color format: ${hex}`);
  }
  const full =
    raw.length === 3
      ? raw
          .split("")
          .map((c) => c + c)
          .join("")
      : raw;
  return `FF${full.toUpperCase()}`;
}

function cssColorToArgb(color) {
  const value = color.trim();
  if (value.startsWith("#")) return hexToArgb(value);
  const match = value.match(
    /^rgba?\(\s*([\d.]+)\s*,\s*([\d.]+)\s*,\s*([\d.]+)(?:\s*,\s*([\d.]+))?\s*\)$/
  );
  if (!match) throw new Error(`Unsupported color format: ${color}`);
  const [r, g, b] = match.slice(1, 4).map((v) => Math.round(Number(v)));
  const a = match[4] === undefined ? 1 : Number(match[4]);
  const alpha = Math.round(a * 255)
    .toString(16)
    .padStart(2, "0")
    .toUpperCase();
  const channel = (n) => n.toString(16).padStart(2, "0").toUpperCase();
  return `${alpha}${channel(r)}${channel(g)}${channel(b)}`;
}

function dartColor(color) {
  return `Color(0x${cssColorToArgb(color)})`;
}

function dartDouble(value) {
  const number = Number(value);
  return Number.isInteger(number) ? `${number}.0` : String(number);
}

function dartString(value) {
  return `'${String(value).replace(/\\/g, "\\\\").replace(/'/g, "\\'").replace(/\$/g, "\\$")}'`;
}

function dartWeight(value) {
  const number = Number(value);
  if (number >= 100 && number <= 900 && number % 100 === 0) {
    return `FontWeight.w${number}`;
  }
  throw new Error(`Unsupported font weight: ${value}`);
}

function buildCss() {
  const lines = [`/* ${HEADER.replace(/\n/g, "\n * ")} */`, "", ":root {"];

  lines.push("  /* Color palette */");
  for (const [group, shades] of Object.entries(tokens.color.palette)) {
    for (const [shade, value] of Object.entries(shades)) {
      lines.push(`  --color-${kebab(group)}-${kebab(shade)}: ${value};`);
    }
  }

  lines.push("", "  /* Color semantic (light theme) */");
  for (const [name, value] of Object.entries(tokens.color.semantic)) {
    lines.push(`  --color-${kebab(name)}: ${value};`);
  }

  lines.push("", "  /* Spacing */");
  for (const [name, value] of Object.entries(tokens.space)) {
    lines.push(`  --space-${kebab(name)}: ${cssValue(value)};`);
  }

  lines.push("", "  /* Typography */");
  for (const [name, value] of Object.entries(tokens.font.family)) {
    lines.push(`  --font-family-${kebab(name)}: ${value};`);
  }
  for (const [name, value] of Object.entries(tokens.font.size)) {
    lines.push(`  --font-size-${kebab(name)}: ${cssValue(value)};`);
  }
  for (const [name, value] of Object.entries(tokens.font.weight)) {
    lines.push(`  --font-weight-${kebab(name)}: ${value};`);
  }
  for (const [name, value] of Object.entries(tokens.font.lineHeight)) {
    lines.push(`  --font-line-height-${kebab(name)}: ${value};`);
  }

  for (const [name, value] of Object.entries(tokens.font.tracking)) {
    lines.push(`  --font-tracking-${kebab(name)}: ${value}em;`);
  }

  lines.push("", "  /* Radius */");
  for (const [name, value] of Object.entries(tokens.radius)) {
    lines.push(`  --radius-${kebab(name)}: ${cssValue(value)};`);
  }

  lines.push("", "  /* Shadow */");
  for (const [name, shadow] of Object.entries(tokens.shadow)) {
    const value = `${shadow.x}px ${shadow.y}px ${shadow.blur}px ${shadow.spread}px ${shadow.color}`;
    lines.push(`  --shadow-${kebab(name)}: ${value};`);
  }

  lines.push("", "  /* Glass (iOS-style frosted surfaces) */");
  for (const [name, glass] of Object.entries(tokens.glass)) {
    const prefix = `--glass-${kebab(name)}`;
    lines.push(`  ${prefix}-blur: ${glass.blur}px;`);
    lines.push(`  ${prefix}-saturate: ${Math.round(glass.saturate * 100)}%;`);
    lines.push(`  ${prefix}-fill: ${glass.fill};`);
    lines.push(`  ${prefix}-border: ${glass.border};`);
    lines.push(`  ${prefix}-highlight: ${glass.highlight};`);
    lines.push(`  ${prefix}-shadow: var(--shadow-${kebab(glass.shadow)});`);
  }

  lines.push("", "  /* Motion */");
  for (const [name, value] of Object.entries(tokens.motion.duration)) {
    lines.push(`  --motion-duration-${kebab(name)}: ${value}ms;`);
  }
  for (const [name, value] of Object.entries(tokens.motion.easing)) {
    lines.push(`  --motion-easing-${kebab(name)}: ${value};`);
  }

  lines.push("}", "");
  return lines.join("\n");
}

function buildDart() {
  const lines = [
    `// ${HEADER.replace(/\n/g, "\n// ")}`,
    "",
    "import 'package:material_ui/material_ui.dart';",
    "",
    "abstract final class AppColors {",
    "  // Palette",
  ];

  for (const [group, shades] of Object.entries(tokens.color.palette)) {
    for (const [shade, value] of Object.entries(shades)) {
      lines.push(
        `  static const Color ${group}${shade.replace(/[^a-zA-Z0-9]/g, "")} = ${dartColor(value)};`
      );
    }
  }

  lines.push("", "  // Semantic (light theme)");
  for (const [name, value] of Object.entries(tokens.color.semantic)) {
    lines.push(`  static const Color ${name} = ${dartColor(value)};`);
  }
  lines.push("}", "");

  lines.push("abstract final class AppSpacing {");
  for (const [name, value] of Object.entries(tokens.space)) {
    lines.push(`  static const double ${name} = ${dartDouble(value)};`);
  }
  lines.push("}", "");

  lines.push("abstract final class AppRadius {");
  for (const [name, value] of Object.entries(tokens.radius)) {
    lines.push(`  static const double ${name} = ${dartDouble(value)};`);
  }
  lines.push("}", "");

  lines.push("abstract final class AppTypography {");
  // Family của web dùng CSS variables; Flutter chỉ nhận family cho mobile.
  lines.push(`  static const String fontFamily = ${dartString(tokens.font.family.mobile)};`);
  for (const [name, value] of Object.entries(tokens.font.size)) {
    lines.push(`  static const double size${name[0].toUpperCase()}${name.slice(1)} = ${dartDouble(value)};`);
  }
  for (const [name, value] of Object.entries(tokens.font.weight)) {
    lines.push(`  static const FontWeight ${name} = ${dartWeight(value)};`);
  }
  for (const [name, value] of Object.entries(tokens.font.lineHeight)) {
    lines.push(
      `  static const double lineHeight${name[0].toUpperCase()}${name.slice(1)} = ${dartDouble(value)};`
    );
  }
  for (const [name, value] of Object.entries(tokens.font.tracking)) {
    lines.push(
      `  static const double tracking${name[0].toUpperCase()}${name.slice(1)} = ${dartDouble(value)};`
    );
  }
  lines.push("}", "");

  lines.push("abstract final class AppShadows {");
  for (const [name, shadow] of Object.entries(tokens.shadow)) {
    lines.push(`  static const List<BoxShadow> ${name} = <BoxShadow>[`);
    lines.push(
      `    BoxShadow(offset: Offset(${dartDouble(shadow.x).replace(".0", "")}, ${dartDouble(shadow.y).replace(".0", "")}), blurRadius: ${dartDouble(shadow.blur)}, spreadRadius: ${dartDouble(shadow.spread)}, color: ${dartColor(shadow.color)}),`
    );
    lines.push("  ];");
  }
  lines.push("}", "");

  lines.push("abstract final class AppGlass {");
  for (const [name, glass] of Object.entries(tokens.glass)) {
    lines.push(`  static const double ${name}Blur = ${dartDouble(glass.blur)};`);
    lines.push(`  static const double ${name}Saturate = ${dartDouble(glass.saturate)};`);
    lines.push(`  static const Color ${name}Fill = ${dartColor(glass.fill)};`);
    lines.push(`  static const Color ${name}Border = ${dartColor(glass.border)};`);
    lines.push(`  static const Color ${name}Highlight = ${dartColor(glass.highlight)};`);
    lines.push(`  static const List<BoxShadow> ${name}Shadow = AppShadows.${glass.shadow};`);
    if (name !== Object.keys(tokens.glass).at(-1)) lines.push("");
  }
  lines.push("}", "");

  lines.push("abstract final class AppMotion {");
  for (const [name, value] of Object.entries(tokens.motion.duration)) {
    lines.push(`  static const Duration ${name} = Duration(milliseconds: ${value});`);
  }
  for (const [name, value] of Object.entries(tokens.motion.easing)) {
    const match = value.match(
      /^cubic-bezier\(\s*([\d.-]+)\s*,\s*([\d.-]+)\s*,\s*([\d.-]+)\s*,\s*([\d.-]+)\s*\)$/
    );
    if (!match) throw new Error(`Unsupported easing format: ${value}`);
    lines.push(
      `  static const Curve ${name} = Cubic(${match.slice(1).map(dartDouble).join(", ")});`
    );
  }
  lines.push("}", "");

  return lines.join("\n");
}

mkdirSync(dirname(cssOut), { recursive: true });
mkdirSync(dirname(dartOut), { recursive: true });
writeFileSync(cssOut, buildCss(), "utf8");
writeFileSync(dartOut, buildDart(), "utf8");
console.log(`Wrote ${cssOut}`);
console.log(`Wrote ${dartOut}`);
