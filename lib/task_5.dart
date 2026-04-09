import 'package:flutter/material.dart';

class task_5 extends StatefulWidget {
  const task_5({super.key});

  @override
  State<task_5> createState() => _task_5State();
}

class _task_5State extends State<task_5> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('responsive'),
      ),
      body: LayoutBuilder(
          builder: (context, constraints){
            double totalwidth=constraints.maxWidth;
            return Row(
              children: [
                Container(
                  height: double.infinity,
                  width: totalwidth * 0.2,
                  color: Colors.redAccent,
                  child: Text('20% box'),
                ),
                Container(
                  height: double.infinity,
                  width: totalwidth*0.3,
                  color: Colors.greenAccent,
                ),

                Container(
                  height: double.infinity,
                  width: totalwidth*0.5,
                  color: Colors.yellowAccent,
                  child: Text('50 percente'),
                )
              ],
            );
          })
    );
  }
}

    