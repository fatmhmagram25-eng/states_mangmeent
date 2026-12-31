import 'package:flutter/material.dart';
import 'package:next/cart_screen.dart';
import 'package:next/statmengment/cart_provider.dart';
import 'package:next/statmengment/counter_provider_class.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CartProvider()),
        ChangeNotifierProvider(create: (context) => Counter()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            Consumer<Counter>(
              builder: (context, Counter counterprovider, Widget? child) {
                return Text(
                  '${counterprovider.counter}',
                  style: Theme.of(context).textTheme.headlineMedium,
                );
              },
            ),

            TextButton(
              onPressed: () {
                // //  Provider.of<Counter>(context,listen: false).incrementCounter();
                // =========================
                context.read<Counter>().incrementCounter();
              },
              child: const Text('increment'),
            ),
            TextButton(
              onPressed: () {
                // //  Provider.of<Counter>(context,listen: false).decrementCounter();
                // =========================
                context.read<Counter>().decrementCounter();
              },
              child: const Text('decrement'),
            ),

            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CartScreen(),
                  ),
                );
              },
              child: const Text('go to cart'),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
        //  context.read<CartProvider>().increment();
             context.read<CartProvider>().changeCondection("the newcondeching");
        },
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
