import 'package:flutter/material.dart';
import 'tipCalculations.dart';

void main() => runApp(TipApp());

class TipApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tip Calculator',
      debugShowCheckedModeBanner: false,
      home: TipCalculator(),
    );
  }
}

class TipCalculator extends StatefulWidget {
  @override
  State<TipCalculator> createState() => _TipCalculatorState();
}

class _TipCalculatorState extends State<TipCalculator> {
  final TipCalculations logic = TipCalculations();

  String bill = "";
  String currency = "USD";
  ServiceLevel? _selectedService;
  bool slider = false;
  double customTip = 0;

  void showAlert(String title, String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text("OK"),
          ),
        ],
      ),
    );
  }

  void calculate() {
    if (bill.isEmpty || (_selectedService == null && !slider)) {
      showAlert("Incomplete Input",
          "Enter bill and select a service or use the slider.");
      return;
    }

    double billValue;
    try {
      billValue = double.parse(bill);
    } catch (e) {
      showAlert("Invalid Input", "Please enter a valid number.");
      return;
    }

    logic.calculate(
      bill: billValue,
      currency: currency,
      sliderPercent: slider ? customTip : null,
      service: slider ? null : _selectedService,
    );

    setState(() {});
  }

  void pickService(ServiceLevel value) {
    setState(() {
      _selectedService = value;
      slider = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Center(
          child: Text(
            "Tip Calculator",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontFamily: "Roboto",
            ),
          ),
        ),
      ),

      body: Container(
        color:Colors.white,
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 20),
                SizedBox(
                  width: 280,
                  child: TextField(
                    
                    keyboardType: TextInputType.numberWithOptions(decimal: true),
                    textAlign: TextAlign.center,
                    decoration: InputDecoration(

                      prefixIcon: Icon(Icons.attach_money, color: Colors.orange),
                      labelText: "Enter Bill Amount...",
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.orange, width: 2),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.orange, width: 2),
                      ),
                    ),
                    onChanged: (v) => bill = v,
                  ),
                ),

                SizedBox(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.monetization_on, color: Colors.grey),
                    SizedBox(width: 8),
                    Text("Currency:", style: TextStyle(fontSize: 16)),
                    SizedBox(width: 12),
                    DropdownButton(
                      value: currency,
                      items: const [
                        DropdownMenuItem(value: "USD", child: Text("USD")),
                        DropdownMenuItem(value: "LBP", child: Text("LBP")),
                      ],
                      onChanged: (val) => setState(() => currency = val!),
                    ),
                  ],
                ),

                SizedBox(height: 20),

                Column(
                  children: [
                    Text(
                      "Choose Service Level",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 8),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.sentiment_neutral, color: Colors.orange),
                        SizedBox(width: 4),
                        Radio<ServiceLevel>(
                          value: ServiceLevel.basic,
                          groupValue: _selectedService,
                          activeColor: Colors.orange,
                          onChanged: (v) => pickService(v!),
                        ),
                        SizedBox(width: 4),
                        Text("Basic (3%)"),
                      ],
                    ),


                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.sentiment_satisfied, color: Colors.orange),
                        SizedBox(width: 4),
                        Radio<ServiceLevel>(
                          value: ServiceLevel.good,
                          groupValue: _selectedService,
                          activeColor: Colors.orange,
                          onChanged: (v) => pickService(v!),
                        ),
                        SizedBox(width: 4),
                        Text("Good (7%)"),
                      ],
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.sentiment_very_satisfied, color: Colors.orange),
                        SizedBox(width: 4),
                        Radio<ServiceLevel>(
                          value: ServiceLevel.excellent,
                          groupValue: _selectedService,
                          activeColor: Colors.orange,
                          onChanged: (v) => pickService(v!),
                        ),
                        SizedBox(width: 4),
                        Text("Excellent (10%)"),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 20),

                Column(
                  children: [
                    Text("Or choose custom tip:"),
                    SizedBox(
                      width: 280,
                      child: Slider(
                        value: customTip,
                        min: 0,
                        max: 90,
                        divisions: 90,
                        label: "${customTip.round()}%",
                        activeColor: Colors.orange,
                        onChanged: (val) {
                          setState(() {
                            customTip = val;
                            slider = true;
                            _selectedService = null;
                          });
                        },
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 16),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                  ),
                  onPressed: calculate,
                  child: Text(
                    "Calculate",
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18),
                  ),
                ),

                SizedBox(height: 24),

                logic.tipUsd > 0 ? Container(
                  width: 320,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text("Tip:",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 18)),
                      SizedBox(height: 8),
                      Text(
                        "\$${logic.tipUsd.toStringAsFixed(2)}  =>  ${logic.tipLbp.toStringAsFixed(0)} LBP",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 12),
                      Text("Total:",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 18)),
                      SizedBox(height: 8),
                      Text(
                        "\$${logic.totalUsd.toStringAsFixed(2)}  =>  ${logic.totalLbp.toStringAsFixed(0)} LBP",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      if (logic.warning.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.only(top: 12),
                          child: Text(
                            logic.warning,
                            style: TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                    ],
                  ),
                )
                    : SizedBox(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
