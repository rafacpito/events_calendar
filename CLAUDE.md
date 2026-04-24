# Sistema de Agenda com Prioridade Cíclica

## Objetivo

Criar um sistema de agenda onde múltiplos usuários participam de decisões (ex: escolher um rolê), respeitando uma ordem de prioridade cíclica.

---

## Usuários

Cada usuário possui:

- `name`

---

## Conceito central

A prioridade inicial não é persistida como regra ativa.

Ela serve apenas para definir a ordem inicial.  
Após isso, o sistema passa a operar com uma fila dinâmica.

---

## Regra básica de funcionamento

- Os usuários são organizados em uma fila
- A fila é cíclica (loop infinito)
- Sempre o primeiro da fila é o próximo a escolher
- Após escolher, o usuário vai para o final da fila

### Exemplo inicial:

João → Maria → Pedro

Execução:

João → Maria → Pedro → João → ...

---

## Estado do sistema

O sistema deve manter:

- A ordem atual da fila (dinâmica)
- O usuário da vez (posição 0)

---

## Regra de "troca" (override de vez)

É permitido que um usuário escolha fora da sua vez.

### Regras:

1. Qualquer usuário pode escolher fora da vez
2. Múltiplos usuários podem usar essa funcionalidade dentro do mesmo ciclo
3. Ao usar a troca:
   - O usuário é movido para o início da fila
   - Ele realiza a escolha imediatamente
   - Ele recebe uma penalidade: perde sua próxima vez
4. A prioridade base não é alterada

---

## Penalidade (skip)

Quando um usuário usa a troca:

- Ele recebe uma penalidade acumulativa: `skip_count += 1`
- A cada vez que ele chega ao topo da fila:
  - Se `skip_count > 0`:
    - Ele é ignorado
    - `skip_count -= 1`
  - Caso contrário:
    - Ele escolhe normalmente

### Importante:

- Um usuário pode acumular múltiplos skips
- Cada uso de troca adiciona um novo skip
- Todos os skips devem ser consumidos ao longo das próximas rodadas
- Múltiplos usuários podem ter skips simultaneamente

---

## Adição de novos usuários

- Um novo usuário pode ser adicionado a qualquer momento
- Ele entra sempre no final da fila atual
- Não interfere no turno atual
- Participa normalmente a partir das próximas rotações

---

## Exemplo completo

### Estado inicial:

João → Maria → Pedro → Ana

### Rodadas:

1. João escolhe  
2. Maria escolhe  

### Situação:

- Pedro não quer escolher  
- João usa troca  
- João usa troca novamente  

### Execução:

3. João escolhe (override → skip_count = 1)  
4. João escolhe (override → skip_count = 2)  

### Próximos turnos:

5. Pedro escolhe  
6. Ana escolhe  
7. João → skip (skip_count = 1)  
8. Maria escolhe  
9. Pedro escolhe  
10. Ana escolhe  
11. João → skip (skip_count = 0)  
12. Maria escolhe  
13. Pedro escolhe
14. Ana escolhe
15. João volta ao ciclo normalmente  

---

## Observação final

Esse modelo garante:

- Ordem justa e previsível
- Flexibilidade para exceções (troca)
- Suporte a múltiplas penalidades acumuladas