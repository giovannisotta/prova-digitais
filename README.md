# Prova, questão 1

Quatro máquinas de estados (`sm1` a `sm4`), cada uma com seu clock, geram números de 4 bits.
O circuito soma os quatro e mostra o total nos displays.

- `PB0`: reset
- `PB1`: pausa e continua; pausado, o total vai para os LEDs em um registrador de deslocamento
- Também para por um instante quando os 4 bits baixos da soma são `0100`

Abrir `prova.qpf`. O topo é `ex1.bdf`. A questão 2 fica na branch `q2`.
