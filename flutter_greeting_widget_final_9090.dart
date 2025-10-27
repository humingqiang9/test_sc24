import 'package:flutter/material.dart';

class FlutterGreetingWidgetFinal extends StatelessWidget {
  const FlutterGreetingWidgetFinal({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[50],
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 170,
              height: 170,
              decoration: BoxDecoration(
                color: Colors.blueGrey[100],
                borderRadius: BorderRadius.circular(85),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blueGrey[200]!.withOpacity(0.5),
                    blurRadius: 15,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: Center(
                child: Icon(
                  Icons.apps,
                  size: 100,
                  color: Colors.blueGrey[700],
                ),
              ),
            ),
            SizedBox(height: 40),
            Text(
              'Welcome to Flutter!',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey[800],
              ),
            ),
            SizedBox(height: 15),
            Text(
              'Build beautiful, high-performance apps for any platform',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 17,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: 40),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildFeatureRow(Icons.phone_android, 'Mobile Apps'),
                  Divider(height: 25, color: Colors.grey[300]),
                  _buildFeatureRow(Icons.language, 'Web Apps'),
                  Divider(height: 25, color: Colors.grey[300]),
                  _buildFeatureRow(Icons.desktop_windows, 'Desktop Apps'),
                ],
              ),
            ),
            SizedBox(height: 40),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blueGrey[700]!, Colors.blueGrey[900]!],
                ),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                'Start Building Today',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureRow(IconData icon, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(
            icon,
            size: 30,
            color: Colors.blueGrey[600],
          ),
          SizedBox(width: 15),
          Text(
            text,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.blueGrey[800],
            ),
          ),
        ],
      ),
    );
  }
}