

enum ServiceLevel { basic, good, excellent }

class TipCalculations {
  final double usdToLbp = 89500;
  double billInUsd = 0;
  double tipUsd = 0;
  double tipLbp = 0;
  double totalUsd = 0;
  double totalLbp = 0;
  String warning = "";

  double convertToUsd(double bill, String currency) {
    return currency == "USD" ? bill : bill / usdToLbp;
  }

  double getPercentageFromService(ServiceLevel level) {
    switch (level) {
      case ServiceLevel.basic:
        return 0.03;
      case ServiceLevel.good:
        return 0.07;
      case ServiceLevel.excellent:
        return 0.10;
    }
  }

  void calculate({
    required double bill,
    required String currency,
    double? sliderPercent,
    ServiceLevel? service,
  }) {
    double percent =
    sliderPercent != null ? sliderPercent / 100 : getPercentageFromService(service!);

    warning = percent > 0.25 ? "⚠ Tip is a little high!" : "";

    billInUsd = convertToUsd(bill, currency);
    tipUsd = billInUsd * percent;
    tipLbp = tipUsd * usdToLbp;
    totalUsd = billInUsd + tipUsd;
    totalLbp = totalUsd * usdToLbp;
  }
}
