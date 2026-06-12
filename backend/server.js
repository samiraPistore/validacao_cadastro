import express from "express";
import cors from "cors";
import fs from "fs";
import { randomUUID } from "crypto";
// 1. ADICIONADO OS IMPORTS QUE FALTAVAM
import bcrypt from "bcrypt";
import jwt from "jsonwebtoken";

const app = express();
app.use(cors());
app.use(express.json());

const db_file = "./data.json";

function readData() {
  const data = fs.readFileSync(db_file);
  return JSON.parse(data);
}

function saveData(data) {
  fs.writeFileSync(db_file, JSON.stringify(data, null, 2)); 
}

app.get('/users', (req, res) => {
    const data = readData();
    res.json(data.users);
});

app.post('/users', async (req, res) =>  {
    const data = readData();
    
    // LOG DE CADASTRO: Mostra o que veio do Flutter
    console.log("=== CADASTRO RECEBIDO ===");
    console.log(req.body); 

    const new_user = {
        id: randomUUID(),
        nome: req.body.nome,
        cidade: req.body.cidade,
        curso: req.body.curso,
        email: req.body.email,
        senha: await bcrypt.hash(req.body.senha || "", 10)
    }
    data.users.push(new_user);
    saveData(data);
    res.status(201).json(new_user);
});

app.post('/login', async (req, res) => {
    const data = readData(); 

    // LOG DE LOGIN: Mostra o que veio do Flutter
    console.log("=== LOGIN RECEBIDO ===");
    console.log(req.body); 

    const usuario = data.users.find(user => user.email === req.body.email);
    if (!usuario) {
        console.log("Resultado: Usuário não encontrado no arquivo JSON");
        return res.status(400).json({ message: "E-mail ou senha inválidos." });
    }

    const senhaCorreta = await bcrypt.compare(req.body.senha || "", usuario.senha);
    if (!senhaCorreta) {
        console.log("Resultado: Bcrypt recusou a senha.");
        return res.status(400).json({ message: "E-mail ou senha inválidos." });
    }

    const token = jwt.sign({ id: usuario.id }, "sua_chave_secreta", { expiresIn: '1h' });
    console.log("Resultado: Login efetuado, token gerado!");
    res.json({ token });
});
const port = process.env.port || 3040;
app.listen(port, "0.0.0.0", ()=>{
    console.log(`Servidor rodando na porta ${port}`)
});