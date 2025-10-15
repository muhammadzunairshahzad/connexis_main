import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../utilities/storage/secure_storage.dart';
import '../auth/login_screen.dart';
import '../home/home_screen.dart';

class SplashScreen extends StatefulWidget {
  static const String id = '/splash';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  var progressStringV = 0.0;
  String version = "";
  late PackageInfo packageInfo;
  var token;
  var rememberMe;
  progressLoop() async {
    packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      version = packageInfo.version;
    });
    SecureStorage secureStorage = SecureStorage();
    token = await secureStorage.readStore('token');
    rememberMe = await secureStorage.readStore('rememberMe');
    print(rememberMe);

    for (int i = 0; i < 41; i++) {
      await Future.delayed(const Duration(milliseconds: 10));
      setState(() {
        progressStringV = i / 100;
        progressStringV = i.toDouble();
      });
    }
    getAppVer();
  }

  void updateDialog(String desc, int later) {
    showDialog(
      context: context,
      barrierDismissible: false, // To prevent dismissal on tapping outside
      builder: (context) {
        return AlertDialog(
          insetPadding: const EdgeInsets.all(0.0),
          titlePadding: const EdgeInsets.all(0.0),
          contentPadding: const EdgeInsets.all(0.0),
          backgroundColor: Colors.transparent,
          content: Container(
            width: MediaQuery.of(context).size.width - 40 > 400
                ? 500
                : MediaQuery.of(context).size.width - 40,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(20)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 80,
                  decoration: BoxDecoration(
                    color: Color(0xFFCC0816),
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(20),
                      topLeft: Radius.circular(20),
                    ),
                  ),
                  width: MediaQuery.of(context).size.width,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 13.0),
                      child: Lottie.asset(
                        "assets/anim/update_app.json",
                        height: 100,
                        width: 100,
                        repeat: true,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Update App!',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10),
                  child: Text(
                    desc,
                    maxLines: 4,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                      color: Colors.black,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.center,
                  child: later == 1
                      ? MaterialButton(
                          onPressed: () {
                            Navigator.pop(context); // Close the dialog
                            if (Platform.isAndroid || Platform.isIOS) {
                              final appId = Platform.isAndroid
                                  ? 'com.aia.connexistechnologies'
                                  : '1544460706';
                              final url = Uri.parse(
                                Platform.isAndroid
                                    ? "market://details?id=$appId"
                                    : "https://apps.apple.com/app/id$appId",
                              );
                              launchUrl(
                                url,
                                mode: LaunchMode.externalApplication,
                              );
                              //Get.offAll(()=> const Login());
                            }
                          },
                          color: const Color(0xff02895c),
                          child: const Text(
                            'Update Now',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            MaterialButton(
                              onPressed: () async {
                                for (int i = 61; i < 101; i++) {
                                  await Future.delayed(
                                      const Duration(milliseconds: 20));
                                  setState(() {
                                    progressStringV = i / 100;
                                    progressStringV = i.toDouble();
                                  });
                                }
                                if (rememberMe == "1") {
                                  if (token.isNotEmpty) {
                                    Navigator.pushNamedAndRemoveUntil(context,
                                        HomeScreen.id, (route) => false);
                                  } else {
                                    Navigator.pushNamedAndRemoveUntil(context,
                                        LoginScreen.id, (route) => false);
                                  }
                                } else {
                                  Navigator.pushNamedAndRemoveUntil(context,
                                      LoginScreen.id, (route) => false);
                                }
                              }, // Action when 'Later' is clicked
                              color: Colors.red,
                              child: const Text(
                                'Later',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            MaterialButton(
                              onPressed: () {
                                Navigator.pop(context); // Close the dialog
                                if (Platform.isAndroid || Platform.isIOS) {
                                  final url = Uri.parse(
                                    Platform.isAndroid
                                        ? "https://play.google.com/store/apps/details?id=com.aia.connexistechnologies"
                                        : "https://apps.apple.com/us/app/connexis-customer-app/id1544460706",
                                  );
                                  launchUrl(
                                    url,
                                    mode: LaunchMode.externalApplication,
                                  );
                                  //Get.offAll(()=> const Login());
                                }
                              },
                              color: const Color(0xff02895c),
                              child: const Text(
                                'Update Now',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                ),
                const SizedBox(height: 14),
              ],
            ),
          ),
        );
      },
    );
  }

  getAppVer() async {
    int later = 0;
    for (int i = 41; i < 61; i++) {
      await Future.delayed(const Duration(milliseconds: 20));
      setState(() {
        progressStringV = i / 100;
        progressStringV = i.toDouble();
      });
    }
    final usersCollection = FirebaseFirestore.instance.collection('setting');
    final ref =
        await usersCollection.doc(Platform.isAndroid ? 'android' : 'ios').get();
    final data = ref.data() as Map<String, dynamic>;
    print(data);
    if (data.isNotEmpty) {
      if (kDebugMode) {
        print(
            'Version Difference: ${data["buildno"].toString()} - ${packageInfo.buildNumber}');
      }
      if (int.parse(data["buildno"].toString()) >
          int.parse(packageInfo.buildNumber)) {
        DateTime date1 = DateTime.parse(data["versionlastdate"].toString());
        DateTime date2 = DateTime.now();
        if (date1.isBefore(date2)) {
          later = 1;
        }
        updateDialog(
            (data["updatemsg"]).toString().replaceAll("\\n", "\n"), later);
      } else {
        for (int i = 61; i < 101; i++) {
          await Future.delayed(const Duration(milliseconds: 20));
          setState(() {
            progressStringV = i / 100;
            progressStringV = i.toDouble();
          });
        }
        if (rememberMe == "1") {
          if (token.isNotEmpty) {
            Navigator.pushNamedAndRemoveUntil(
                context, HomeScreen.id, (route) => false);
          } else {
            Navigator.pushNamedAndRemoveUntil(
                context, LoginScreen.id, (route) => false);
          }
        } else {
          Navigator.pushNamedAndRemoveUntil(
              context, LoginScreen.id, (route) => false);
        }
      }
    } else {
      for (int i = 61; i < 101; i++) {
        await Future.delayed(const Duration(milliseconds: 20));
        setState(() {
          progressStringV = i / 100;
          progressStringV = i.toDouble();
        });
      }
      if (rememberMe == "1") {
        if (token.isNotEmpty) {
          Navigator.pushNamedAndRemoveUntil(
              context, HomeScreen.id, (route) => false);
        } else {
          Navigator.pushNamedAndRemoveUntil(
              context, LoginScreen.id, (route) => false);
        }
      } else {
        Navigator.pushNamedAndRemoveUntil(
            context, LoginScreen.id, (route) => false);
      }
    }
  }

  @override
  void initState() {
    super.initState();

    progressLoop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFCC0816),
      body: Stack(
        children: [
          Center(
            child: Image.asset(
              "assets/images/logo_new.png",
              width: MediaQuery.of(context).size.width / 1.5,
            ),
          ),
          Positioned(
            bottom: 95,
            child: Column(
              children: [
                SizedBox(
                  height: 10,
                  width: MediaQuery.of(context).size.width,
                  child: Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 10, right: 10),
                        child: Container(
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: Colors.black45),
                          child: const SizedBox(
                            height: 10.0,
                            child: Center(),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10, right: 10),
                        child: Container(
                          width: MediaQuery.of(context).size.width *
                              (progressStringV / 100),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            gradient: const LinearGradient(
                                begin: Alignment.bottomRight,
                                end: Alignment.topLeft,
                                colors: [
                                  Colors.white,
                                  Colors.white70,
                                  Colors.white60
                                ]),
                          ),
                          child: const SizedBox(
                            height: 10.0,
                            child: Center(),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: 30,
                  width: MediaQuery.of(context).size.width,
                  child: Center(
                      child: Text(
                    "${progressStringV}%",
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16),
                  )),
                ),
              ],
            ),
          ),
          Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 72),
                child: Text(
                  "Version: $version",
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w200,
                      fontSize: 14),
                ),
              )),
        ],
      ),
    );
  }
}
