const express = require("express");
const bodyParser = require("body-parser");
const cors = require("cors");
const { Pool } = require("pg");
const path = require("path");

const app = express();
app.use(cors());
app.use(bodyParser.json());

// Servir archivos estáticos desde la carpeta actual
app.use(express.static(__dirname));

// Conexión a PostgreSQL
const pool = new Pool({
    user: "postgres",         
    host: "localhost",
    database: "imc_db",       
    password: "1121859431MOra.", 
    port: 5432
});

// Ruta para cargar index.html
app.get("/", (req, res) => {
    res.sendFile(path.join(__dirname, "index.html"));
});

// Insertar paciente
app.post("/registrar", async (req, res) => {
    const { cc, nombre, apellido, edad, peso, altura, genero } = req.body;
    try {
        await pool.query(
            "INSERT INTO pacientes (cc, nombre, apellido, edad, peso, altura, genero) VALUES ($1,$2,$3,$4,$5,$6,$7)",
            [cc, nombre, apellido, edad, peso, altura, genero]
        );
        res.send("Paciente registrado con éxito.");
    } catch (error) {
        console.error(error);
        res.status(500).send("Error al registrar paciente.");
    }
});

// Obtener pacientes
app.get("/pacientes", async (req, res) => {
    try {
        const result = await pool.query("SELECT * FROM pacientes ORDER BY creado_en DESC");
        res.json(result.rows);
    } catch (error) {
        console.error(error);
        res.status(500).send("Error al obtener pacientes.");
    }
});

app.listen(3000, () => {
    console.log("Servidor corriendo en http://localhost:3000");
});
