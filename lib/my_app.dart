import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:provider/provider.dart';
import 'package:numero_magico/feactures/numero_magico/data/di/numero_magico_di.dart';
import 'package:numero_magico/feactures/numero_magico/presentation/providers/numero_magico_provider.dart';
import 'package:numero_magico/feactures/numero_magico/presentation/screes/numero_magico_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<NumeroMagicoProvider>(
          create: (_) => NumeroMagicoProvider(
            adivinarUseCase: NumeroMagicoDI.provideAdivinarUseCase(),
            reiniciarUseCase: NumeroMagicoDI.provideReiniciarUseCase(),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Número Mágico',
        debugShowCheckedModeBanner: false,
        locale: DevicePreview.locale(context),
        builder: DevicePreview.appBuilder,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const NumeroMagicoScreen(),
      ),
    );
  }
}
