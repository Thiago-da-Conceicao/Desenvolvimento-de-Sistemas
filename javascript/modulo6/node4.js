function fatorial(n) {
  let fat = 1;

  for (let i = n; i > 1; i--) {
    fat *= i;
  }
  return fat;
}

let valor = fatorial(5);
console.log(`O valor é ${valor}`);

// Recursividade

// function fatorial(n) {
//   if (n == 1) {
//     return 1;
//   } else {
//     return n * fatorial(n - 1);
//   }
// }

// let valor = fatorial(5);
// console.log(`O valor é ${valor}`);
