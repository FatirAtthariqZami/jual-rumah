import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'api_service.dart';
import 'dashboard_page.dart';

class LoginPage extends StatefulWidget {

  const LoginPage({
    super.key,
  });

  @override
  State<LoginPage> createState() =>
      _LoginPageState();

}

class _LoginPageState
    extends State<LoginPage> {

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  bool isLoading = false;

  bool obscureText = true;

  Future<void> login()
  async {

    setState(() {
      isLoading = true;
    });

    bool success =
        await ApiService().login(

      email:
      emailController.text,

      password:
      passwordController.text,

    );

    setState(() {
      isLoading = false;
    });

    if(success){

      if(!mounted)return;

      Navigator.pushReplacement(

        context,

        MaterialPageRoute(
          builder: (_) =>
          const DashboardPage(),
        ),

      );

    }else{

      if(!mounted)return;

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content:
          Text("Login gagal"),
        ),

      );

    }

  }

  Future<void> loginFace()
  async {

    try{

      final picker =
          ImagePicker();

      final picked =
          await picker.pickImage(

        source:
        ImageSource.camera,

        imageQuality:
        100,

      );

      if(picked == null){
        return;
      }

      setState(() {
        isLoading = true;
      });

      bool success =
          await ApiService()
              .loginWithFace(
            File(
              picked.path,
            ),
          );

      setState(() {
        isLoading = false;
      });

      if(success){

        if(!mounted)return;

        Navigator.pushReplacement(

          context,

          MaterialPageRoute(

            builder: (_) =>
            const DashboardPage(),

          ),

        );

      }else{

        if(!mounted)return;

        ScaffoldMessenger.of(context)
            .showSnackBar(

          const SnackBar(

            content:
            Text(
              "Wajah tidak dikenali",
            ),

          ),

        );

      }

    }catch(e){

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content:
          Text(
            e.toString(),
          ),
        ),

      );

    }

  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      body: Center(

        child: SingleChildScrollView(

          padding:
          const EdgeInsets.all(
              24),

          child: Column(

            children: [

              const Icon(

                Icons.home_work,

                size: 100,

                color: Colors.blue,

              ),

              const SizedBox(
                  height: 20),

              const Text(

                "Jual Rumah",

                style: TextStyle(

                  fontSize: 28,

                  fontWeight:
                  FontWeight.bold,

                ),

              ),

              const SizedBox(
                  height: 8),

              const Text(
                "Sistem Informasi Penjualan Rumah",
              ),

              const SizedBox(
                  height: 40),

              TextField(

                controller:
                emailController,

                decoration:
                const InputDecoration(

                  labelText:
                  "Email",

                  prefixIcon:
                  Icon(Icons.email),

                  border:
                  OutlineInputBorder(),

                ),

              ),

              const SizedBox(
                  height: 15),

              TextField(

                controller:
                passwordController,

                obscureText:
                obscureText,

                decoration:
                InputDecoration(

                  labelText:
                  "Password",

                  prefixIcon:
                  const Icon(
                      Icons.lock),

                  border:
                  const OutlineInputBorder(),

                  suffixIcon:
                  IconButton(

                    icon: Icon(

                      obscureText
                          ? Icons.visibility_off
                          : Icons.visibility,

                    ),

                    onPressed: () {

                      setState(() {

                        obscureText =
                        !obscureText;

                      });

                    },

                  ),

                ),

              ),

              const SizedBox(
                  height: 20),

              SizedBox(

                width:
                double.infinity,

                height: 50,

                child:
                ElevatedButton(

                  onPressed:
                  isLoading
                      ? null
                      : login,

                  child:

                  isLoading

                      ? const CircularProgressIndicator()

                      : const Text(
                    "LOGIN",
                  ),

                ),

              ),

              const SizedBox(
                  height: 15),

              SizedBox(

                width:
                double.infinity,

                height: 50,

                child:
                OutlinedButton.icon(

                  onPressed:
                  isLoading
                      ? null
                      : loginFace,

                  icon:
                  const Icon(
                    Icons.face,
                  ),

                  label:
                  const Text(
                    "LOGIN WAJAH",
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