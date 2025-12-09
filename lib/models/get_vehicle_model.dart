class GetVehicleDataModel {
  bool? success;
  String? message;
  List<Categories>? categories;

  GetVehicleDataModel({this.success, this.message, this.categories});

  GetVehicleDataModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];

    if (json['categories'] != null) {
      categories = <Categories>[];
      json['categories'].forEach((v) {
        categories!.add(Categories.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.categories != null) {
      data['categories'] = this.categories!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Categories {
  String? sId;
  String? cityId;
  String? name;
  String? image;
  int? baseFare;
  bool? disable;
  String? createdAt;
  String? updatedAt;
  int? iV;
  TotalFare? totalFare;

  Categories({
    this.sId,
    this.cityId,
    this.name,
    this.image,
    this.baseFare,
    this.disable,
    this.createdAt,
    this.updatedAt,
    this.iV,
    this.totalFare,
  });

  Categories.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    cityId = json['cityId'];
    name = json['name'];
    image = json['image'];
    baseFare = json['baseFare'];
    disable = json['disable'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    totalFare =
    json['totalFare'] != null ? TotalFare.fromJson(json['totalFare']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['_id'] = this.sId;
    data['cityId'] = this.cityId;
    data['name'] = this.name;
    data['image'] = this.image;
    data['baseFare'] = this.baseFare;
    data['disable'] = this.disable;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    if (this.totalFare != null) {
      data['totalFare'] = this.totalFare!.toJson();
    }
    return data;
  }
}

class TotalFare {
  double? totalFare;
  double? baseFare;
  double? distance;
  double? duration;
  Weather? weather;
  Traffic? traffic;
  Breakdown? breakdown;

  TotalFare({
    this.totalFare,
    this.baseFare,
    this.distance,
    this.duration,
    this.weather,
    this.traffic,
    this.breakdown,
  });

  TotalFare.fromJson(Map<String, dynamic> json) {
    totalFare = (json['totalFare'] ?? 0).toDouble();
    baseFare = (json['baseFare'] ?? 0).toDouble();
    distance = (json['distance'] ?? 0).toDouble();
    duration = (json['duration'] ?? 0).toDouble();

    weather = json['weather'] != null ? Weather.fromJson(json['weather']) : null;
    traffic = json['traffic'] != null ? Traffic.fromJson(json['traffic']) : null;
    breakdown = json['breakdown'] != null
        ? Breakdown.fromJson(json['breakdown'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['totalFare'] = this.totalFare;
    data['baseFare'] = this.baseFare;
    data['distance'] = this.distance;
    data['duration'] = this.duration;
    if (this.weather != null) data['weather'] = this.weather!.toJson();
    if (this.traffic != null) data['traffic'] = this.traffic!.toJson();
    if (this.breakdown != null) data['breakdown'] = this.breakdown!.toJson();
    return data;
  }
}

class Weather {
  String? condition;
  String? description;
  double? multiplier;

  Weather({
    this.condition,
    this.description,
    this.multiplier,
  });

  Weather.fromJson(Map<String, dynamic> json) {
    condition = json['condition'];
    description = json['description'];
    multiplier = (json['multiplier'] ?? 0).toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['condition'] = this.condition;
    data['description'] = this.description;
    data['multiplier'] = this.multiplier;
    return data;
  }
}

class Traffic {
  String? level;
  double? multiplier;

  Traffic({
    this.level,
    this.multiplier,
  });

  Traffic.fromJson(Map<String, dynamic> json) {
    level = json['level'];
    multiplier = (json['multiplier'] ?? 0).toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['level'] = this.level;
    data['multiplier'] = this.multiplier;
    return data;
  }
}

class Breakdown {
  double? basePricePerKm;
  double? distanceKm;
  double? weatherMultiplier;
  double? trafficMultiplier;

  Breakdown({
    this.basePricePerKm,
    this.distanceKm,
    this.weatherMultiplier,
    this.trafficMultiplier,
  });

  Breakdown.fromJson(Map<String, dynamic> json) {
    basePricePerKm = (json['basePricePerKm'] ?? 0).toDouble();
    distanceKm = (json['distanceKm'] ?? 0).toDouble();
    weatherMultiplier = (json['weatherMultiplier'] ?? 0).toDouble();
    trafficMultiplier = (json['trafficMultiplier'] ?? 0).toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['basePricePerKm'] = this.basePricePerKm;
    data['distanceKm'] = this.distanceKm;
    data['weatherMultiplier'] = this.weatherMultiplier;
    data['trafficMultiplier'] = this.trafficMultiplier;
    return data;
  }
}
