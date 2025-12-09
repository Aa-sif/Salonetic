class Urls{
  // static final String _baseUrl='http://103.150.68.149:8000';
  // static final String _baseUrl='http://192.168.0.191:8000';
  static final String _baseUrl='https://divulgatory-phuong-noneidetic.ngrok-free.dev';

  static String registerUser = "$_baseUrl/auth/register";

  static final String shopList='$_baseUrl/public/shops';
  static final String newShops='$_baseUrl/public/new';
  static final String recommended = '$_baseUrl/public/recommended';
  static final String recentView = "$_baseUrl/public/recent-view";
  static final String categories = "$_baseUrl/public/categories";

  static  final String book = "$_baseUrl/customer/book";
  static String customerBookings = "$_baseUrl/customer/bookings";
  static  final String cancelBooking = "$_baseUrl/customer/booking/cancel";

  static String shopServices(int id) => "$_baseUrl/public/shops/$id/services";
  static String shopStaff(int id) => "$_baseUrl/public/shops/$id/staff";

  static String ownerMyShop = "$_baseUrl/owner/my-shop";
  static String authMe = "$_baseUrl/auth/me";

  static String ownerCreateShop = "$_baseUrl/owner/create-shop";
  static String ownerUpdateShop (String newName)=> "$_baseUrl/owner/shop?name=$newName";
  static String ownerStaffList = "$_baseUrl/owner/staff";
  static String ownerAddStaff(String name, String role) => "$_baseUrl/owner/staff?name=$name&role=$role";
  static String ownerDeleteStaff(int id) => "$_baseUrl/owner/staff/$id";

  static String ownerGetServices = "$_baseUrl/owner/service";

  static String ownerAddService(String name, double cost, int duration) => "$_baseUrl/owner/service?name=$name&cost=$cost&duration=$duration";

  static String ownerDeleteService(int id) => "$_baseUrl/owner/service/$id";

  static String ownerBookings = "$_baseUrl/owner/bookings";

  static String ownerUpdateBookingStatus(int id, String status) => "$_baseUrl/owner/booking/$id/status?status=$status";
  static String ownerTodayAppointments = "$_baseUrl/owner/today-appointments";
}