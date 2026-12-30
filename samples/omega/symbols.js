// Compare punctuation, operators and escape sequences
const targets = [
  { name: "Vega", magnitude: 0.03 },
  { name: "Rigel", magnitude: 0.13 },
];

function catalogue(stars, limit = 1) {
  const visible = stars
    .filter(star => star?.magnitude <= limit)
    .map(({ name, magnitude }) => name + "\t" + magnitude);
  return visible.join("\n") || "No targets";
}

const title = "Tonight's \"bright stars\"";
const path = "catalogues\\orion.txt";
console.log(title, catalogue(targets));

// 0 O o    1 l I |    5 S    8 B    rn m
// () [] {} <> , . : ; _ ' " ` \ /
// + - * / % = == === != !== < > <= >= =>
// && || ! ?? ?. :: -> ** ...
