import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'login_page.dart';
import 'register_page.dart';

// pagina inicial

class InicialPage extends StatelessWidget {
  const InicialPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFf9f7ef), //cor de fundo creme claro
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),

              //logo da aplicação
              Center(
                child: Image.asset(
                  'assets/imagens/micdrop_logo.png',
                  width: 400,
                  fit: BoxFit.contain,
                ),
              ),

              //texto de boas vindas
              Center(
                child: Column(
                  children: [
                    Text(
                      'Bem-vindo ao MicDrop',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: Colors.deepOrangeAccent,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      'O palco digital do freestyle.\n'
                      'Descobre. Segue. Participa.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: 18,),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 60),

              //texto de seleção de perfil
              Text(
                'Selecione o seu perfil:',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 20
                ),
              ),

              const SizedBox(height: 32),

              // cartões de perfil (utilizador e comunidade))
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Flexible(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const RegisterPage(),
                          ),
                        );
                      },
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/imagens/utilizador_logo.png',
                            width: 150,
                            height: 150,
                            fit: BoxFit.cover,
                          ),
                          const SizedBox(height: 24),
                          const Text(
                            "Utilizador",
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Flexible(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const RegisterPage(),
                          ),
                        );
                      },
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/imagens/comunidade_logo.png',
                            width: 150,
                            height: 150,
                            fit: BoxFit.cover,

                          ),

                          const SizedBox(height: 24),
                          const Text(
                            "Comunidade",
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 70),

              Center(
                child: GestureDetector(
                  onTap: () {
                     Navigator.push(
                       context,
                       MaterialPageRoute(builder: (_) => const LoginPage()),
                     );
                  },
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Já tem conta? Inicie sessão',
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),


              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}