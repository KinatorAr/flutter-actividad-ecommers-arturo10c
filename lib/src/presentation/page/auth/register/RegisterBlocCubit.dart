import 'package:e_commerce/src/presentation/page/auth/register/RegisterBlocState.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rxdart/rxdart.dart';

class RegisterBlocCubit extends Cubit<Registerblocstate>{
RegisterBlocCubit(): super(RegisterInitial());

//Mapear los elementos que tenemos en el formulario de registro
final _nameController= BehaviorSubject<String>();
final _lastnameController= BehaviorSubject<String>();
final _emailController= BehaviorSubject<String>();
final _phoneController= BehaviorSubject<String>();
final _passwordController= BehaviorSubject<String>();
final _confirmPasswordController= BehaviorSubject<String>();
//para obtener la información
Stream<String> get nameStream =>_nameController.stream;
Stream<String> get lastnameStream =>_lastnameController.stream;
Stream<String> get emailStream =>_emailController.stream;
Stream<String> get phoneStream =>_phoneController.stream;
Stream<String> get passwordStream =>_passwordController.stream;
Stream<String> get confirmStream =>_confirmPasswordController.stream;


void changeName(String name)
{
  if(name.length<2){
    _nameController.sink.addError('El nombre es muy corto');
  }
  else{
    _nameController.add(name);
  }
}

void changelasname(String lasname)
{
  if(lasname.length<2){
    _lastnameController.sink.addError('El apellido es muy corto');
  }
  else{
    _lastnameController.sink.add(lasname);
  }
}
void changeEmail(String email) {
    bool emailFormatValid =
    RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
      .hasMatch(email);
    if (email.isNotEmpty && email.length < 5) {
      _emailController.sink.addError('Al menos 5 caracteres');
    }
    else if(email.isNotEmpty && !emailFormatValid) {
      _emailController.sink.addError('El email no es valido');
    }
    else {
      _emailController.sink.add(email);
    }
  }

void changePhone(String phone)
{
  if(phone.length<10){
  _phoneController.sink.addError('No es un numero de teléfono válido');
  }
  else{
    _phoneController.sink.add(phone);
  }
}

void changePassword(String password)
{
  if(password.length<6){
    _passwordController.sink.addError('Al menos 6 caracteres');
  }
  else{
    _passwordController.sink.add(password);
  }
}
void changeConfirmPassword(String confirmpassword)
{
  if(confirmpassword.length<6){
    _confirmPasswordController.sink.addError('Al menos 6 caracteres');
  }
  else if(confirmpassword != _passwordController.value){
    _confirmPasswordController.sink.addError('Las contraseñas no coinciden');

  }
  else{
    _confirmPasswordController.sink.add(confirmpassword);
  }

}

void dispose()
{
changeName('');
changelasname('');
changeEmail('');
changePhone('');
changePassword('');
changeConfirmPassword('');

}



}