class PricePoint {
  const PricePoint({
    required this.name,
    required this.price,
    required this.unit,
    required this.change,
  });

  final String name;
  final double price;
  final String unit;
  final double change;
}

class EconomicIndicator {
  const EconomicIndicator({
    required this.title,
    required this.value,
    required this.trend,
  });

  final String title;
  final String value;
  final String trend;
}

class NewsItem {
  const NewsItem({
    required this.title,
    required this.category,
    required this.source,
    required this.timestamp,
  });

  final String title;
  final String category;
  final String source;
  final DateTime timestamp;
}

class CarItem {
  const CarItem({
    required this.brand,
    required this.model,
    required this.year,
    required this.price,
    required this.imageUrl,
    required this.specs,
    required this.newsSource,
  });

  final String brand;
  final String model;
  final int year;
  final String price;
  final String imageUrl;
  final String specs;
  final String newsSource;
}

class InvestmentItem {
  const InvestmentItem({
    required this.name,
    required this.type,
    required this.currentPrice,
    required this.returnsPercent,
    required this.minimumInvestment,
    required this.riskLevel,
    required this.description,
    required this.shariaCompliant,
  });

  final String name;
  final String type;
  final double currentPrice;
  final double returnsPercent;
  final double minimumInvestment;
  final String riskLevel;
  final String description;
  final bool shariaCompliant;
}

class MetalPriceItem {
  const MetalPriceItem({
    required this.name,
    required this.price,
    required this.currency,
    required this.icon,
    required this.change,
  });

  final String name;
  final double price;
  final String currency;
  final String icon;
  final double change;
}

class CommodityPriceItem {
  const CommodityPriceItem({
    required this.name,
    required this.category,
    required this.price,
    required this.unit,
    required this.icon,
    required this.change,
  });

  final String name;
  final String category;
  final double price;
  final String unit;
  final String icon;
  final double change;
}
