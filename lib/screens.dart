// 20 pastpaper
// Create a Flutter app that displays a list of items using a ListView.
// Each item in the list should show the item name, quantity available, and price. (Add at least 5 items)
// Also, implement a button that allows the user to add a new item to the list.
// Moreover, when the user taps on an item in the list, they should be taken to a new page that displays all the details of the selected item, including its name, quantity available, and price.
// Hint: ListTile has an onTap parameter

import 'package:flutter/material.dart';

// ignore: camel_case_types
class screen extends StatefulWidget {
  const screen({super.key});

  @override
  State<screen> createState() => _screenState();
}

// ignore: camel_case_types
class _screenState extends State<screen> {
  List<Item> items = [
    Item(name: "Apples", quantity: 10, price: 2.5),
    Item(name: "Bananas", quantity: 15, price: 1.5),
    Item(name: "Oranges", quantity: 20, price: 3.0),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          for (int i = 0; i < items.length; i++)
            ListTile(
              title: Text(items[i].name.toString()),
              subtitle: Text(items[i].quantity.toString()),
              trailing: Text(items[i].price.toString()),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DetailPage(item: items[i]), // pass Item object
                  ),
                );
              },
            ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                items.add(Item(name: "New Item", quantity: 1, price: 0.0));
              });
            },
            child: Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final Item item;

  const DetailPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item.name)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Name: ${item.name}", style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 10),
            Text(
              "Quantity: ${item.quantity}",
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 10),
            Text(
              "Price: \$${item.price}",
              style: const TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}

class Item {
  String name;
  int quantity;
  double price;

  Item({required this.name, required this.quantity, required this.price});
}

//21 pastpaper question

// Implement a 'Log Workout' form for a fitness tracking app that allows users to log their workouts with the following fields:

// Exercise type (dropdown menu with options: weightlifting, cardio, yoga)

// Number of reps

// Duration in minutes

// Validate the inputs to ensure:

// Exercise type is selected

// Number of reps and duration are both positive integers

// On button click, if the inputs are found valid, navigate to a 'Workout Summary' screen and display the submitted workout data

// ignore: camel_case_types
class pastpapersquestions extends StatefulWidget {
  const pastpapersquestions({super.key});

  @override
  State<pastpapersquestions> createState() => _question21State();
}

// ignore: camel_case_types
class _question21State extends State<pastpapersquestions> {
  String ExerciseType = 'weightlifting';
  TextEditingController reps = TextEditingController();
  TextEditingController duration = TextEditingController();
  final _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.amber, title: const Text("Home")),
      body: Form(
        key: _formkey,
        child: Column(
          children: [
            DropdownButtonFormField(
              value: ExerciseType,
              items: const [
                DropdownMenuItem(
                  value: "weightlifting",
                  child: Text("weightlifting"),
                ),
                DropdownMenuItem(value: "cardio", child: Text("cardio")),
                DropdownMenuItem(value: "yoga", child: Text("yoga")),
              ],
              onChanged: (val) {
                setState(() {
                  ExerciseType = val.toString();
                });
              },
            ),
            const SizedBox(height: 20),
            TextFormField(
              validator: (val) {
                if (val == null || val.isEmpty) {
                  return "Enter valid number of reps";
                }
                if (int.tryParse(val)! <= 0) {
                  return "The value should be greater than 0";
                }
                return null;
              },
              controller: reps,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.work_outline),
                border: OutlineInputBorder(),
                hintText: "Number Of Reps",
              ),
            ),
            const SizedBox(height: 20),
            TextFormField(
              validator: (val) {
                if (val == null || val.isEmpty) {
                  return "Enter valid duration";
                }
                if (int.tryParse(val)! <= 0) {
                  return "The value should be greater than 0";
                }
                return null;
              },
              controller: duration,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.timer),
                border: OutlineInputBorder(),
                hintText: "Duration (minutes)",
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (_formkey.currentState!.validate()) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => worksummary(
                        exerciseType: ExerciseType,
                        Reps: int.parse(reps.text), // ✅ convert String → int
                        Duration: int.parse(
                          duration.text,
                        ), // ✅ convert String → int
                      ),
                    ),
                  );
                }
              },
              child: const Text("Work Summary"),
            ),
          ],
        ),
      ),
    );
  }
}

// ignore: camel_case_types
class worksummary extends StatelessWidget {
  final String exerciseType;
  final int Reps;
  final int Duration;

  const worksummary({
    super.key,
    required this.exerciseType,
    required this.Reps,
    required this.Duration,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Workout Summary")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            "Exercise Type: $exerciseType",
            style: const TextStyle(fontSize: 18),
          ),
          Text("Reps: $Reps", style: const TextStyle(fontSize: 18)),
          Text(
            "Duration: $Duration minutes",
            style: const TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }
}
