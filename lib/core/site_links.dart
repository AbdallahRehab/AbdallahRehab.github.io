/// Every outbound destination in one place so hero, contact and footer can
/// never drift apart.
class SiteLinks {
  SiteLinks._();

  static const email = 'abdorehab95@gmail.com';
  static const linkedIn = 'https://www.linkedin.com/in/abdallahalirehab';
  static const recommendations = '$linkedIn/details/recommendations/';
  static const gitHub = 'https://github.com/AbdallahRehab';
  static const x = 'https://x.com/abdallahrehab2';

  /// wa.me takes the number in E.164 without the plus or a trunk zero.
  static const whatsApp = 'https://wa.me/201559292997';
  static const whatsAppLabel = '+20 155 929 2997';

  static const phone = 'tel:+201210730799';
  static const phoneLabel = '+20 121 073 0799';

  /// Opens WhatsApp with the first message written.
  static final bookCall =
      '$whatsApp?text=${Uri.encodeComponent("Hi Abdallah, I'd like to book a "
      'call about ')}';

  /// Served as a static file at the site root (web/cv.pdf), resolved against
  /// the current origin so it works both locally and on the deployed domain.
  static Uri get cv => Uri.base.resolve('cv.pdf');
}
