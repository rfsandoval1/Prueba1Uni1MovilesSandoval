import 'package:flutter/material.dart';
import '../control/abundant_controller.dart';

class AbundantApp extends StatelessWidget {
  const AbundantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Comprobar Número Abundante',
      theme: ThemeData(useMaterial3: true),
      home: const AbundantHomePage(),
    );
  }
}

class AbundantHomePage extends StatefulWidget {
  const AbundantHomePage({super.key});

  @override
  State<AbundantHomePage> createState() => _AbundantHomePageState();
}

class _AbundantHomePageState extends State<AbundantHomePage> {
  final TextEditingController _controller = TextEditingController();
  final AbundantController _abundantController = AbundantController();
  AbundantResult? _result;

  void _check() {
    setState(() {
      _result = _abundantController.check(_controller.text);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verificador de Abundantes')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Ingrese un número entero positivo:'),
            const SizedBox(height: 8),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Ej: 12',
              ),
              onSubmitted: (_) => _check(),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                ElevatedButton(
                  onPressed: _check,
                  child: const Text('Verificar'),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () {
                    _controller.clear();
                    setState(() => _result = null);
                  },
                  child: const Text('Limpiar'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (_result != null) ...[
              if (!_result!.isValid) ...[
                Text(
                  _result!.error ?? 'Error',
                  style: const TextStyle(color: Colors.red),
                ),
              ] else ...[
                Text('Divisores propios: ${_result!.divisors!.join(', ')}'),
                const SizedBox(height: 8),
                Text('Suma de divisores: ${_result!.sum}'),
                const SizedBox(height: 8),
                Text(
                  _result!.isAbundant!
                      ? 'Resultado: ES abundante heheheh.'
                      : 'Resultado: NO es abundante :c.',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: _result!.isAbundant!
                        ? Colors.green[700]
                        : Colors.orange[800],
                  ),
                ),
              ],
            ] else ...[
              const Text('Ingrese un número y presione Verificar si quiere.'),
            ],
          ],
        ),
      ),
    );
  }
}
