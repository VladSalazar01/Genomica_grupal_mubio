

### 2. Crear tabla GEN
### Representa la entidad principal del modelo E-R: Gen
CREATE TABLE Gen (
    id_gen INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT NOT NULL,
    cromosoma VARCHAR(10),
    posicion INT CHECK (posicion > 0)
);

### 3. Crear tabla SECUENCIA
### Representa la entidad Secuencia, relacionada con Gen (1:N)
CREATE TABLE Secuencia (
    id_secuencia INT AUTO_INCREMENT PRIMARY KEY,
    id_gen INT,
    tipo VARCHAR(50),
    posicion_relativa INT NOT NULL CHECK (posicion_relativa > 0),
    cadena_DNA VARCHAR(1000) CHECK (CHAR_LENGTH(cadena_DNA) BETWEEN 10 AND 1000),
    FOREIGN KEY (id_gen) REFERENCES Gen(id_gen)
);

### 4. Crear tabla VARIANTE
### Representa la entidad Variante, relacionada con Secuencia (1:N)
CREATE TABLE Variante (
    id_variante INT AUTO_INCREMENT PRIMARY KEY,
    id_secuencia INT,
    tipo VARCHAR(50),
    posicion_relativa INT NOT NULL CHECK (posicion_relativa > 0),
    alelo_ref VARCHAR(10) DEFAULT '-',
    alelo_mutado VARCHAR(10) DEFAULT '-',
    FOREIGN KEY (id_secuencia) REFERENCES Secuencia(id_secuencia)
);

### 5. Crear tabla ANOTACION
### Representa la entidad Anotación, relacionada con Gen (1:N)
CREATE TABLE Anotacion (
    id_anotacion INT AUTO_INCREMENT PRIMARY KEY,
    id_gen INT,
    tipo VARCHAR(50),
    descripcion TEXT,
    FOREIGN KEY (id_gen) REFERENCES Gen(id_gen)
);

### 6. Crear tabla ESTUDIO
### Representa la entidad Estudio, con formato de referencia validado
CREATE TABLE Estudio (
    id_estudio INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(200),
    fecha_publicacion DATE,
    referencia VARCHAR(8) CHECK (referencia REGEXP '^[a-zA-Z]{4}/[0-9]{3}$')
);

### 7. Crear tabla intermedia ESTUDIO_GEN
### Relación N:M entre Estudio y Gen
CREATE TABLE Estudio_Gen (
    id_estudio INT,
    id_gen INT,
    PRIMARY KEY (id_estudio, id_gen),
    FOREIGN KEY (id_estudio) REFERENCES Estudio(id_estudio),
    FOREIGN KEY (id_gen) REFERENCES Gen(id_gen)
);

### 8. Crear tabla intermedia ESTUDIO_VARIANTE
### Relación N:M entre Estudio y Variante
CREATE TABLE Estudio_Variante (
    id_estudio INT,
    id_variante INT,
    PRIMARY KEY (id_estudio, id_variante),
    FOREIGN KEY (id_estudio) REFERENCES Estudio(id_estudio),
    FOREIGN KEY (id_variante) REFERENCES Variante(id_variante)
);

### 9. Insertar datos válidos
### Estos datos cumplen con todas las restricciones del modelo
INSERT INTO Gen (nombre, descripcion, cromosoma, posicion)
VALUES ('BRCA2', 'Gen implicado en la reparación del ADN y asociado a predisposición al cáncer', '13', 32936732);

INSERT INTO Secuencia (id_gen, tipo, posicion_relativa, cadena_DNA)
VALUES (1, 'exon', 1, 'ATGCGTACGTAGCTAGCTAGCGTACGTAGCTAGCTAG');

INSERT INTO Variante (id_secuencia, tipo, posicion_relativa, alelo_ref, alelo_mutado)
VALUES (1, 'SNP', 5, 'G', 'T');

INSERT INTO Anotacion (id_gen, tipo, descripcion)
VALUES (1, 'clínica', 'Mutaciones en BRCA2 están asociadas a riesgo elevado de cáncer de mama y ovario');

INSERT INTO Estudio (titulo, fecha_publicacion, referencia)
VALUES ('Estudio sobre BRCA2 y su implicación clínica', '2021-08-22', 'brca/002');

INSERT INTO Estudio_Gen (id_estudio, id_gen)
VALUES (1, 1);

INSERT INTO Estudio_Variante (id_estudio, id_variante)
VALUES (1, 1);

### 10. Insertar datos inválidos para probar restricciones
### Estos ejemplos deben fallar si las restricciones están bien aplicadas

### Cadena de ADN demasiado corta
INSERT INTO Secuencia (id_gen, tipo, posicion_relativa, cadena_DNA)
VALUES (1, 'intron', 2, 'ATGCGTACGTAGCTAGCTAG');


### Referencia con formato incorrecto
INSERT INTO Estudio (titulo, fecha_publicacion, referencia)
VALUES ('Estudio corregido', '2023-01-01', 'abcd/123');


### Posición negativa en variante
INSERT INTO Variante (id_secuencia, tipo, posicion_relativa, alelo_ref, alelo_mutado)
VALUES (1, 'inserción', 3, 'T', 'TT');

