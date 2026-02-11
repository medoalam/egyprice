import 'dart:async';
import 'dart:math';

import '../models/app_models.dart';

class MockDataService {
  MockDataService._();

  static final Random _random = Random();

  // Placeholder API integration points.
  static Future<List<PricePoint>> fetchGoldPrices() async => _withNoise(_goldBase);
  static Future<List<PricePoint>> fetchUsdEgpRates() async => _withNoise(_usdBase);
  static Future<List<EconomicIndicator>> fetchEconomicIndicators() async => _indicators;

  /// Placeholder API call for metals endpoint.
  static Future<List<MetalPriceItem>> fetchMetalsPrices() async {
    return _withMetalNoise(_metalsBase);
  }

  /// Placeholder live stream for metals updates every 5 seconds.
  static Stream<List<MetalPriceItem>> liveMetalsStream() {
    return Stream<List<MetalPriceItem>>.periodic(
      const Duration(seconds: 5),
      (_) => _withMetalNoise(_metalsBase),
    ).startWith(_withMetalNoise(_metalsBase));
  }

  /// Placeholder API call for commodities endpoint.
  static Future<List<CommodityPriceItem>> fetchCommoditiesPrices() async {
    return _withCommodityNoise(_commoditiesBase);
  }

  /// Placeholder stream for daily commodities update.
  static Stream<List<CommodityPriceItem>> dailyCommoditiesStream() {
    return Stream<List<CommodityPriceItem>>.periodic(
      const Duration(days: 1),
      (_) => _withCommodityNoise(_commoditiesBase),
    ).startWith(_withCommodityNoise(_commoditiesBase));
  }

  /// Placeholder API call for investment opportunities.
  static Future<List<InvestmentItem>> fetchInvestments() async {
    return _investmentBase;
  }

  /// Placeholder API call for cars endpoint (latest 5 model years).
  static Future<List<CarItem>> fetchLatestCars() async {
    return _latest5YearCars();
  }


  /// Placeholder API call for latest news list.
  static Future<List<NewsItem>> fetchLatestNews() async {
    return _buildNewsItems();
  }

  static Stream<List<PricePoint>> liveTickerStream() {
    return Stream<List<PricePoint>>.periodic(
      const Duration(seconds: 5),
      (_) => _withNoise(_tickerBase),
    ).startWith(_withNoise(_tickerBase));
  }

  static Stream<List<NewsItem>> liveNewsStream() {
    return Stream<List<NewsItem>>.periodic(
      const Duration(seconds: 5),
      (_) => _buildNewsItems(),
    ).startWith(_buildNewsItems());
  }

  static Future<List<String>> fetchShortcutGroups() async {
    return const ['Metals', 'Commodities', 'Investment', 'Cars', 'Tools'];
  }

  static const List<EconomicIndicator> _indicators = [
    EconomicIndicator(title: 'Inflation', value: '33.5%', trend: '▼ 0.8%'),
    EconomicIndicator(title: 'Interest Rate', value: '27.25%', trend: '▬ Stable'),
    EconomicIndicator(title: 'Domestic Debt', value: 'EGP 8.3T', trend: '▲ 2.1%'),
    EconomicIndicator(title: 'External Debt', value: 'USD 165B', trend: '▲ 1.3%'),
    EconomicIndicator(title: 'Foreign Reserves', value: 'USD 35.3B', trend: '▲ 0.4%'),
    EconomicIndicator(title: 'Currency Strength Index', value: '42/100', trend: '▼ 1.1%'),
  ];

  static const List<MetalPriceItem> _metalsBase = [
    MetalPriceItem(name: 'Gold 24K', price: 5040, currency: 'EGP/g', icon: '🟡', change: 0),
    MetalPriceItem(name: 'Gold 21K', price: 4410, currency: 'EGP/g', icon: '🟨', change: 0),
    MetalPriceItem(name: 'Silver', price: 51.2, currency: 'EGP/g', icon: '⚪', change: 0),
    MetalPriceItem(name: 'Platinum', price: 1580, currency: 'EGP/g', icon: '🔘', change: 0),
    MetalPriceItem(name: 'Copper', price: 515, currency: 'EGP/kg', icon: '🟠', change: 0),
    MetalPriceItem(name: 'Aluminum', price: 132, currency: 'EGP/kg', icon: '🔩', change: 0),
    MetalPriceItem(name: 'Iron', price: 38500, currency: 'EGP/ton', icon: '⚙️', change: 0),
  ];

  static const List<CommodityPriceItem> _commoditiesBase = [
    CommodityPriceItem(name: 'Wheat', category: 'Food', price: 13800, unit: 'EGP/ton', icon: '🌾', change: 0),
    CommodityPriceItem(name: 'Rice', category: 'Food', price: 17500, unit: 'EGP/ton', icon: '🍚', change: 0),
    CommodityPriceItem(name: 'Sugar', category: 'Food', price: 28500, unit: 'EGP/ton', icon: '🧂', change: 0),
    CommodityPriceItem(name: 'Diesel', category: 'Fuels', price: 12.25, unit: 'EGP/liter', icon: '⛽', change: 0),
    CommodityPriceItem(name: 'Gasoline 95', category: 'Fuels', price: 15.0, unit: 'EGP/liter', icon: '🚗', change: 0),
    CommodityPriceItem(name: 'Natural Gas', category: 'Fuels', price: 7.0, unit: 'EGP/m³', icon: '🔥', change: 0),
    CommodityPriceItem(name: 'Cement', category: 'Raw Materials', price: 2350, unit: 'EGP/ton', icon: '🧱', change: 0),
    CommodityPriceItem(name: 'Lumber', category: 'Raw Materials', price: 12800, unit: 'EGP/m³', icon: '🪵', change: 0),
    CommodityPriceItem(name: 'Cotton', category: 'Raw Materials', price: 12500, unit: 'EGP/quintal', icon: '🧵', change: 0),
  ];

  static const List<CarItem> _carsBase = [
    CarItem(
      brand: 'Toyota',
      model: 'Corolla',
      year: 2025,
      price: 'EGP 1,650,000',
      imageUrl: 'https://images.unsplash.com/photo-1549925862-990f9f8c7f48?w=1200',
      specs: '1.6L engine, CVT, 7 airbags, fuel economy 6.8L/100km.',
      newsSource: 'AutoEgypt Daily',
    ),
    CarItem(
      brand: 'Toyota',
      model: 'Yaris',
      year: 2024,
      price: 'EGP 1,280,000',
      imageUrl: 'https://images.unsplash.com/photo-1503376780353-7e6692767b70?w=1200',
      specs: '1.5L engine, CVT, advanced safety package.',
      newsSource: 'Egypt Car Watch',
    ),
    CarItem(
      brand: 'Hyundai',
      model: 'Elantra AD',
      year: 2024,
      price: 'EGP 1,250,000',
      imageUrl: 'https://images.unsplash.com/photo-1494905998402-395d579af36f?w=1200',
      specs: '1.6L MPI, automatic, ABS + EBD, smart infotainment.',
      newsSource: 'Cairo Auto News',
    ),
    CarItem(
      brand: 'Hyundai',
      model: 'Tucson',
      year: 2023,
      price: 'EGP 2,550,000',
      imageUrl: 'https://images.unsplash.com/photo-1552519507-da3b142c6e3d?w=1200',
      specs: '1.6T, panoramic roof, lane assist, digital cluster.',
      newsSource: 'MENA Motors',
    ),
    CarItem(
      brand: 'Kia',
      model: 'Sportage',
      year: 2023,
      price: 'EGP 2,400,000',
      imageUrl: 'https://images.unsplash.com/photo-1580273916550-e323be2ae537?w=1200',
      specs: '1.6T, full LED, adaptive cruise, 6 airbags.',
      newsSource: 'Arab Wheels',
    ),
    CarItem(
      brand: 'Nissan',
      model: 'Sunny',
      year: 2022,
      price: 'EGP 890,000',
      imageUrl: 'https://images.unsplash.com/photo-1511919884226-fd3cad34687c?w=1200',
      specs: '1.5L engine, automatic, rear camera, dual airbags.',
      newsSource: 'Drive Egypt',
    ),
    CarItem(
      brand: 'MG',
      model: 'ZS',
      year: 2021,
      price: 'EGP 1,350,000',
      imageUrl: 'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?w=1200',
      specs: '1.5L SUV, cruise control, touchscreen, 6 airbags.',
      newsSource: 'Auto Arabia',
    ),
  ];

  static final List<InvestmentItem> _investmentBase = List<InvestmentItem>.generate(50, (index) {
    const types = ['Stock', 'Mutual Fund', 'Bond', 'Certificate', 'Treasury Bill'];
    const risk = ['Low', 'Medium', 'High'];
    final n = index + 1;

    return InvestmentItem(
      name: 'Investment $n',
      type: types[index % types.length],
      currentPrice: 1000 + (index * 75.5),
      returnsPercent: 8 + (index % 12) * 0.9,
      minimumInvestment: 500 + (index % 10) * 250,
      riskLevel: risk[index % risk.length],
      description:
          'Placeholder details for Investment $n. Integrate with backend to retrieve live price, historical chart, and recommendation rationale.',
      shariaCompliant: index % 3 == 0,
    );
  });

  static const List<PricePoint> _goldBase = [
    PricePoint(name: '24K', price: 5040, unit: 'EGP/g', change: 0),
    PricePoint(name: '21K', price: 4410, unit: 'EGP/g', change: 0),
    PricePoint(name: '18K', price: 3780, unit: 'EGP/g', change: 0),
    PricePoint(name: '14K', price: 2940, unit: 'EGP/g', change: 0),
  ];

  static const List<PricePoint> _usdBase = [
    PricePoint(name: 'Central Bank', price: 48.65, unit: 'EGP/USD', change: 0),
    PricePoint(name: 'Market', price: 49.20, unit: 'EGP/USD', change: 0),
  ];

  static const List<PricePoint> _tickerBase = [
    PricePoint(name: 'Gold', price: 4410, unit: 'EGP/g', change: 0),
    PricePoint(name: 'Silver', price: 51.2, unit: 'EGP/g', change: 0),
    PricePoint(name: 'USD/EGP', price: 48.7, unit: 'EGP', change: 0),
    PricePoint(name: 'Brent', price: 82.3, unit: 'USD/bbl', change: 0),
    PricePoint(name: 'Wheat', price: 268.0, unit: 'USD/t', change: 0),
  ];

  static List<CarItem> _latest5YearCars() {
    final latestYear = _carsBase.map((item) => item.year).reduce(max);
    final minYear = latestYear - 4;
    return _carsBase.where((item) => item.year >= minYear).toList();
  }

  static List<NewsItem> _buildNewsItems() {
    const categories = ['Education', 'Economy', 'Stock Market', 'Gold', 'Politics'];

    return List<NewsItem>.generate(20, (index) {
      final category = categories[index % categories.length];

      return NewsItem(
        title: '$category brief #${100 + _random.nextInt(900)}',
        category: category,
        source: 'EgyPrice Wire',
        timestamp: DateTime.now().subtract(Duration(minutes: index * 3)),
      );
    });
  }

  static List<MetalPriceItem> _withMetalNoise(List<MetalPriceItem> base) {
    return base.map((item) {
      final noise = (_random.nextDouble() - 0.5) * 0.02;
      final next = item.price * (1 + noise);
      return MetalPriceItem(
        name: item.name,
        price: double.parse(next.toStringAsFixed(2)),
        currency: item.currency,
        icon: item.icon,
        change: double.parse((noise * 100).toStringAsFixed(2)),
      );
    }).toList();
  }

  static List<CommodityPriceItem> _withCommodityNoise(List<CommodityPriceItem> base) {
    return base.map((item) {
      final noise = (_random.nextDouble() - 0.5) * 0.015;
      final next = item.price * (1 + noise);
      return CommodityPriceItem(
        name: item.name,
        category: item.category,
        price: double.parse(next.toStringAsFixed(2)),
        unit: item.unit,
        icon: item.icon,
        change: double.parse((noise * 100).toStringAsFixed(2)),
      );
    }).toList();
  }

  static List<PricePoint> _withNoise(List<PricePoint> base) {
    return base.map((item) {
      final noise = (_random.nextDouble() - 0.5) * 0.02;
      final next = item.price * (1 + noise);
      return PricePoint(
        name: item.name,
        price: double.parse(next.toStringAsFixed(2)),
        unit: item.unit,
        change: double.parse((noise * 100).toStringAsFixed(2)),
      );
    }).toList();
  }
}

extension StreamStartWith<T> on Stream<T> {
  Stream<T> startWith(T initialData) async* {
    yield initialData;
    yield* this;
  }
}
