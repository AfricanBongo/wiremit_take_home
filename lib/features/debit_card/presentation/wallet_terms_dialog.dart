import 'dart:io';

import 'package:common_ui/common_ui.dart';
import 'package:material_ui/material_ui.dart';

void showWalletTermsDialog(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
    ),
    builder: (context) {
      return DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        minChildSize: 0.4,
        maxChildSize: 0.9,
        builder: (context, scrollController) {
          return Padding(
            padding: EdgeInsets.all(CommonDimens.pScreen),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: context.theme.colors.borderStrong,
                      borderRadius: CommonDimens.rFull,
                    ),
                  ),
                ),

                SizedBox(height: CommonDimens.s4),

                Text(
                  'Card Terms for Digital Wallets',
                  style: context.theme.textStyles.title,
                ),

                SizedBox(height: CommonDimens.s4),

                Expanded(
                  child: SingleChildScrollView(
                    controller: scrollController,
                    child: Text(
                      Platform.isIOS
                          ? _appleWalletTerms
                          : _googleWalletTerms,
                      style: context.theme.textStyles.body1.copyWith(
                        color: context.theme.colors.textSecondary,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: CommonDimens.s4),

                SizedBox(
                  width: double.infinity,
                  child: CommonPrimaryButton(
                    text: 'Done',
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}

const _appleWalletTerms = '''
Apple Wallet Terms & Conditions - Wiremit Visa Card

By adding your Wiremit Visa card to Apple Wallet, you agree to the following terms:

1. Tokenisation & Security
Your card number is replaced by a device-specific token. Your actual card number is not stored on your device or on Apple servers. Transactions are authorised using the token together with a transaction-specific dynamic security code.

2. Biometric Authorisation
Each payment made through Apple Wallet requires authentication via Face ID, Touch ID or your device passcode. You are responsible for keeping your device and passcode secure.

3. Data Sharing
When you add your card, Wiremit and the Visa network receive certain device and account information to verify your identity and to prevent fraud. This may include your device name, approximate location at the time of provisioning, and your Apple Account activity patterns.

4. Issuer Responsibility
Wiremit is the issuer of your Visa card. Apple is not a party to the transaction between you and any merchant. Any disputes regarding purchases must be directed to Wiremit or the merchant.

5. Suspension & Removal
Wiremit may suspend or remove your card from Apple Wallet if we detect suspicious activity, if your account is closed, or if required by law. You may remove your card from Apple Wallet at any time in the Wallet app.

6. Contactless Payments
When enabled, your device may be used for contactless payments at terminals that accept Visa payWave. Transaction limits are set by the merchant's terminal and your card settings within the Wiremit app.

7. Privacy
Apple's handling of your data during provisioning and payment is governed by the Apple Pay & Wallet Privacy Policy. Wiremit's handling of your data is governed by the Wiremit Privacy Policy available at wiremit.com/privacy.

8. Fees
Wiremit does not charge fees for adding your card to Apple Wallet. Standard transaction fees, foreign exchange margins and card fees continue to apply as described in your cardholder agreement.

9. Changes to Terms
Wiremit may update these terms at any time. Continued use of your card in Apple Wallet after a change constitutes acceptance of the revised terms.''';

const _googleWalletTerms = '''
Google Wallet Terms & Conditions - Wiremit Visa Card

By adding your Wiremit Visa card to Google Wallet, you agree to the following terms:

1. Tokenisation & Security
Your card number is replaced by a virtual account number (token) stored securely on your device. Your actual card number is not stored on the device. Each transaction uses a one-time token with a dynamic cryptogram to protect your payment details.

2. Device & Online Payments
Google Wallet stores both a device token for contactless payments and your card-on-file credentials for online payments through Google services. You may choose to disable card-on-file storage in your Google Wallet settings.

3. Authentication
Payments require your device screen lock (PIN, pattern, password, fingerprint or face unlock) to be enabled. You are responsible for keeping your device and authentication methods secure.

4. Data Sharing
When you add your card, Wiremit and the Visa network receive device and account information to verify your identity and prevent fraud. Google may share your device identifier, phone number and Google Account activity patterns with Wiremit for provisioning and ongoing fraud monitoring.

5. Issuer Responsibility
Wiremit is the issuer of your Visa card. Google is not a party to transactions between you and merchants. Payment disputes must be directed to Wiremit or the merchant.

6. Suspension & Removal
Wiremit may suspend or remove your card token if we detect suspicious activity, if your account is closed, or if required by law or the payment network. You may remove your card from Google Wallet at any time.

7. Contactless Payments
Your device may be used for contactless payments at terminals that accept Visa payWave. Transaction limits are determined by the merchant terminal and your card settings within the Wiremit app.

8. Privacy
Google's handling of your data is governed by the Google Payments Privacy Notice. Wiremit's handling of your data is governed by the Wiremit Privacy Policy available at wiremit.com/privacy.

9. Fees
Wiremit does not charge fees for adding your card to Google Wallet. Standard transaction fees, foreign exchange margins and card fees continue to apply as described in your cardholder agreement.

10. Changes to Terms
Wiremit may update these terms at any time. Continued use of your card in Google Wallet after a change constitutes acceptance of the revised terms.''';
