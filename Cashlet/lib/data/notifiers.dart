//ValueNotifiers for managing state in the app by holding the data i.e current page index
//ValueListenerBuilder for listening to changes in the data i.e current page index

import 'package:flutter/material.dart';

ValueNotifier<int> selectedPageNotifier = ValueNotifier(0);
ValueNotifier<bool> isDarkModeNotifier = ValueNotifier(true);