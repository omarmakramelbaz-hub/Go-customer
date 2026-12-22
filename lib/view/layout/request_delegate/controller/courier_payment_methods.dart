import 'package:flutter/foundation.dart';

import '../../../../helpers/networking/api_helper.dart';
import '../../../../helpers/networking/urls.dart';

/// The online payment methods the server can collect for a courier request
/// ('mobile_wallet', 'card'). Empty until the server confirms them, so the
/// customer is never offered a method the request would be refused for.
final ValueNotifier<Set<String>> courierOnlineMethods = ValueNotifier(const {});

Future<void> loadCourierOnlineMethods() async {
  final response = await ApiHelper.instance.get('${Urls.baseUrl}go-orders/capabilities', hasToken: false);
  courierOnlineMethods.value = response.state == ResponseState.complete ? onlineMethodsFrom(response.data) : const {};
}

Set<String> onlineMethodsFrom(dynamic body) {
  final data = body is Map ? body['data'] : null;
  final methods = data is Map && data['schema_ready'] == true ? data['payment_methods'] : null;
  if (methods is! List) return const {};
  return methods.whereType<String>().where(const {'mobile_wallet', 'card'}.contains).toSet();
}
