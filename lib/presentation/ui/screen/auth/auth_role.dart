enum AuthRole { customer, owner }

extension AuthRoleExt on AuthRole {
  String get name {
    switch (this) {
      case AuthRole.owner:
        return 'owner';
      case AuthRole.customer:
      default:
        return 'customer';
    }
  }
}
