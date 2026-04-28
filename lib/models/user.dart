class User {
  final String imagePath;
  final String name;
  final String email;
  final String phone;
  final String about;
  final String street;
  final String streetNumber;
  final String city;
  final String zipcode;

  const User({
    required this.imagePath,
    required this.name,
    required this.email,
    required this.about,
    required this.phone,
    required this.street,
    required this.streetNumber,
    required this.city,
    required this.zipcode,
  });
}

List<User> users = [
  User(
    imagePath: 'lib/assets/pics/profile.png',
    name: 'Steve Hervé',
    email: 'steve.herve@byom.de',
    about: 'Dein Mann für die Malarbeiten',
    phone: '015203982355',
    street: 'Reesenbüttler Redder',
    streetNumber: '8',
    city: 'Ahrensburg',
    zipcode: '22926',
  ),User(
    imagePath: 'lib/assets/pics/profile.png',
    name: 'Eric Stephen',
    email: 'eric.stephen@byom.de',
    about: 'Dein Mann für die Malarbeiten',
    phone: '015203982355',
    street: 'Marommer Straße',
    streetNumber: '8',
    city: 'Norderstedt',
    zipcode: '22926',
  ),
];
