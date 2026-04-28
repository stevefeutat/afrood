import 'package:afrood/components/custom_button.dart';
import 'package:flutter/material.dart';

class OverviewScreen extends StatefulWidget {
  const OverviewScreen({super.key});

  @override
  State<StatefulWidget> createState() => _OverviewScreenState();
}

class _OverviewScreenState extends State<OverviewScreen> {
  var currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Container(
          padding: EdgeInsets.all(5),
          child: Container(
            height: 8.0,
            width: 8.0,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(
                    image: AssetImage('lib/assets/pics/logo-color.png'),
                    fit: BoxFit.fill)),
          ),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Text(
          'Overview',
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 20,
            ),
            const Text('Home'),
            CustomButton(
                onTap: () {
                  //FirebaseAuth.instance.signOut();
                },
                text: 'Sign Out : eric@byom.de'),
                //text: 'Sign Out : ${FirebaseAuth.instance.currentUser!.email}'),
          ],
        ),
      ),
    );
  }
}
