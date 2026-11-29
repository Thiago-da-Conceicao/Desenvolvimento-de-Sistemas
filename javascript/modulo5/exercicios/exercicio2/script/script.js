const elMult = document.getElementById("multiplicador");
const elResposta = document.getElementById("seltab");

function tabuada() {
  if (elMult.value.length == "") {
    window.alert("[ERRO] Digite um número");
  } else {
    let numero = Number(elMult.value);
    let i = 1;

    elResposta.innerHTML = ''
    
    while (i <= 10) {  
      let item = document.createElement("option");
      item.text = `${numero} x ${i} = ${numero * i}`;
      elResposta.appendChild(item);
      i++;
    }
  }
}
