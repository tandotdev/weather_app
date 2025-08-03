import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:weather_app/hourly_forecast_item.dart' show HourlyForcastItem;


class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather App',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){}, 
          icon:const Icon(Icons.refresh))
        ],
       ),
       body: Padding(
         padding: const EdgeInsets.all(16.0),
         child: Column(
          children: [
            // main card
           SizedBox(
            width: double.infinity,
             child: Card(
              elevation: 10,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
               child: ClipRRect(
                borderRadius : BorderRadius.circular(16),
                 child: BackdropFilter(
                  filter: ImageFilter.blur(
                   sigmaX: 10,
                   sigmaY: 10,
                  ),
                   child: Padding(
                     padding: const EdgeInsets.all(16.0),
                     child: Column(
                      children: [
                        Text('300°F',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          
                        ),
                        ),
                        const SizedBox(height: 16,),
                        Icon(Icons.cloud, size: 64,),
                         const SizedBox(height: 16,),
                        Text('Rain',
                        style: TextStyle(fontSize: 20),)
                      ],
                     ),
                   ),
                 ),
               ),
             ),
           ),
            const SizedBox(height: 20,),
            Align(
              alignment: Alignment.centerLeft,
              child: const Text('weather Forecast ',
              style: TextStyle(
                fontSize: 26,
              fontWeight: FontWeight.bold,
              
              ),
              ),
            ),
            const SizedBox(height:16),
            const SingleChildScrollView(
               scrollDirection : Axis.horizontal,
              child: Row(
                children: [
                  HourlyForcastItem (),
                  HourlyForcastItem (),
                  HourlyForcastItem (),
                  HourlyForcastItem (),
                  HourlyForcastItem(),
                ],
              ),
            ),
            
            // weather forcast card
             
             const SizedBox(height: 20,),
             Align(
              alignment: Alignment.centerLeft,
               child: const Text(
                'Additional Information ',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                           
               ),
             ),
             const SizedBox(height: 16),
             Row(
              children: [
                Column(
               children: [
                Icon(Icons.water_drop,
                size:42,
                ),
                const SizedBox(height: 8),
                Text('Humidity ',
                
                ),
                const SizedBox(height: 8),
                Text('91',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold
                ),
                ),
               ],
                ),
              ],
             )
          ],
         ),
       ),
      );
  }
}
