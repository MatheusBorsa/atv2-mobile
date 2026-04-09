import 'package:flutter/material.dart';
import 'confirmation_screen.dart';

class CadastroScreen extends StatefulWidget {
  const CadastroScreen({super.key});

  @override
  State<CadastroScreen> createState() => _CadastroScreenState();
}

class _CadastroScreenState extends State<CadastroScreen> {
  final _nomeController = TextEditingController();
  final _idadeController = TextEditingController();
  final _emailController = TextEditingController();
  
  String? _sexo;
  bool _aceitoTermos = false;

  void _cadastrar() {
    final nome = _nomeController.text.trim();
    final idadeStr = _idadeController.text.trim();
    final email = _emailController.text.trim();

    if (nome.isEmpty) {
      _showError('O nome não pode ser vazio');
      return;
    }

    if (idadeStr.isEmpty) {
      _showError('A idade não pode ser vazia');
      return;
    }

    int? idade;
    try {
      idade = int.parse(idadeStr);
    } catch (e) {
      _showError('A idade deve ser um número válido');
      return;
    }

    if (idade < 18) {
      _showError('A idade deve ser maior ou igual a 18');
      return;
    }

    if (email.isEmpty) {
      _showError('O email não pode ser vazio');
      return;
    }

    if (!email.contains('@') || !email.contains('.')) {
      _showError('O email deve ser válido (conter @ e .)');
      return;
    }

    if (_sexo == null) {
      _showError('Selecione o sexo');
      return;
    }

    if (!_aceitoTermos) {
      _showError('Você deve aceitar os termos de uso');
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ConfirmationScreen(
          nome: nome,
          idade: idade!,
          email: email,
          sexo: _sexo!,
          aceitouTermos: _aceitoTermos,
        ),
      ),
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastro de Usuário'),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF8FAFC), Color(0xFFEFF6FF)],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(
                Icons.person_add_rounded,
                size: 64,
                color: Colors.indigo,
              ),
              const SizedBox(height: 16),
              const Center(
                child: Text(
                  'Crie sua conta',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                    color: Colors.indigo,
                  ),
                ),
              ),
              const Center(
                child: Text(
                  'Preencha seus dados para continuar',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              _buildInputLabel('Nome Completo'),
              TextField(
                controller: _nomeController,
                decoration: const InputDecoration(
                  hintText: 'Como quer ser chamado?',
                  prefixIcon: Icon(Icons.person_outline),
                ),
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 20),
              _buildInputLabel('Sua Idade'),
              TextField(
                controller: _idadeController,
                decoration: const InputDecoration(
                  hintText: 'Ex: 25',
                  prefixIcon: Icon(Icons.calendar_today_outlined),
                ),
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 20),
              _buildInputLabel('E-mail Principal'),
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(
                  hintText: 'exemplo@email.com',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 20),
              _buildInputLabel('Gênero'),
              DropdownButtonFormField<String>(
                value: _sexo,
                elevation: 4,
                iconEnabledColor: Colors.indigo,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.people_outline),
                ),
                items: const [
                  DropdownMenuItem(value: 'Masculino', child: Text('Masculino')),
                  DropdownMenuItem(value: 'Feminino', child: Text('Feminino')),
                  DropdownMenuItem(value: 'Outro', child: Text('Outro')),
                ],
                onChanged: (value) {
                  setState(() {
                    _sexo = value;
                  });
                },
              ),
              const SizedBox(height: 24),
              Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                elevation: 0,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    setState(() {
                      _aceitoTermos = !_aceitoTermos;
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Checkbox(
                          value: _aceitoTermos,
                          activeColor: Colors.indigo,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                          onChanged: (value) {
                            setState(() {
                              _aceitoTermos = value ?? false;
                            });
                          },
                        ),
                        const Expanded(
                          child: Text(
                            'Aceito os termos e condições de uso',
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.black87,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 48),
              ElevatedButton(
                onPressed: _cadastrar,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(64),
                ),
                child: const Text('CADASTRAR AGORA'),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.indigo,
        ),
      ),
    );
  }
}
