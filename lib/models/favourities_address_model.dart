class FavouritiesAddressModel {
  bool? success;
  int? count;
  List<Data>? data;

  FavouritiesAddressModel({this.success, this.count, this.data});

  FavouritiesAddressModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    count = json['count'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['count'] = this.count;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  Location? location;
  String? sId;
  String? userId;
  String? fullAddress;
  String? landmark;
  bool? isFavorite;
  int? favoriteOrder;
  bool? isDisabled;
  String? createdAt;
  String? updatedAt;
  int? iV;
  String? label;

  Data({
    this.location,
    this.sId,
    this.userId,
    this.fullAddress,
    this.landmark,
    this.isFavorite,
    this.favoriteOrder,
    this.isDisabled,
    this.createdAt,
    this.updatedAt,
    this.iV,
    this.label,
  });

  Data.fromJson(Map<String, dynamic> json) {
    location = json['location'] != null
        ? new Location.fromJson(json['location'])
        : null;
    sId = json['_id'];
    userId = json['userId'];
    fullAddress = json['fullAddress'];
    landmark = json['landmark'];
    isFavorite = json['isFavorite'];
    favoriteOrder = json['favoriteOrder'];
    isDisabled = json['isDisabled'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    label = json['label'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.location != null) {
      data['location'] = this.location!.toJson();
    }
    data['_id'] = this.sId;
    data['userId'] = this.userId;
    data['fullAddress'] = this.fullAddress;
    data['landmark'] = this.landmark;
    data['isFavorite'] = this.isFavorite;
    data['favoriteOrder'] = this.favoriteOrder;
    data['isDisabled'] = this.isDisabled;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    data['label'] = this.label;
    return data;
  }
}

class Location {
  List<double>? coordinates;
  String? type;

  Location({this.coordinates, this.type});

  Location.fromJson(Map<String, dynamic> json) {
    coordinates = json['coordinates'].cast<double>();
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['coordinates'] = this.coordinates;
    data['type'] = this.type;
    return data;
  }
}
