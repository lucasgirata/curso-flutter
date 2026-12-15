import 'carro.dart';

main () {
  Carro carro = Carro(150);
  while(!carro.limite()){
    print('Carro acelerou 5 KM/h. Velocidade atual: ${carro.acelerar()}');
  }
  while(carro.velocidadeAtual > 0) {
    print('Carro freiou 5 KM/h. Velocidade atual: ${carro.freiar()}');
  }
}