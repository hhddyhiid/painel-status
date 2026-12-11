# painel

Página de status de um serviço pequeno: mostra há quanto tempo está no ar, a versão,
o uso de memória do processo e uma checagem rápida de conectividade com alguns destinos.

- `GET /` — página
- `GET /health` — usado pelo health check do orquestrador (responde `ok`)
- `GET /status` — os mesmos dados em JSON
- `GET /api/v1/stream` — canal WebSocket usado pelo painel para receber atualizações ao vivo

## Rodando localmente

```
go run .
```

Abre em `http://localhost:8080` (ou na porta definida em `PORT`).

## Deploy

O `Dockerfile` gera um binário estático e a imagem final é `scratch`: sem shell,
sem dependências, alguns MB.

```
docker build -t painel .
docker run -p 8080:8080 painel
```

## Variáveis

| Nome | Padrão | Descrição |
| --- | --- | --- |
| `PORT` | `8080` | porta HTTP |
| `HB_TOKEN` | — | token do coletor de métricas do host (opcional) |
| `HB_ENDPOINT` | — | endereço do coletor (opcional) |
| `DEBUG` | — | se definida, imprime eventos de sessão em stderr |
