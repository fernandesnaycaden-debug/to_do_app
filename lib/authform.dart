import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AuthForm extends StatefulWidget {
  const AuthForm({super.key});

  @override
  State<AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<AuthForm>{
  final _formKey = GlobalKey<FormState>();
  var _email = '';
  var _password = '';
  var _username = '';
  bool _islogin = true;

  startauthentication() async {
    final isValid = _formKey.currentState!.validate();
    FocusScope.of(context).unfocus();

    if (isValid) {
      _formKey.currentState!.save();
      submitform(_email, _password, _username);
    }
  }
  
  void submitform(String email, String password, String username)  async {
    final auth = FirebaseAuth.instance;
    UserCredential authResult;
    
    try{
      if (_islogin) {
        authResult = await auth.signInWithEmailAndPassword(email: email, password:  _password );
      }else{
        authResult = await auth.createUserWithEmailAndPassword(email: email, password: password);
        String uid = authResult.user!.uid;
        await FirebaseFirestore.instance.collection('users').doc(uid).set({
        });
      }
    }
    catch(error){
      print(error);
    }
}

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      child: ListView(
        children: [
          Padding(padding: EdgeInsets.all(10),
          child: Form(
            key:_formKey,
            child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                validator: (value){
                  if (value == null || !value.contains('@')) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
                onSaved: (value){
                  _email = value!;
                },
                keyboardType: TextInputType.emailAddress,
                key: ValueKey('email'),
                decoration: InputDecoration(
                  labelText: "Email",
                  hintText: 'Enter your email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),
              ),
              if(!_islogin)
              TextFormField(
                validator: (value){
                  if (value == null || value.isEmpty || value.length <4 ) {
                    return 'Username must be atleast 4 characters';
                  }
                  return null;
                },

                onSaved: (value){
                  _username = value!;
                },
                keyboardType: TextInputType.emailAddress,
                key: ValueKey('username'),
                decoration: InputDecoration(
                  labelText: "Username",
                  hintText: 'Enter your Username',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                )
              ),
              if(!_islogin)
              SizedBox(
                  height: 10,
                ),
                TextFormField(
                obscureText: true,
                validator: (value){
                  if (value!.isEmpty || value.length< 7) {
                    return 'Please enter a valid passsword';
                  }
                  return null;
                },

                onSaved: (value){
                  _password = value!;
                },
                keyboardType: TextInputType.text,
                key: ValueKey('Password'),
                decoration: InputDecoration(
                  labelText: "Password",
                  hintText: 'Enter your Password',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  )
                ), 
              ),
              SizedBox(
              height: 17,
            ),
            ],
           )
          ),
         ),
        
         Container(
          height: 30,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.deepOrange,
           ),
            child: ElevatedButton(onPressed: startauthentication, child: 
            Text(
            _islogin ? 'Login' : 'Sign Up', 
           ),
          ),
         ),
         SizedBox(
          height: 10,
         ),
         Container(
          child: TextButton(onPressed: () {
           setState(() {
             _islogin=!_islogin;
           });
          }, child: Text(_islogin ? 'Create New Account' : 'I already have an account')),
         )
        ],
      ),
    );
  }
}

