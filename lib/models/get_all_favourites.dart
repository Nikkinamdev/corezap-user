class GetAllFavouritesModel {
  bool? success;
  int? count;
  List<Data>? data;

  GetAllFavouritesModel({this.success, this.count, this.data});

  GetAllFavouritesModel.fromJson(Map<String, dynamic> json) {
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
  String? label;
  String? fullAddress;
  String? landmark;
  bool? isFavorite;
  int? favoriteOrder;
  bool? isDisabled;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Data(
      {this.location,
        this.sId,
        this.userId,
        this.label,
        this.fullAddress,
        this.landmark,
        this.isFavorite,
        this.favoriteOrder,
        this.isDisabled,
        this.createdAt,
        this.updatedAt,
        this.iV});

  Data.fromJson(Map<String, dynamic> json) {
    location = json['location'] != null
        ? new Location.fromJson(json['location'])
        : null;
    sId = json['_id'];
    userId = json['userId'];
    label = json['label'];
    fullAddress = json['fullAddress'];
    landmark = json['landmark'];
    isFavorite = json['isFavorite'];
    favoriteOrder = json['favoriteOrder'];
    isDisabled = json['isDisabled'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.location != null) {
      data['location'] = this.location!.toJson();
    }
    data['_id'] = this.sId;
    data['userId'] = this.userId;
    data['label'] = this.label;
    data['fullAddress'] = this.fullAddress;
    data['landmark'] = this.landmark;
    data['isFavorite'] = this.isFavorite;
    data['favoriteOrder'] = this.favoriteOrder;
    data['isDisabled'] = this.isDisabled;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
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
