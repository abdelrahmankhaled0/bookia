import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

pushTo(BuildContext context, String newScreen, {Object? extra}) {
  context.push(newScreen, extra: extra);
}

pushReplacementTo(BuildContext context, String newScreen, {Object? extra}) {
  context.pushReplacement(newScreen, extra: extra);
}

pop(BuildContext context) {
  context.pop();
}
