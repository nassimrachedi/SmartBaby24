

class SignUpWithEmailANdpasswordfailure{
  final String message;

  const SignUpWithEmailANdpasswordfailure([this.message = "An Unknown error occured"]);

  factory SignUpWithEmailANdpasswordfailure.code(String code){
     switch(code){
       case 'weak-password' :
         return const SignUpWithEmailANdpasswordfailure('Please enter a stronger password');
       case 'invalid-email' :
         return const SignUpWithEmailANdpasswordfailure('email is not valid or badly formatted');
       case 'email-already-in-use' :
         return const SignUpWithEmailANdpasswordfailure('an account already exists for that email');
       case 'operation-not-allowed' :
         return const SignUpWithEmailANdpasswordfailure('Operation is not allowed. Please contact support');
       case 'user-disabled' :
         return const SignUpWithEmailANdpasswordfailure('this user has been disabled. please contact support for help');

       default : return const SignUpWithEmailANdpasswordfailure();
     }
  }
}