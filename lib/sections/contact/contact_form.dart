import 'dart:io';

import 'package:flutter/material.dart';
import 'package:portfolio/core/links.dart';
import 'package:portfolio/core/url_launcher.dart';
import 'package:portfolio/sections/contact/send_button.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactForm extends StatefulWidget {
  @override
  State<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final messageController = TextEditingController();

  Future<void> sendEmail() async {
    final name = nameController.text;
    final email = emailController.text;
    final message = messageController.text;
    final mailtoLink = Uri(
      scheme: 'mailto',
      path: Links.gmail,
      query: 'subject=Contact from $name&body=Name: $name\nEmail: $email\n\n$message',
    );
    final url =mailtoLink.toString();

    try{
      UrlLauncher.launchURL(url);
    }catch(e){
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Could not open email app")),
      );
    }
  }
    @override
    Widget build(BuildContext context) {
      final isMobile = MediaQuery
          .of(context)
          .size
          .width < 550;
      return Container(
        width: isMobile ? double.infinity : 550,
        padding: EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              buildTextField(label: "Name", controller: nameController),
              SizedBox(
                height: 16,
              ),
              buildTextField(label: "Email", controller: emailController),
              SizedBox(
                height: 16,
              ),
              buildTextField(label: "Massage",controller: messageController , maxLines: 5),
              SizedBox(
                height: 24,
              ),
            SendButton(isMobile: MediaQuery.of(context).size.width < 550,
              onPressed: () {
              if(formKey.currentState!.validate()){
                sendEmail();
              }
              },
            )
            ],
          ),
        ),
      );
    }

    Widget buildTextField({required String label,required TextEditingController controller ,int maxLines = 1}) {
      return TextFormField(
        controller: controller,
        maxLines: maxLines,
        validator: (value) => value == null || value.isEmpty ? "Please enter $label" : null,
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
            labelText: label,
            labelStyle: TextStyle(color: Colors.white70),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white38),
              borderRadius: BorderRadius.circular(12),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.blueAccent),
              borderRadius: BorderRadius.circular(12),
            ),
            border: OutlineInputBorder(),

        ),
      );
    }


  }
