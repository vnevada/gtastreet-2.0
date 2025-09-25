export function parseRGB(
  input: string
): { r: number; g: number; b: number } | null {
  const match = input.match(
    /^rgb\(\s*(\d{1,3})\s*,\s*(\d{1,3})\s*,\s*(\d{1,3})\s*\)$/
  );

  if (!match) return null;

  const [_, r, g, b] = match;
  return {
    r: parseInt(r),
    g: parseInt(g),
    b: parseInt(b),
  };
}

export function rgbToString(rgb: { r: number; g: number; b: number }): string {
  return `rgb(${rgb.r}, ${rgb.g}, ${rgb.b})`;
}
