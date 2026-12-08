
CREATE TABLE PERGUNTA (
    id_pergunta NUMBER PRIMARY KEY,
    enunciado VARCHAR2(500) NOT NULL,
    tipo_resposta VARCHAR2(50) NOT NULL,
    id_questionario NUMBER NOT NULL,
    FOREIGN KEY (id_questionario)
        REFERENCES QUESTIONARIO(id_questionario)
);

CREATE TABLE ALTERNATIVA (
    id_alternativa NUMBER PRIMARY KEY,
    texto VARCHAR2(255) NOT NULL,
    id_pergunta NUMBER NOT NULL,
    FOREIGN KEY (id_pergunta) REFERENCES PERGUNTA(id_pergunta)
);

CREATE TABLE CODIGO_ANONIMO (
    id_codigo NUMBER PRIMARY KEY,
    hash_codigo VARCHAR2(255) NOT NULL,
    utilizado NUMBER(1) DEFAULT 0 NOT NULL,
    id_questionario NUMBER NOT NULL,
    CHECK (utilizado IN (0, 1)),
    FOREIGN KEY (id_questionario)
        REFERENCES QUESTIONARIO(id_questionario)
);

CREATE TABLE SUBMISSAO (
    id_submissao NUMBER PRIMARY KEY,
    id_questionario NUMBER NOT NULL,
    FOREIGN KEY (id_questionario)
        REFERENCES QUESTIONARIO(id_questionario)
);

CREATE TABLE RESPOSTA (
    id_resposta NUMBER PRIMARY KEY,
    id_submissao NUMBER NOT NULL,
    id_pergunta NUMBER NOT NULL,
    id_alternativa NUMBER NOT NULL,
    FOREIGN KEY (id_submissao)
        REFERENCES SUBMISSAO(id_submissao),
    FOREIGN KEY (id_pergunta)
        REFERENCES PERGUNTA(id_pergunta),
    FOREIGN KEY (id_alternativa)
        REFERENCES ALTERNATIVA(id_alternativa)
);

ALTER TABLE CODIGO_ANONIMO
ADD CONSTRAINT uq_codigo_hash UNIQUE (hash_codigo);
