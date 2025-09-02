
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';

extension DateOnlyFormat on DateTime {
  
  String get yMd {
    return DateFormat('yyyy-MM-dd').format(this);
  }
}
