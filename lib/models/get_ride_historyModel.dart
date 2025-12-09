class GetRideHistoryModel {
  bool? success;
  List<Data>? data;
  Pagination? pagination;
  String? message;

  GetRideHistoryModel({this.success, this.data, this.pagination, this.message});

  GetRideHistoryModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null
        ? (json['data'] as List).map((e) => Data.fromJson(e)).toList()
        : [];
    pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data?.map((e) => e.toJson()).toList(),
      'pagination': pagination?.toJson(),
      'message': message,
    };
  }
}

class Data {
  StartLocation? startLocation;
  StartLocation? endLocation;
  String? sId;
  String? userId;
  String? orderStatus;
  double? distance;
  int? duration;
  String? weather;
  String? traffic;
  int? totalFare;
  String? paymentMethod;
  String? orderType;
  int? promoCodeDiscount;
  List<String>? rejectedByDrivers;
  List<dynamic>? notifiedDrivers;
  List<dynamic>? cancellationHistory;
  String? createdAt;
  String? updatedAt;
  int? iV;
  DriverId? driverId;
  String? rideOtp;
  VehicleId? vehicleId;
  String? id;

  Data({
    this.startLocation,
    this.endLocation,
    this.sId,
    this.userId,
    this.orderStatus,
    this.distance,
    this.duration,
    this.weather,
    this.traffic,
    this.totalFare,
    this.paymentMethod,
    this.orderType,
    this.promoCodeDiscount,
    this.rejectedByDrivers,
    this.notifiedDrivers,
    this.cancellationHistory,
    this.createdAt,
    this.updatedAt,
    this.iV,
    this.driverId,
    this.rideOtp,
    this.vehicleId,
    this.id,
  });

  Data.fromJson(Map<String, dynamic> json) {
    startLocation = json['startLocation'] != null
        ? StartLocation.fromJson(json['startLocation'])
        : null;
    endLocation = json['endLocation'] != null
        ? StartLocation.fromJson(json['endLocation'])
        : null;

    sId = json['_id'];
    userId = json['userId'];
    orderStatus = json['orderStatus'];
    distance = (json['distance'] as num?)?.toDouble();
    duration = json['duration'];
    weather = json['weather'];
    traffic = json['traffic'];
    totalFare = json['totalFare'];
    paymentMethod = json['paymentMethod'];
    orderType = json['orderType'];
    promoCodeDiscount = json['promoCodeDiscount'];

    rejectedByDrivers = json['rejectedByDrivers'] != null
        ? List<String>.from(json['rejectedByDrivers'])
        : [];

    notifiedDrivers = json['notifiedDrivers'] != null
        ? List<dynamic>.from(json['notifiedDrivers'])
        : [];

    cancellationHistory = json['cancellationHistory'] != null
        ? List<dynamic>.from(json['cancellationHistory'])
        : [];

    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];

    driverId =
    json['driverId'] != null ? DriverId.fromJson(json['driverId']) : null;

    rideOtp = json['rideOtp'];

    vehicleId = json['vehicleId'] != null
        ? VehicleId.fromJson(json['vehicleId'])
        : null;

    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    return {
      'startLocation': startLocation?.toJson(),
      'endLocation': endLocation?.toJson(),
      '_id': sId,
      'userId': userId,
      'orderStatus': orderStatus,
      'distance': distance,
      'duration': duration,
      'weather': weather,
      'traffic': traffic,
      'totalFare': totalFare,
      'paymentMethod': paymentMethod,
      'orderType': orderType,
      'promoCodeDiscount': promoCodeDiscount,
      'rejectedByDrivers': rejectedByDrivers,
      'notifiedDrivers': notifiedDrivers,
      'cancellationHistory': cancellationHistory,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': iV,
      'driverId': driverId?.toJson(),
      'rideOtp': rideOtp,
      'vehicleId': vehicleId?.toJson(),
      'id': id,
    };
  }
}

class StartLocation {
  String? address;
  String? type;
  List<double>? coordinates;

  StartLocation({this.address, this.type, this.coordinates});

  StartLocation.fromJson(Map<String, dynamic> json) {
    address = json['address'];
    type = json['type'];
    coordinates = json['coordinates'] != null
        ? (json['coordinates'] as List)
        .map((e) => (e as num).toDouble())
        .toList()
        : [];
  }

  Map<String, dynamic> toJson() {
    return {
      'address': address,
      'type': type,
      'coordinates': coordinates,
    };
  }
}

class DriverId {
  String? sId;
  String? phone;
  String? otp;
  bool? startDuty;
  int? rating;
  String? verificationStatus;
  bool? isCancelledAnyOrder;
  bool? disable;
  bool? isProfileCompleted;
  String? createdAt;
  String? updatedAt;
  int? iV;
  String? vehicleId;

  DriverId({
    this.sId,
    this.phone,
    this.otp,
    this.startDuty,
    this.rating,
    this.verificationStatus,
    this.isCancelledAnyOrder,
    this.disable,
    this.isProfileCompleted,
    this.createdAt,
    this.updatedAt,
    this.iV,
    this.vehicleId,
  });

  DriverId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    phone = json['phone'];
    otp = json['otp'];
    startDuty = json['startDuty'];
    rating = json['rating'];
    verificationStatus = json['verificationStatus'];
    isCancelledAnyOrder = json['isCancelledAnyOrder'];
    disable = json['disable'];
    isProfileCompleted = json['isProfileCompleted'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    vehicleId = json['vehicleId'];
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': sId,
      'phone': phone,
      'otp': otp,
      'startDuty': startDuty,
      'rating': rating,
      'verificationStatus': verificationStatus,
      'isCancelledAnyOrder': isCancelledAnyOrder,
      'disable': disable,
      'isProfileCompleted': isProfileCompleted,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': iV,
      'vehicleId': vehicleId,
    };
  }
}

class VehicleId {
  Location? location;
  String? sId;
  String? vehicleName;
  String? vehicleNumber;
  String? vehicleType;
  String? vehicleColor;
  String? vehicleModel;
  int? vehicleYear;
  int? vehicleCapacity;
  String? vehicleStatus;
  String? driverId;
  String? createdAt;
  String? updatedAt;
  int? iV;

  VehicleId({
    this.location,
    this.sId,
    this.vehicleName,
    this.vehicleNumber,
    this.vehicleType,
    this.vehicleColor,
    this.vehicleModel,
    this.vehicleYear,
    this.vehicleCapacity,
    this.vehicleStatus,
    this.driverId,
    this.createdAt,
    this.updatedAt,
    this.iV,
  });

  VehicleId.fromJson(Map<String, dynamic> json) {
    location =
    json['location'] != null ? Location.fromJson(json['location']) : null;
    sId = json['_id'];
    vehicleName = json['vehicleName'];
    vehicleNumber = json['vehicleNumber'];
    vehicleType = json['vehicleType'];
    vehicleColor = json['vehicleColor'];
    vehicleModel = json['vehicleModel'];
    vehicleYear = json['vehicleYear'];
    vehicleCapacity = json['vehicleCapacity'];
    vehicleStatus = json['vehicleStatus'];
    driverId = json['driverId'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    return {
      'location': location?.toJson(),
      '_id': sId,
      'vehicleName': vehicleName,
      'vehicleNumber': vehicleNumber,
      'vehicleType': vehicleType,
      'vehicleColor': vehicleColor,
      'vehicleModel': vehicleModel,
      'vehicleYear': vehicleYear,
      'vehicleCapacity': vehicleCapacity,
      'vehicleStatus': vehicleStatus,
      'driverId': driverId,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': iV,
    };
  }
}

class Location {
  String? type;
  List<double>? coordinates;

  Location({this.type, this.coordinates});

  Location.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    coordinates = json['coordinates'] != null
        ? (json['coordinates'] as List)
        .map((e) => (e as num).toDouble())
        .toList()
        : [];
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'coordinates': coordinates,
    };
  }
}

class Pagination {
  int? page;
  int? limit;
  int? total;
  int? pages;

  Pagination({this.page, this.limit, this.total, this.pages});

  Pagination.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    limit = json['limit'];
    total = json['total'];
    pages = json['pages'];
  }

  Map<String, dynamic> toJson() {
    return {
      'page': page,
      'limit': limit,
      'total': total,
      'pages': pages,
    };
  }
}
