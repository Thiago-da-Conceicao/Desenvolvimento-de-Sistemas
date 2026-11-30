const elNumero = document.getElementById('numero')
const elLista = document.getElementById('lista')
const elResposta = document.getElementById('resposta')
let vetor = []

// Verificação para saber se esta entre 1 e 100
function isNumero(n) {
    if (Number(n) >= 1 && Number(n) <= 100) {
        return true
    } else {
        return false
    }
}

// Verificação para saber se já existe o número adicionado
function inLista(n, l){
    if (l.indexOf(Number(n)) != -1){
        return true
    }else{
        return false
    }
}

function adicionar() {
    let numero = Number(elNumero.value)
    let lista = Number(elLista.value)

    // Cria funções para fazer verificações de autenticação
    if (isNumero(numero) && !inLista(numero, vetor)){
        window.alert('Ok')
    }else{
        window.alert('[ERRO]')
    }
}