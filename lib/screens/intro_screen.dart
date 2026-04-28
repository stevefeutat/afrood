import 'package:afrood/screens/login_or_register.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return IntroScreenState();
  }
}

class IntroScreenState extends State<IntroScreen> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle.dark.copyWith(statusBarColor: Colors.transparent),
    );
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: 50,
            ),
            SafeArea(
              child: Center(
                child: Text(
                  'Willkommen bei AfriMarkt!',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              ),
            ),
            //Spacer(flex: 2,),
            SizedBox(
              height: 500,
              child: Center(
                child: PageView.builder(
                  itemCount: introPages.length,
                  onPageChanged: (value) {
                    setState(() {
                      selectedIndex = value;
                    });
                  },
                  itemBuilder: (context, index) {
                    return OnboardWidget(
                      image: introPages[index]['image'],
                      title: introPages[index]['title'],
                      description: introPages[index]['description'],
                    );
                  },
                ),
              ),
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                  introPages.length,
                  (index) => Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: AnimatedDot(
                          isActive: selectedIndex == index,
                        ),
                      )),
            ),
            Spacer(
              flex: 2,
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                      builder: (_) => const LoginOrRegisterScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.secondary),
              child: Text(
                'Starte jetzt!',
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }

  final List<Map<String, dynamic>> introPages = [
    {
      'title': 'Authentische Produkte aus Afrika direkt zu dir nach Hause geliefert',
      'image': 'lib/assets/pics/slide10.jpg',
      'description':
          "Erlebe die Vielfalt afrikanischer Kulturen mit handverlesenen Produkten, von handgefertigtem Schmuck über traditionelle Mode bis hin zu einzigartigen Kunstwerken.",
      'skip': true
    },
    {
      'title': 'Unterstütze lokale Händler und talentierte Kunsthandwerker',
      'image': 'lib/assets/pics/slide11.jpg',
      'description':
          'Mit jedem Einkauf förderst du Produzenten und kreative Handwerker aus Afrika. So stärkst du Gemeinschaften vor Ort.',
      'skip': true
    },
    {
      'title': 'Sicher bezahlen und weltweit      versenden lassen',
      'image': 'lib/assets/pics/payment.png',
      'description':
          'Wähle aus vertrauenswürdigen Zahlungsmethoden und zuverlässigen Versandpartner, geschützt und direkt \nbis vor deine Haustür.',
      'skip': true
    },
    {
      'title': 'Starte jetzt deine Entdeckungs-\nreise!',
      'image': 'lib/assets/pics/Schritte.png',
      'description':
          'Registriere dich kostenlos mit ein paar Klicks und leg los!', //Let\'s Do it
      'skip': false
    },
  ];
}

class AnimatedDot extends StatelessWidget {
  const AnimatedDot({
    super.key,
    required this.isActive,
  });
  final bool isActive;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      height: 6,
      width: isActive ? 20 : 6,
      decoration: BoxDecoration(
          color: isActive
              ? Theme.of(context).colorScheme.secondary
              : Theme.of(context).colorScheme.tertiary,
          borderRadius: BorderRadius.all(Radius.circular(12))),
    );
  }
}

class OnboardWidget extends StatelessWidget {
  const OnboardWidget({
    super.key,
    required this.image,
    required this.title,
    required this.description,
  });
  final String image, title, description;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: AspectRatio(
            aspectRatio: 1,
            child: Container(
              height: 200.0,
              width: 200.0,
              padding: EdgeInsets.fromLTRB(30, 0, 30, 0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                shape: BoxShape.rectangle,
                image: DecorationImage(
                  image: AssetImage(image),
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),
        ),
        SizedBox(
          height: 16,
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(30, 0, 30, 0),
          child: Text(
            title,
            style: Theme.of(context)
                .textTheme
                .headlineSmall!
                .copyWith(fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
        SizedBox(
          height: 8,
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(30, 0, 30, 0),
          child: Text(
            description,
            style: Theme.of(context)
                .textTheme
                .bodyMedium!
                .copyWith(color: Colors.white),
            textAlign: TextAlign.center,
          ),
        )
      ],
    );
  }
}
