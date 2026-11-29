/*
congress_fahrplan
This is the dart file containing the Room StatelessWidget.
SPDX-License-Identifier: GPL-2.0-only
Copyright (C) 2019 - 2021 Benjamin Schilling
*/

import 'package:congress_fahrplan/model/talk.dart';
import 'package:material_ui/material_ui.dart';

class Room extends StatelessWidget {
  final String? name;
  final List<Talk>? talks;

  static int numberOfRooms = 0;
  static List<String> namesOfRooms = [];

  Room({
    this.name,
    this.talks,
  });

  factory Room.fromJson(json, String name, DateTime day) {
    return Room(name: name, talks: jsonToTalkList(json, name, day));
  }

  static List<Talk> jsonToTalkList(json, String name, DateTime day) {
    List<Talk> talkList = [];
    for (var j in json) {
      Talk t = Talk.fromJson(j, name);
      t.setDay(day);
      talkList.add(t);
    }
    return talkList;
  }

  @override
  build(BuildContext context) {
    return Card();
  }
}
