// Select tonight's targets
const stars = [
  { name: "Vega", mag: 0.03 },
  { name: "Rigel", mag: 0.13 },
  { name: "Polaris", mag: 1.98 },
];

function visible(stars, limit = 2) {
  return stars.filter(
    star => star?.mag <= limit
  );
}

const names = visible(stars)
  .map(star => star.name)
  .sort();

for (const name of names) {
  console.log("> " + name);
}
