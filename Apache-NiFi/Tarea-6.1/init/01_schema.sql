CREATE TABLE IF NOT EXISTS public.lecturas_sensores (
    id            BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sensor_id     VARCHAR(20)   NOT NULL,
    ubicacion     VARCHAR(50)   NOT NULL,
    temperatura   NUMERIC(5,2)  NOT NULL,
    humedad       INTEGER       NOT NULL,
    fecha_lectura TIMESTAMP     NOT NULL,
    insertado_en  TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP
);
