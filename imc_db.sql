-- 1) Crear tabla pacientes
CREATE TABLE pacientes (
    cc VARCHAR(20) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    edad INT NOT NULL,
    peso NUMERIC(6,2) NOT NULL,
    altura NUMERIC(4,2) NOT NULL,
    genero VARCHAR(20) NOT NULL,
    imc NUMERIC(5,2),
    clasificacion VARCHAR(20),
    creado_en TIMESTAMP DEFAULT now()
);

-- 2) Función para calcular IMC
CREATE OR REPLACE FUNCTION calcular_imc()
RETURNS TRIGGER AS $$
BEGIN
    -- Validaciones
    IF NEW.altura <= 0 OR NEW.peso <= 0 THEN
        RAISE EXCEPTION 'Peso y altura deben ser mayores que 0';
    END IF;

    -- Cálculo de IMC
    NEW.imc := ROUND((NEW.peso / (NEW.altura * NEW.altura))::numeric, 2);

    -- Clasificación
    IF NEW.imc < 18.5 THEN
        NEW.clasificacion := 'Bajo peso';
    ELSIF NEW.imc >= 18.5 AND NEW.imc < 25 THEN
        NEW.clasificacion := 'Normal';
    ELSIF NEW.imc >= 25 AND NEW.imc < 30 THEN
        NEW.clasificacion := 'Sobrepeso';
    ELSE
        NEW.clasificacion := 'Obesidad';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 3) Trigger
CREATE TRIGGER trigger_calcular_imc
BEFORE INSERT OR UPDATE ON pacientes
FOR EACH ROW
EXECUTE FUNCTION calcular_imc();

select * from pacientes;