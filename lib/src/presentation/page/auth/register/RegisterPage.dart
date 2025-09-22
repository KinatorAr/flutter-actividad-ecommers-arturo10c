import 'package:e_commerce/src/presentation/widgets/DefaultButton.dart';
import 'package:e_commerce/src/presentation/widgets/DefaultTextfield.dart';
import 'package:e_commerce/src/presentation/widgets/DefaultconBack.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        // color:const Color.fromARGB(255, 237, 11, 11),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(
              'assets/img/background1.jpg',
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              fit: BoxFit.cover, //para que la imagen ocupe toda la pantalla
              color: Color.fromRGBO(0, 0, 0, 0.7), //opacidad
              colorBlendMode: BlendMode.darken,
            ),
           
            Container(
              height: MediaQuery.of(context).size.height * 0.85,
              width: MediaQuery.of(context).size.width * 0.75,
              decoration: BoxDecoration(
                color: Color.fromRGBO(255, 255, 255, 0.2),
                borderRadius: BorderRadius.all(Radius.circular(25)),
              ),
              //Etiquetas y botones
              child:SingleChildScrollView(
                child: Column(
                  children: [
                    Icon(Icons.person, color: Colors.white, size: 100),
                    Text(
                      'REGISTRO',
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 25, right: 25),
                      child: DefaultTextfield(
                        label: 'Nombre',
                        icon: Icons.person,
                        onChanged: (text) {},
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 25, right: 25),
                      child: DefaultTextfield(
                        label: 'Apellido',
                        icon: Icons.person,
                        onChanged: (text) {},
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 25, right: 25),
                      child: DefaultTextfield(
                        label: 'Email',
                        icon: Icons.email,
                        onChanged: (text) {},
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 25, right: 25),
                      child: DefaultTextfield(
                        label: 'Teléfono',
                        icon: Icons.phone,
                        onChanged: (text) {},
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 25, right: 25),
                      child: DefaultTextfield(
                        label: 'Contraseña',
                        icon: Icons.lock,
                        onChanged: (text) {},
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 25, right: 25),
                      child: DefaultTextfield(
                        label: 'Confirmar contraseña',
                        icon: Icons.lock_clock_outlined,
                        onChanged: (text) {},
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left:25, right: 25, top: 15 ),
                      child: Defaultbutton(
                        text: 'Registrarse',
                        color: Colors.cyan,
                        onPressed: (){}
                        ),
                    )
                  ],
                ),
              ),
            ),
           Defaultconback(left: 75, top: 100),
          ],
        ),
      ),
    );
  }
}