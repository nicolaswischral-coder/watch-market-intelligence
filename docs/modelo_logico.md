# Modelo lógico — Watch Market Intelligence

```mermaid
erDiagram
    MARCA ||--o{ RELOGIO : identifica
    RELOGIO ||--o{ ANUNCIO : aparece_em
    MOVIMENTO ||--o{ ANUNCIO : caracteriza
    CONDICAO ||--o{ ANUNCIO : classifica
    MATERIAL ||--o{ ANUNCIO : material_caixa
    MATERIAL ||--o{ ANUNCIO : material_pulseira

    MARCA {
        BIGINT id_marca PK
        VARCHAR nome_marca
    }
    RELOGIO {
        BIGINT id_relogio PK
        BIGINT id_marca FK
        VARCHAR modelo
        VARCHAR referencia
        VARCHAR tamanho
        VARCHAR sexo
    }
    MOVIMENTO {
        BIGINT id_movimento PK
        VARCHAR tipo_movimento
    }
    CONDICAO {
        BIGINT id_condicao PK
        VARCHAR descricao_condicao
    }
    MATERIAL {
        BIGINT id_material PK
        VARCHAR descricao_material
    }
    ANUNCIO {
        BIGINT id_anuncio PK
        BIGINT id_relogio FK
        BIGINT id_movimento FK
        BIGINT id_condicao FK
        BIGINT id_material_caixa FK
        BIGINT id_material_pulseira FK
        NUMERIC preco
        VARCHAR status_preco
        INTEGER ano_producao
    }
```

`ANUNCIO.id_relogio` e as demais chaves estrangeiras podem ficar nulas quando a fonte não informa a característica correspondente. As duas relações com `MATERIAL` representam material da caixa e material da pulseira.
