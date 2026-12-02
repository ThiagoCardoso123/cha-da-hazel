# Guia do dia: operar o Chá da Hazel

## Antes dos convidados chegarem

1. **No celular**, abra `seusite/admin` e entre com e-mail e senha. Vale adicionar à tela inicial.
2. Aba **TV → Ligar a TV → Copiar link**. Envie o link para o computador ligado à TV (por e-mail ou mensagem para você mesmo) e abra no Chrome ou Edge.
3. Na TV, clique em **Entrar em tela cheia** (ou tecla **F**). O aviso some sozinho; mexer o mouse traz o botão de volta.
4. No computador, desative suspensão e proteção de tela. O site pede ao navegador para manter a tela ligada, mas não controla a energia nem as configurações da TV.
5. A TV não mostra QR Code: os convidados entram pelo QR Code do convite ou pelo link em **TV → Código do evento → Link dos convidados**. Teste com um celular: entre, mande um recado e veja o girassol nascer na TV.

## Durante a festa (tudo pelo celular)

**Recados e fotos vão direto para a TV, sem aprovação.** Se algo sair errado, abra a aba **Conteúdo**, toque em **Retirar da TV** e peça para a pessoa enviar de novo. Para voltar a aprovar antes de exibir, ligue em **Evento → Aprovação antes da TV**.

| Quero… | Onde |
|---|---|
| Tirar da TV um recado ou foto | aba **Conteúdo → Enviados → Retirar da TV** |
| Aprovar ou recusar (só com a aprovação ligada) | aba **Conteúdo** (o número vermelho mostra a fila) |
| Trocar o que a TV mostra | aba **TV** |
| Mudar o tempo de cada recado ou foto | aba **TV → Tempo de exibição** |
| Fazer uma pergunta | aba **Quiz → Colocar no ar** (a TV vai para o quiz sozinha) |
| Sortear o bingo | aba **TV → Hora do bingo → Sortear próxima palavra** |
| Pausar uma atividade | aba **Evento → Atividades** |

### Roteiro do quiz

1. **Colocar no ar**: a pergunta aparece na TV e nos celulares, com a mesma contagem regressiva.
2. O tempo acaba sozinho, ou toque em **Encerrar agora**.
3. **Revelar resposta e resultado** (quiz) ou **Mostrar resultado** (enquete). Antes disso ninguém vê resposta nem placar.
4. **Tirar da tela** e volte a TV para o **Jardim ao vivo**, ou coloque a próxima pergunta.

No painel, cada pergunta que já foi ao ar fica esmaecida, com o selo **Já foi ao ar**, e o botão passa a pedir confirmação antes de repetir. As que faltam continuam em destaque. Para recomeçar do zero, use **Limpar histórico** ao lado do contador: ele apaga as rodadas, os votos e os resultados já feitos, e mantém as perguntas.

### Hora do bingo

1. Aba **TV → Hora do bingo**. A TV mostra "Cartelas na mão" até sair a primeira palavra.
2. **Sortear próxima palavra**: a palavra aparece grande na TV e as anteriores ficam listadas embaixo. São 54 palavras e nenhuma se repete.
3. **Desfazer última** devolve a palavra ao saco (toque sem querer). **Recomeçar** zera o sorteio para uma nova partida.

O bingo é jogado com cartelas de papel: o site só sorteia e mostra as palavras. Para trocar a lista, edite a tabela `bingo_words` no Supabase.

Lembre: as perguntas sugeridas começam como enquete. Para valer como quiz, edite e marque a resposta certa antes da festa.

### Bom saber

- Cada pessoa ganha **um** girassol, no primeiro recado aprovado. Recados seguintes aparecem em cartão, sem flor nova.
- Se chegarem muitos recados de uma vez, a TV mostra em cartão os mais recentes e passa mais rápido; os outros entram no rodízio normal.
- Com mais de 21 girassóis, o jardim vira páginas que se alternam.
- Dois celulares podem aprovar ao mesmo tempo sem conflito.

## Se algo sair do esperado

| Sintoma | O que fazer |
|---|---|
| TV mostra “Reconectando” | Ela continua de onde parou e se atualiza ao voltar. Se demorar, recarregue a página (F5): a sessão e o jardim são mantidos. |
| TV pede a chave de novo | Abra outra vez o link de **TV → Ligar a TV**. |
| Convidado vê “Muita gente entrando ao mesmo tempo” | É o limite de logins anônimos por IP (README, passo 1.3). Na hora, peça para usar dados móveis em vez do Wi-Fi. |
| Convidado sem câmera de QR | Mandar o link dos convidados, ou ditar o endereço e o código do evento. |
| Internet do local caiu | Os textos digitados ficam guardados no celular; é só tentar de novo quando voltar. Nada é confirmado antes da resposta do servidor. |
| Link da TV vazou | **TV → Trocar a chave da TV**. |

## No fim

1. Aba **Evento → Encerrar o evento**. Bloqueia novos envios, não apaga nada e leva a TV para o encerramento. Dá para reabrir.
2. **Guardar as lembranças**: baixe recados, palpites e fotos (de preferência no Wi-Fi de casa).
3. Opcional: **Liberar para quem participou** deixa cada convidado rever, no próprio celular, os recados e fotos aprovados. Só acontece se vocês decidirem, e pode ser fechado depois.
