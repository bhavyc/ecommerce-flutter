class Endpoints {
  // Change to your server base URL
  static const baseUrl = "http://192.168.0.12:5000/api";

  // Auth
  static const register = "/auth/register";
  static const login = "/auth/login";
  static const logout = "/auth/logout";
  static const profile = "/auth/profile";

  // Cart
  static const cart = "/cart";
  static const cartAdd = "/cart/add";
  static const cartRemove = "/cart/remove";
  static const cartClear = "/cart/clear";

  // Deals
  static const deals = "/deals";
  static String dealById(String id) => "/deals/$id";
  static String claimDeal(String id) => "/deals/claim/$id";

  // Normal Deals
  static const normalDeals = "/normal-deals";
  static const normalDealsFeatured = "/normal-deals/featured";
  static String normalDealById(String id) => "/normal-deals/$id";

  // Drops
  static const drops = "/drops";
  static const dailyDrop = "/daily-drop";
  static const unlockDrop = "/unlock-drop";
  static String dropById(String id) => "/drops/$id";

  // Membership
  static const status = "/status";
  static const buyMembership = "/buy";
  static const verifyMembership = "/verify";

  // Orders
  static const orderCreate = "/orders/create";
  static const verifyPayment = "/orders/verify-payment";
  static const cancelOrder = "/order/cancel";
  static const orders = "/orders";
  static String orderById(String id) => "/orders/$id";

  // Wallet
  static const wallet = "/wallet";
  static const walletOrder = "/wallet/order";
  static const walletVerify = "/wallet/verify";

  // QA
  static String qa(String productId) => "/qa/$productId";
  static String answerQa(String questionId) => "/qa/answer/$questionId";

  // Compare
  static const compare = "/compare";
  static const compareAdd = "/compare/add";
  static String compareRemove(String id) => "/compare/remove/$id";
  static const compareClear = "/compare/clear";

  // Game
  static const gameStatus = "/game/status";
  static const gameWater = "/game/water";

  // Search & Category
  static const search = "/search";
  static const categories = "/categories";
  static String categoryItems(String name) => "/categories/$name";

  // Payout
  static const payoutRequest = "/request";
  static const payoutHistory = "/history";
}
