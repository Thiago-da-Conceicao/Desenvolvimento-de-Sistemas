// Array (vetor)
// índice [0, 1, 2, 3, 4] = Sempre começando pelo 0
let num = [8, 7, 6, 5, 4]; // valores

// Acrescentar mais um espaço (Manual)
num[5] = 3;

// Acrescentar mais um espaço (Automático)
num.push(2, 1, 0);

// num.sort() // Odena do menor para o maior
 
console.log(`${num}`);
console.log(`Nosso vetor tem ${num.length} posições`);
console.log(`O valor do vetor na posição 1 = ${num[1]}`);
let posição = num.indexOf(8) // Procura o índece onde o valor está
console.log(`o 8 está na posição ${posição}`)

// Método 1
/*
for (let i = 0; i < num.length; i++) {
  console.log(`Posição ${i} recebe ${num[i]}`);
}
*/

// método 2

for (let i in num) {
  console.log(`Posição ${i} recebe ${num[i]}`);
}
