const elInicio = document.getElementById("inicio");
const elFim = document.getElementById("fim");
const elPasso = document.getElementById("passo");
const elResposta = document.getElementById("resposta");

function contador() {
  let inicio = Number(elInicio.value);
  let fim = Number(elFim.value);
  let passo = Number(elPasso.value);

  if (inicio == 0 || fim == 0 || passo == 0) {
    window.alert("[ERRO] Faltam dados!");
  } else {
    elResposta.innerHTML = "<strong>Contando:</strong> ";
    if (passo < 0) {
      window.alert("Passo Invalido! Considerando passo = 1.");
      passo = 1;
    }
    if (inicio < fim) {
      for (let i = inicio; i <= fim; i += passo) {
        elResposta.innerHTML += `${i} `;
      }
    } else {
      for (let i = inicio; i >= fim; i -= passo) {
        elResposta.innerHTML += `${i} `;
      }
    }
  }
}
