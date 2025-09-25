export function truncateText(text: string): string {
  const words = text.split(" ");
  return words.slice(0, 2).join(" ");
}
