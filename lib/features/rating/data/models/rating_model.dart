/*class RatingModel {
  int? id;
  int? userId;
  String? user;
  int? branchId;
  String? branch;
  int? rate;

  RatingModel(
      {this.id, this.userId, this.user, this.branchId, this.branch, this.rate});

  RatingModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    user = json['User'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    rate = json['Rate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    data['Rate'] = this.rate;
    return data;
  }
}*/
class RatingModel {
  int? id;
  int? userId;
  String? user;
  int? branchId;
  String? branch;
  int? rate;
  String? comment;
  DateTime? commentedAt;
  String? reply;
  String? repliedById;
  DateTime? repliedAt;
  int? status;

  RatingModel(
      {this.id,
        this.userId,
        this.user,
        this.branchId,
        this.branch,
        this.rate,
        this.comment,
        this.commentedAt,
        this.reply,
        this.repliedById,
        this.repliedAt,
        this.status});

  RatingModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    user = json['User'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    rate = json['Rate'];
    comment = json['Comment'];
    if (json['CommentedAt'] != null) {
      commentedAt = DateTime.tryParse(json['CommentedAt']);
    }
    // commentedAt = json['CommentedAt'];
    reply = json['Reply'];
    repliedById = json['RepliedById'];
    if (json['RepliedAt'] != null) {
      repliedAt = DateTime.tryParse(json['RepliedAt']);
    }
    // repliedAt = json['RepliedAt'];
    status = json['Status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    data['Rate'] = this.rate;
    data['Comment'] = this.comment;
    data['CommentedAt'] = this.commentedAt?.toIso8601String();
    // data['CommentedAt'] = this.commentedAt;
    data['Reply'] = this.reply;
    data['RepliedById'] = this.repliedById;
    data['RepliedAt'] = this.repliedAt?.toIso8601String();
    // data['RepliedAt'] = this.repliedAt;
    data['Status'] = this.status;
    return data;
  }
}