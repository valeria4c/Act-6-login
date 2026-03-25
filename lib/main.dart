import 'package:flutter/material.dart';

void main() {
  runApp(const StudioMochiApp());
}

class StudioMochiApp extends StatelessWidget {
  const StudioMochiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'STUDIO MOCHI 22PX',
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white, 
        primaryColor: const Color(0xFF2A3B58), // Azul oscuro de tu logo
        
        // Campos de texto estilo Gris Claro de tus tarjetas
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFEFEFEF), 
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        ),

        // Botones Naranja vibrante de tu app
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFAAC2A), 
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
            elevation: 0,
            textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}

// --- 1. PANTALLA DE BIENVENIDA ---
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: ListView(
            children: [
              const SizedBox(height: 60),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.camera_alt, color: Color(0xFF2A3B58)),
                  SizedBox(width: 10),
                  Text(
                    "STUDIO MOCHI 22PX",
                    style: TextStyle(
                      fontSize: 22, 
                      fontWeight: FontWeight.bold, 
                      color: Color(0xFF2A3B58),
                      letterSpacing: 1.1
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              ClipRRect(
                borderRadius: BorderRadius.circular(15.0),
                child: Image.network(
                  'https://raw.githubusercontent.com/valeria4c/imagenes/refs/heads/main/FOTO4.jpg',
                  fit: BoxFit.cover,
                  width: 150,
                  height: 150,
                ),
              ),
              const SizedBox(height: 40),
              const Text("Bienvenido", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
              const SizedBox(height: 10),
              const Text(
                "Gestiona tus sesiones fotográficas de forma profesional.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 60),
              _buildLargeButton(context, "LOGIN", isOutline: true, target: const LoginScreen()),
              const SizedBox(height: 15),
              _buildLargeButton(context, "REGISTRARSE", isOutline: false, target: const SignUpScreen()),
              const SizedBox(height: 30), // Add some padding at the bottom
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLargeButton(BuildContext context, String text, {required bool isOutline, required Widget target}) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: isOutline 
        ? OutlinedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => target)),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFF2A3B58)),
              foregroundColor: const Color(0xFF2A3B58),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
            ),
            child: Text(text),
          )
        : ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => target)),
            child: Text(text),
          ),
    );
  }
}

// --- 2. PANTALLA DE LOGIN ---
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, iconTheme: const IconThemeData(color: Color(0xFF2A3B58))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Login", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF2A3B58))),
            const Text("Ingresa a tu cuenta", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 40),
            _customLabelField("Email", "correo@ejemplo.com"),
            _customLabelField("Password", "********", isPass: true),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(onPressed: () {}, child: const Text("ENTRAR")),
            ),
            Center(
              child: TextButton(
                onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const SignUpScreen())),
                child: const Text("¿No tienes cuenta? Regístrate", style: TextStyle(color: Color(0xFF2A3B58), fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- 3. PANTALLA DE REGISTRO (LA QUE FALTABA) ---
class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, iconTheme: const IconThemeData(color: Color(0xFF2A3B58))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Registro", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF2A3B58))),
            const Text("Crea una cuenta para agendar tus sesiones", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),
            _customLabelField("Nombre de Usuario", "Ej: MochiPhoto"),
            _customLabelField("Email", "correo@ejemplo.com"),
            _customLabelField("Contraseña", "********", isPass: true),
            _customLabelField("Confirmar Contraseña", "********", isPass: true),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  // Lógica para registrar usuario
                }, 
                child: const Text("CREAR PERFIL")
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: TextButton(
                onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginScreen())),
                child: const Text("¿Ya tienes cuenta? Inicia Sesión", style: TextStyle(color: Color(0xFF2A3B58), fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// Widget auxiliar para no repetir código en los campos
Widget _customLabelField(String label, String hint, {bool isPass = false}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2A3B58))),
        const SizedBox(height: 8),
        TextField(
          obscureText: isPass,
          decoration: InputDecoration(hintText: hint),
        ),
      ],
    ),
  );
}