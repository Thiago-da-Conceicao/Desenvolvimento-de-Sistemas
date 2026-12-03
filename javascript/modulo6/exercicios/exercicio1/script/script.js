const elNumero = document.getElementById('numero')
const elLista = document.getElementById('lista')
const elResposta = document.getElementById('resposta')
let vetor = []


function limpar() {
    vetor = []
    elLista.innerHTML = ''
    elResposta.innerHTML = ''
    elNumero.value = ''
    elNumero.focus()
}

// Verificação para saber se esta entre 1 e 100
function isNumero(n) {
    if (Number(n) >= 1 && Number(n) <= 100) {
        return true
    } else {
        return false
    }
}

// Verificação para saber se já existe o número adicionado l.indexOf(Number(n)) != -1 significa que o número já existe no vetor, se for diferente de -1 significa que existe
function inLista(n, l) {
    if (l.indexOf(Number(n)) != -1) {
        return true
    } else {
        return false
    }
}

function adicionar() {
    let numero = Number(elNumero.value)

    // Cria funções para fazer verificações (isNumero e inLista)
    if (isNumero(numero) && !inLista(numero, vetor)) {
        let item = document.createElement("option");
        item.text = `O valor adicionado foi: ${numero}`;
        elLista.appendChild(item);
        vetor.push(numero);

    } else {
        window.alert('[ERRO]')
    }

    // Limpa o campo de input e foca no mesmo
    elNumero.value = ''
    elNumero.focus()
}

function finalizar() {
    if (vetor.length == 0) {
        window.alert('[ERRO] Adicione valores antes de finalizar!')
    } else {
        let total = vetor.length
        let maior = vetor[0]
        let menor = vetor[0]
        let soma = 0
        let media = 0

        // Laço de repetição para percorrer o vetor e fazer as operações
        for (let i = 0; i < vetor.length; i++) {
            soma += vetor[i]
            // Verifica se o valor é maior ou menor que o maior e menor valor do vetor
            if (vetor[i] > maior) {
                maior = vetor[i]
            }
            if (vetor[i] < menor) {
                menor = vetor[i]
            }
        }
        media = soma / vetor.length
        elResposta.innerHTML = `
            <p>Total de valores adicionados: ${total}</p>
            <p>Valor maior: ${maior}</p>
            <p>Valor menor: ${menor}</p>
            <p>Soma dos valores: ${soma}</p>
            <p>Média dos valores: ${media.toFixed(2)}</p>
        `
    }

}