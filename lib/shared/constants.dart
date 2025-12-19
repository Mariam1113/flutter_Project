import 'package:flutter/material.dart';

const decorationTextfield = InputDecoration(
  // to delete borders
  enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
  focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
  //fillColor:Color(value) ,
  filled: true,
  contentPadding: EdgeInsets.all(8),
);
