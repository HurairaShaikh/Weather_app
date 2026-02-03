import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mj/addtional_item.dart';
//import 'package:mj/find.dart';
import 'package:mj/hourly_item.dart';
import 'package:http/http.dart' as http;
import 'package:mj/sceret.dart';

class weatherapp extends StatefulWidget {
  const weatherapp({super.key});

  @override
  State<weatherapp> createState() => weatherappState();
}

class weatherappState extends State<weatherapp> {
  Future<Map<String, dynamic>> getapi() async {
    try {
      String city = "Karachi";

      final res = await http.get(Uri.parse(
          "http://api.openweathermap.org/data/2.5/forecast?q=$city,&APPID=$apikey"));

      final data = jsonDecode(res.body);

      if (data["cod"] != "200") {
        throw "An Unexpected error occured";
      }
      return data;
    } catch (e) {
      throw e.toString();
    }
  }

  TimeOfDay? timeOfDay;
  bool isDaytime = DateTime.now().hour >= 6 && DateTime.now().hour < 18;

  var style =
      TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.bold);
  var styles =
      TextStyle(color: Colors.black, fontSize: 15, fontWeight: FontWeight.bold);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Weather App",
          style: style,
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              setState(() {});
            },
            icon: Icon(Icons.refresh),
          ),
        ],
      ),
      body: Center(
        child: FutureBuilder(
          future: getapi(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return CircularProgressIndicator();
            }
            if (snapshot.hasError) {
              return Text(snapshot.error.toString());
            }
            final data = snapshot.data!;
            final current = data["list"][0];
            final currenttemp = current["main"]["temp"];
            final temp = (currenttemp - 273).toStringAsFixed(2);
            final sky = current["weather"][0]["main"];
            final humidity = current["main"]["humidity"];
            final pressure = current["main"]["pressure"];
            final windspeed = current["wind"]["speed"];
            return Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Card(
                      elevation: 10,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                          child: Column(
                            children: [
                              SizedBox(
                                height: 10,
                              ),
                              Text(
                                "$temp °C",
                                style: styles,
                              ),
                              SizedBox(
                                height: 15,
                              ),
                              Icon(
                                sky == "Clouds" || sky == "Rain"
                                    ? Icons.cloud
                                    : sky == "Clear" && isDaytime
                                        ? Icons.sunny
                                        : Icons.nightlight,
                                size: 45,
                              ),
                              SizedBox(
                                height: 15,
                              ),
                              Text(
                                sky,
                                style: styles,
                              ),
                              SizedBox(
                                height: 10,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Hourly Forecast",
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  // SingleChildScrollView(
                  //   scrollDirection: Axis.horizontal,
                  //   child: Row(children: [
                  //     for (int i = 0; i < 5; i++)
                  //       HourlyItem(
                  //         time: data["list"][i]["dt_txt"]
                  //             .toString()
                  //             .substring(11),
                  //         icon: data["list"][i + 1]["weather"][0]["main"] ==
                  //                     "Clouds" ||
                  //                 data["list"][i + 1]["weather"][0]["main"] ==
                  //                     "Rain"
                  //             ? Icons.cloud
                  //             : data["list"][i + 1]["weather"][0]["main"] ==
                  //                     "Clear"
                  //                 ? Icons.nightlight
                  //                 : Icons.sunny,
                  //         value:
                  //             "${(data["list"][i + 1]["main"]["temp"] - 273).toStringAsFixed(2)} °C",
                  //       ),
                  //   ]),
                  // ),
                  SizedBox(
                    height: 140,
                    child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 5,
                        itemBuilder: (context, index) {
                          final time =
                              DateTime.parse(data["list"][index]["dt_txt"]);
                          return HourlyItem(
                            time: DateFormat.j().format(time),
                            icon: data["list"][index + 1]["weather"][0]
                                            ["main"] ==
                                        "Clouds" ||
                                    data["list"][index + 1]["weather"][0]
                                            ["main"] ==
                                        "Rain"
                                ? Icons.cloud
                                : data["list"][index + 1]["weather"][0]
                                            ["main"] ==
                                        "Clear" && isDaytime
                                    ? Icons.sunny
                                    : Icons.nightlight_round_outlined,
                            value:
                                "${(data["list"][index + 1]["main"]["temp"] - 273).toStringAsFixed(2)} °C",
                          );
                        }),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Additional Information",
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      AddtionalItem(
                        icon: Icons.water_drop,
                        label: "Humidity",
                        value: "$humidity",
                      ),
                      AddtionalItem(
                        icon: Icons.air,
                        label: "Wind Speed",
                        value: "$windspeed",
                      ),
                      AddtionalItem(
                        icon: Icons.beach_access,
                        label: "Pressure",
                        value: "$pressure",
                      ),
                    ],
                  ),
                
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
