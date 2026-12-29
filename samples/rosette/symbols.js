// Small marks, nested calls and escaped characters
const readings = [
  { id: "A.01", value: 42, active: true },
  { id: "B.02", value: 17, active: false },
];

function report(stars, limit = 20) {
  const lines = stars
    .filter(s => s?.active && s.value >= limit)
    .map(({ id, value }) => id + "\t" + value);
  return lines.join("\n") || "No matches";
}

const first = readings[0]?.id ?? "unknown";
const stars = [...readings, { id: first, value: 0 }];
console.log(report(stars));

// Compare glyphs at your normal editing size
// 0 O o    1 l I |    5 S    8 B    rn m
// () [] {} <> , . : ; _ ' " ` \ /
// + - * / % = == === != !== < > <= >= =>
// && || ! ?? ?. :: -> ** ...
