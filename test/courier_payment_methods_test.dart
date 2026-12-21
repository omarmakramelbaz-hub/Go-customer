import 'package:flutter_test/flutter_test.dart';
import 'package:go_drive_customer/view/layout/request_delegate/controller/courier_payment_methods.dart';

void main() {
  test('only the online methods the server confirms are offered', () {
    expect(onlineMethodsFrom({'data': {'schema_ready': true, 'payment_methods': ['cash', 'wallet', 'card']}}), {'card'});
    expect(onlineMethodsFrom({'data': {'schema_ready': true, 'payment_methods': ['cash', 'wallet']}}), isEmpty);
    expect(onlineMethodsFrom({'data': {'schema_ready': false, 'payment_methods': ['card']}}), isEmpty);
    expect(onlineMethodsFrom({'message': 'Not found'}), isEmpty);
    expect(onlineMethodsFrom(null), isEmpty);
  });
}
