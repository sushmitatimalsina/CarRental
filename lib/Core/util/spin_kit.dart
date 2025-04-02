import 'dart:ui';

import 'package:carrentalsystem/Core/util/color_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class Loader {
 static backdropFilter(context) {
    return Center(
      child: SizedBox(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 4, sigmaY: 3),
          child: SafeArea(
            child: Stack(
              children: [
                const Center(
                  child: SpinKitCircle(color: Colors.orange)
                ),
                Container(
                  height: MediaQuery.of(context).size.height,
                  color: Colors.white.withOpacity(0),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}