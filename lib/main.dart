import 'package:flutter/material.dart';

void main() {
  runApp(const DrogProApp());
}

class DrogProApp extends StatelessWidget {
  const DrogProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DrogPro ERP',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
      ),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final List<String> users = ['المدير', 'أحمد', 'سمية'];

  String? selectedUser;
  bool hidePassword = true;
  bool isArabic = true;

  final passwordController = TextEditingController();

  void login() {
    if (selectedUser == null) {
      showMessage(
        isArabic
            ? 'اختار المستخدم أولاً'
            : 'Sélectionnez un utilisateur',
      );
      return;
    }

    if (passwordController.text != '1234') {
      showMessage(
        isArabic
            ? 'كلمة السر غير صحيحة'
            : 'Mot de passe incorrect',
      );
      return;
    }
Navigator.of(context).pushReplacement(
  MaterialPageRoute(
    builder: (_) => DashboardPage(
      userName: selectedUser!,
      isArabic: isArabic,
    ),
  ),
);
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF1E5EFF),
      ),
    );
  }

  @override
  void dispose() {
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection:
          isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF031126),
                Color(0xFF071A35),
                Color(0xFF06265A),
              ],
            ),
          ),
          child: SafeArea(
            child: Stack(
              children: [
                Positioned(
                  top: 20,
                  left: isArabic ? null : 24,
                  right: isArabic ? 24 : null,
                  child: languageButton(),
                ),
                Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: 520,
                      ),
                      child: Column(
                        children: [
                          logo(),
                          const SizedBox(height: 14),
                          const Text(
                            'DrogPro',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 40,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            isArabic
                                ? 'ERP - تسيير شركتك بسهولة'
                                : 'ERP - Gestion de votre entreprise',
                            style: const TextStyle(
                              color: Color(0xFFA9BAD3),
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 38),
                          loginCard(),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget languageButton() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0B203D),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF294566),
        ),
      ),
      child: TextButton.icon(
        onPressed: () {
          setState(() {
            isArabic = !isArabic;
          });
        },
        icon: const Icon(
          Icons.language,
          color: Colors.white,
        ),
        label: Text(
          isArabic ? 'FR' : 'AR',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget logo() {
    return Container(
      width: 78,
      height: 78,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF1E5EFF),
            Color(0xFF00A3FF),
          ],
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x661E5EFF),
            blurRadius: 28,
            spreadRadius: 2,
          ),
        ],
      ),
      child: const Center(
        child: Text(
          'DP',
          style: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }

  Widget loginCard() {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: const Color(0xCC0A1C34),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFF294566),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x55000000),
            blurRadius: 30,
            offset: Offset(0, 16),
          ),
        ],
      ),
      child: Column(
        children: [
          const Icon(
            Icons.person_outline_rounded,
            color: Color(0xFF2C7DFF),
            size: 48,
          ),
          const SizedBox(height: 14),
          Text(
            isArabic ? 'تسجيل الدخول' : 'Connexion',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            isArabic
                ? 'ادخل إلى مساحة العمل'
                : 'Accédez à votre espace de travail',
            style: const TextStyle(
              color: Color(0xFFA9BAD3),
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 28),
          userDropdown(),
          const SizedBox(height: 16),
          passwordField(),
          const SizedBox(height: 22),
          loginButton(),
          const SizedBox(height: 22),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.shield_outlined,
                color: Color(0xFF2C7DFF),
                size: 20,
              ),
              SizedBox(width: 8),
              Text(
                'Vos données sont sécurisées',
                style: TextStyle(
                  color: Color(0xFFA9BAD3),
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget userDropdown() {
    return DropdownButtonFormField<String>(
      value: selectedUser,
      dropdownColor: const Color(0xFF102844),
      icon: const Icon(
        Icons.keyboard_arrow_down_rounded,
        color: Color(0xFFA9BAD3),
      ),
      decoration: inputDecoration(
        icon: Icons.person_outline,
        hint: isArabic
            ? 'اختار المستخدم'
            : 'Sélectionnez votre utilisateur',
      ),
      style: const TextStyle(
        color: Colors.white,
        fontSize: 16,
      ),
      items: users.map((user) {
        return DropdownMenuItem(
          value: user,
          child: Text(user),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          selectedUser = value;
        });
      },
    );
  }

  Widget passwordField() {
    return TextFormField(
      controller: passwordController,
      obscureText: hidePassword,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 16,
      ),
      decoration: inputDecoration(
        icon: Icons.lock_outline_rounded,
        hint: isArabic
            ? 'كلمة السر'
            : 'Entrez votre mot de passe',
      ).copyWith(
        suffixIcon: IconButton(
          onPressed: () {
            setState(() {
              hidePassword = !hidePassword;
            });
          },
          icon: Icon(
            hidePassword
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            color: const Color(0xFFA9BAD3),
          ),
        ),
      ),
      onFieldSubmitted: (_) => login(),
    );
  }

  InputDecoration inputDecoration({
    required IconData icon,
    required String hint,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: Color(0xFF8EA1BC),
      ),
      prefixIcon: Icon(
        icon,
        color: const Color(0xFFA9BAD3),
      ),
      filled: true,
      fillColor: const Color(0xFF102844),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 19,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: Color(0xFF294566),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: Color(0xFF2C7DFF),
          width: 1.6,
        ),
      ),
    );
  }

  Widget loginButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton.icon(
        onPressed: login,
        icon: const Icon(
          Icons.login_rounded,
          color: Colors.white,
        ),
        label: Text(
          isArabic ? 'تسجيل الدخول' : 'Se connecter',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1E5EFF),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 10,
          shadowColor: const Color(0x881E5EFF),
        ),
      ),
    );
  }
}
class DashboardPage extends StatelessWidget {
  final String userName;
  final bool isArabic;

  const DashboardPage({
    super.key,
    required this.userName,
    required this.isArabic,
  });

  @override
  Widget build(BuildContext context) {
    final modules = [
      {
        'titleAr': 'الزبناء',
        'titleFr': 'Clients',
        'icon': Icons.people_alt_outlined,
      },
      {
        'titleAr': 'الموردون',
        'titleFr': 'Fournisseurs',
        'icon': Icons.business_outlined,
      },
      {
        'titleAr': 'السلع',
        'titleFr': 'Articles',
        'icon': Icons.inventory_2_outlined,
      },
      {
        'titleAr': 'الوثائق',
        'titleFr': 'Documents',
        'icon': Icons.description_outlined,
      },
      {
        'titleAr': 'الأداءات',
        'titleFr': 'Règlements',
        'icon': Icons.payments_outlined,
      },
      {
        'titleAr': 'الإعدادات',
        'titleFr': 'Paramètres',
        'icon': Icons.settings_outlined,
      },
    ];

    return Directionality(
      textDirection:
          isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xFF081426),
        body: SafeArea(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 18,
                ),
                decoration: const BoxDecoration(
                  color: Color(0xFF0B203D),
                  border: Border(
                    bottom: BorderSide(
                      color: Color(0xFF1D3555),
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E5EFF),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Center(
                        child: Text(
                          'DP',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'DrogPro ERP',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          isArabic
                              ? 'مرحبا $userName'
                              : 'Bienvenue $userName',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          isArabic ? 'مساحة العمل' : 'Espace de travail',
                          style: const TextStyle(
                            color: Color(0xFFA9BAD3),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isArabic ? 'لوحة التحكم' : 'Tableau de bord',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        isArabic
                            ? 'اختار القسم الذي تريد العمل عليه'
                            : 'Choisissez le module à utiliser',
                        style: const TextStyle(
                          color: Color(0xFFA9BAD3),
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 28),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          int columns = 3;

                          if (constraints.maxWidth < 850) {
                            columns = 2;
                          }

                          if (constraints.maxWidth < 520) {
                            columns = 1;
                          }

                          return GridView.builder(
                            shrinkWrap: true,
                            physics:
                                const NeverScrollableScrollPhysics(),
                            itemCount: modules.length,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: columns,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              childAspectRatio: 1.65,
                            ),
                            itemBuilder: (context, index) {
                              final module = modules[index];

                              return InkWell(
                                borderRadius:
                                    BorderRadius.circular(18),
                                onTap: () {
  if (index == 0) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ClientsPage(
          isArabic: isArabic,
        ),
      ),
    );
  }
},
                                child: Container(
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF10233F),
                                    borderRadius:
                                        BorderRadius.circular(18),
                                    border: Border.all(
                                      color: const Color(0xFF294566),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        width: 48,
                                        height: 48,
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF1E5EFF)
                                              .withOpacity(0.16),
                                          borderRadius:
                                              BorderRadius.circular(14),
                                        ),
                                        child: Icon(
                                          module['icon'] as IconData,
                                          color:
                                              const Color(0xFF2C7DFF),
                                          size: 27,
                                        ),
                                      ),
                                      Text(
                                        isArabic
                                            ? module['titleAr'] as String
                                            : module['titleFr'] as String,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class ClientsPage extends StatefulWidget {
  final bool isArabic;

  const ClientsPage({
    super.key,
    required this.isArabic,
  });

  @override
  State<ClientsPage> createState() => _ClientsPageState();
}
class _ClientsPageState extends State<ClientsPage> {
  final List<Map<String, String>> clients = [];
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: widget.isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xFF081426),
        appBar: AppBar(
          backgroundColor: const Color(0xFF0B203D),
          foregroundColor: Colors.white,
          title: Text(
            widget.isArabic ? 'الزبناء' : 'Clients',
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ElevatedButton.icon(
                onPressed: () {
Navigator.of(context).push(
  MaterialPageRoute(
    builder: (_) => AddClientPage(
      isArabic: widget.isArabic,
    ),
  ),
);
},
                icon: const Icon(Icons.person_add_alt_1),
                label: Text(
                  widget.isArabic ? 'إضافة زبون جديد' : 'Ajouter un client',
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF10233F),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: const Color(0xFF294566),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      widget.isArabic
                          ? 'ما كاين حتى زبون دابا'
                          : 'Aucun client pour le moment',
                      style: const TextStyle(
                        color: Color(0xFFA9BAD3),
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class AddClientPage extends StatefulWidget {
  final bool isArabic;

  const AddClientPage({
    super.key,
    required this.isArabic,
  });

  @override
  State<AddClientPage> createState() => _AddClientPageState();
}

class _AddClientPageState extends State<AddClientPage> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _address = TextEditingController();
  final _city = TextEditingController();
  final _note = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection:
          widget.isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xff10233F),

        appBar: AppBar(
          backgroundColor: const Color(0xff0B203D),
          foregroundColor: Colors.white,
          title: Text(
            widget.isArabic
                ? "إضافة زبون"
                : "Ajouter un client",
          ),
        ),

        body: Padding(
          padding: const EdgeInsets.all(20),

          child: ListView(
            children: [

              TextField(
                controller: _name,
                decoration: InputDecoration(
                  labelText:
                      widget.isArabic ? "الاسم" : "Nom",
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: _phone,
                decoration: InputDecoration(
                  labelText:
                      widget.isArabic ? "الهاتف" : "Téléphone",
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: _address,
                decoration: InputDecoration(
                  labelText:
                      widget.isArabic ? "العنوان" : "Adresse",
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: _city,
                decoration: InputDecoration(
                  labelText:
                      widget.isArabic ? "المدينة" : "Ville",
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: _note,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText:
                      widget.isArabic ? "ملاحظات" : "Remarques",
                ),
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: () {},
                child: Text(
                  widget.isArabic
                      ? "حفظ"
                      : "Enregistrer",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
