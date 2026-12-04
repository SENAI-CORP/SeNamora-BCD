CREATE DATABASE IF NOT EXISTS senamora
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;


USE senamora;


-- 1. Usuários (Cadastro, Perfil, Vínculo SENAI e Preferências)
CREATE TABLE usuario (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    data_nascimento DATE NOT NULL,
    genero ENUM('HOMEM', 'MULHER', 'NAO_BINARIO', 'OUTRO') NOT NULL,
    sexualidade VARCHAR(50),
    pronome VARCHAR(30),
    email_senai VARCHAR(255) NOT NULL UNIQUE,
    campus_senai VARCHAR(255) NOT NULL,
    curso_cargo VARCHAR(100),
    bio VARCHAR(255),
    foto_principal VARCHAR(500),
    hobbies VARCHAR(255),
    genero_interesse ENUM('MULHERES', 'HOMENS', 'NAO_BINARIOS', 'OUTROS', 'TODOS') NOT NULL,
    mostrar_perfil BOOLEAN DEFAULT TRUE,
    foco_campus_senai BOOLEAN DEFAULT TRUE,
    modo_incognito BOOLEAN DEFAULT FALSE,


    -- Vínculo SENAI Verificado
    ra_matricula VARCHAR(50),
    validade_vinculo VARCHAR(50),


    -- Preferências de Notificação
    notif_novos_matches BOOLEAN DEFAULT TRUE,
    notif_novas_mensagens BOOLEAN DEFAULT TRUE,
    notif_curtidas_recebidas BOOLEAN DEFAULT TRUE,
    notif_super_likes BOOLEAN DEFAULT TRUE,
    notif_eventos_campus BOOLEAN DEFAULT TRUE,
    notif_novidades_gold BOOLEAN DEFAULT FALSE,
    notif_push_celular BOOLEAN DEFAULT TRUE,
    notif_resumo_email BOOLEAN DEFAULT FALSE
);


-- 2. Interações (Likes, Dislikes, Super Likes e Matches)
CREATE TABLE interacao (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    usuario_origem_id BIGINT NOT NULL,
    usuario_destino_id BIGINT NOT NULL,
    tipo ENUM('LIKE', 'DISLIKE', 'SUPERLIKE') NOT NULL,
    deu_match BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_interacao_origem FOREIGN KEY (usuario_origem_id) REFERENCES usuario(id) ON DELETE CASCADE,
    CONSTRAINT fk_interacao_destino FOREIGN KEY (usuario_destino_id) REFERENCES usuario(id) ON DELETE CASCADE
);


-- 3. Mensagens (Chat entre usuários)
CREATE TABLE mensagem (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    remetente_id BIGINT NOT NULL,
    destinatario_id BIGINT NOT NULL,
    texto VARCHAR(500) NOT NULL,
    imagem_url VARCHAR(500),
    curtida BOOLEAN DEFAULT FALSE,
    data_envio DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_mensagem_remetente FOREIGN KEY (remetente_id) REFERENCES usuario(id) ON DELETE CASCADE,
    CONSTRAINT fk_mensagem_destinatario FOREIGN KEY (destinatario_id) REFERENCES usuario(id) ON DELETE CASCADE
);


-- 4. Bloqueios (Contatos ou e-mails bloqueados)
CREATE TABLE bloqueio (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    usuario_origem_id BIGINT NOT NULL,
    contato_bloqueado VARCHAR(255) NOT NULL,
    CONSTRAINT fk_bloqueio_origem FOREIGN KEY (usuario_origem_id) REFERENCES usuario(id) ON DELETE CASCADE
);