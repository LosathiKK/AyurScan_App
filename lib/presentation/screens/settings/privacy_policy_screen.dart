import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ayurscan_app/data/providers/theme_provider.dart';
import 'package:ayurscan_app/data/providers/language_provider.dart';
import 'package:ayurscan_app/l10n/app_localizations.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<ThemeProvider, LanguageProvider>(
      builder: (context, themeProvider, languageProvider, child) {
        final localizations = AppLocalizations.of(context)!;
        final currentLanguage = languageProvider.currentLocale.languageCode;
        
        return Scaffold(
          backgroundColor: themeProvider.currentTheme.scaffoldBackgroundColor,
          appBar: _buildAppBar(context, localizations, themeProvider),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(localizations, themeProvider, currentLanguage),
                const SizedBox(height: 30),
                _buildPrivacyPolicyContent(themeProvider, currentLanguage),
              ],
            ),
          ),
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, AppLocalizations localizations, ThemeProvider themeProvider) {
    return AppBar(
      title: Text(
        localizations.privacyPolicy,
        style: TextStyle(
          color: themeProvider.currentTheme.colorScheme.onSurface,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: themeProvider.currentTheme.scaffoldBackgroundColor,
      elevation: 0,
      leading: IconButton(
        icon: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: themeProvider.currentTheme.dividerColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.arrow_back,
            size: 20,
            color: themeProvider.currentTheme.colorScheme.onSurface,
          ),
        ),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  Widget _buildHeader(AppLocalizations localizations, ThemeProvider themeProvider, String currentLanguage) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF53CF1E),
            Color(0xFF4CAF50),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF53CF1E).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const Icon(
              Icons.privacy_tip_outlined,
              size: 30,
              color: Color(0xFF53CF1E),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _getLocalizedTitle('privacyPolicy', currentLanguage),
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _getLocalizedSubtitle(currentLanguage),
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white70,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildPrivacyPolicyContent(ThemeProvider themeProvider, String currentLanguage) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: themeProvider.currentTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: themeProvider.currentTheme.dividerColor,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle('Privacy Policy', themeProvider),
          const SizedBox(height: 16),
          _buildParagraph('Last updated: September 10, 2025', themeProvider),
          const SizedBox(height: 16),
          _buildParagraph('This Privacy Policy describes Our policies and procedures on the collection, use and disclosure of Your information when You use the Service and tells You about Your privacy rights and how the law protects You.', themeProvider),
          const SizedBox(height: 16),
          _buildParagraph('We use Your Personal data to provide and improve the Service. By using the Service, You agree to the collection and use of information in accordance with this Privacy Policy. This Privacy Policy has been created with the help of the Privacy Policy Generator.', themeProvider),
          
          const SizedBox(height: 24),
          _buildSectionTitle('Interpretation and Definitions', themeProvider),
          const SizedBox(height: 16),
          _buildSubSectionTitle('Interpretation', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('The words of which the initial letter is capitalized have meanings defined under the following conditions. The following definitions shall have the same meaning regardless of whether they appear in singular or in plural.', themeProvider),
          
          const SizedBox(height: 16),
          _buildSubSectionTitle('Definitions', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('For the purposes of this Privacy Policy:', themeProvider),
          const SizedBox(height: 8),
          _buildDefinitionList(themeProvider),
          
          const SizedBox(height: 24),
          _buildSectionTitle('Collecting and Using Your Personal Data', themeProvider),
          const SizedBox(height: 16),
          _buildSubSectionTitle('Types of Data Collected', themeProvider),
          const SizedBox(height: 8),
          _buildSubSubSectionTitle('Personal Data', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('While using Our Service, We may ask You to provide Us with certain personally identifiable information that can be used to contact or identify You. Personally identifiable information may include, but is not limited to:', themeProvider),
          const SizedBox(height: 8),
          _buildBulletList([
            'Email address',
            'First name and last name',
            'Phone number',
            'Usage Data'
          ], themeProvider),
          
          const SizedBox(height: 16),
          _buildSubSubSectionTitle('Usage Data', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('Usage Data is collected automatically when using the Service.', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('Usage Data may include information such as Your Device\'s Internet Protocol address (e.g. IP address), browser type, browser version, the pages of our Service that You visit, the time and date of Your visit, the time spent on those pages, unique device identifiers and other diagnostic data.', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('When You access the Service by or through a mobile device, We may collect certain information automatically, including, but not limited to, the type of mobile device You use, Your mobile device unique ID, the IP address of Your mobile device, Your mobile operating system, the type of mobile Internet browser You use, unique device identifiers and other diagnostic data.', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('We may also collect information that Your browser sends whenever You visit our Service or when You access the Service by or through a mobile device.', themeProvider),
          
          const SizedBox(height: 16),
          _buildSubSectionTitle('Use of Your Personal Data', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('The Company may use Personal Data for the following purposes:', themeProvider),
          const SizedBox(height: 8),
          _buildBulletList([
            'To provide and maintain our Service, including to monitor the usage of our Service.',
            'To manage Your Account: to manage Your registration as a user of the Service. The Personal Data You provide can give You access to different functionalities of the Service that are available to You as a registered user.',
            'For the performance of a contract: the development, compliance and undertaking of the purchase contract for the products, items or services You have purchased or of any other contract with Us through the Service.',
            'To contact You: To contact You by email, telephone calls, SMS, or other equivalent forms of electronic communication, such as a mobile application\'s push notifications regarding updates or informative communications related to the functionalities, products or contracted services, including the security updates, when necessary or reasonable for their implementation.',
            'To provide You with news, special offers and general information about other goods, services and events which we offer that are similar to those that you have already purchased or enquired about unless You have opted not to receive such information.',
            'To manage Your requests: To attend and manage Your requests to Us.',
            'For business transfers: We may use Your information to evaluate or conduct a merger, divestiture, restructuring, reorganization, dissolution, or other sale or transfer of some or all of Our assets, whether as a going concern or as part of bankruptcy, liquidation, or similar proceeding, in which Personal Data held by Us about our Service users is among the assets transferred.',
            'For other purposes: We may use Your information for other purposes, such as data analysis, identifying usage trends, determining the effectiveness of our promotional campaigns and to evaluate and improve our Service, products, services, marketing and your experience.'
          ], themeProvider),
          
          const SizedBox(height: 8),
          _buildParagraph('We may share Your personal information in the following situations:', themeProvider),
          const SizedBox(height: 8),
          _buildBulletList([
            'With Service Providers: We may share Your personal information with Service Providers to monitor and analyze the use of our Service, to contact You.',
            'For business transfers: We may share or transfer Your personal information in connection with, or during negotiations of, any merger, sale of Company assets, financing, or acquisition of all or a portion of Our business to another company.',
            'With Affiliates: We may share Your information with Our affiliates, in which case we will require those affiliates to honor this Privacy Policy. Affiliates include Our parent company and any other subsidiaries, joint venture partners or other companies that We control or that are under common control with Us.',
            'With business partners: We may share Your information with Our business partners to offer You certain products, services or promotions.',
            'With other users: when You share personal information or otherwise interact in the public areas with other users, such information may be viewed by all users and may be publicly distributed outside.',
            'With Your consent: We may disclose Your personal information for any other purpose with Your consent.'
          ], themeProvider),
          
          const SizedBox(height: 16),
          _buildSubSectionTitle('Retention of Your Personal Data', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('The Company will retain Your Personal Data only for as long as is necessary for the purposes set out in this Privacy Policy. We will retain and use Your Personal Data to the extent necessary to comply with our legal obligations (for example, if we are required to retain your data to comply with applicable laws), resolve disputes, and enforce our legal agreements and policies.', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('The Company will also retain Usage Data for internal analysis purposes. Usage Data is generally retained for a shorter period of time, except when this data is used to strengthen the security or to improve the functionality of Our Service, or We are legally obligated to retain this data for longer time periods.', themeProvider),
          
          const SizedBox(height: 16),
          _buildSubSectionTitle('Transfer of Your Personal Data', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('Your information, including Personal Data, is processed at the Company\'s operating offices and in any other places where the parties involved in the processing are located. It means that this information may be transferred to — and maintained on — computers located outside of Your state, province, country or other governmental jurisdiction where the data protection laws may differ than those from Your jurisdiction.', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('Your consent to this Privacy Policy followed by Your submission of such information represents Your agreement to that transfer.', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('The Company will take all steps reasonably necessary to ensure that Your data is treated securely and in accordance with this Privacy Policy and no transfer of Your Personal Data will take place to an organization or a country unless there are adequate controls in place including the security of Your data and other personal information.', themeProvider),
          
          const SizedBox(height: 16),
          _buildSubSectionTitle('Delete Your Personal Data', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('You have the right to delete or request that We assist in deleting the Personal Data that We have collected about You.', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('Our Service may give You the ability to delete certain information about You from within the Service.', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('You may update, amend, or delete Your information at any time by signing in to Your Account, if you have one, and visiting the account settings section that allows you to manage Your personal information. You may also contact Us to request access to, correct, or delete any personal information that You have provided to Us.', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('Please note, however, that We may need to retain certain information when we have a legal obligation or lawful basis to do so.', themeProvider),
          
          const SizedBox(height: 16),
          _buildSubSectionTitle('Disclosure of Your Personal Data', themeProvider),
          const SizedBox(height: 8),
          _buildSubSubSectionTitle('Business Transactions', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('If the Company is involved in a merger, acquisition or asset sale, Your Personal Data may be transferred. We will provide notice before Your Personal Data is transferred and becomes subject to a different Privacy Policy.', themeProvider),
          
          const SizedBox(height: 8),
          _buildSubSubSectionTitle('Law enforcement', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('Under certain circumstances, the Company may be required to disclose Your Personal Data if required to do so by law or in response to valid requests by public authorities (e.g. a court or a government agency).', themeProvider),
          
          const SizedBox(height: 8),
          _buildSubSubSectionTitle('Other legal requirements', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('The Company may disclose Your Personal Data in the good faith belief that such action is necessary to:', themeProvider),
          const SizedBox(height: 8),
          _buildBulletList([
            'Comply with a legal obligation',
            'Protect and defend the rights or property of the Company',
            'Prevent or investigate possible wrongdoing in connection with the Service',
            'Protect the personal safety of Users of the Service or the public',
            'Protect against legal liability'
          ], themeProvider),
          
          const SizedBox(height: 16),
          _buildSubSectionTitle('Security of Your Personal Data', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('The security of Your Personal Data is important to Us, but remember that no method of transmission over the Internet, or method of electronic storage is 100% secure. While We strive to use commercially acceptable means to protect Your Personal Data, We cannot guarantee its absolute security.', themeProvider),
          
          const SizedBox(height: 24),
          _buildSectionTitle('Children\'s Privacy', themeProvider),
          const SizedBox(height: 16),
          _buildParagraph('Our Service does not address anyone under the age of 13. We do not knowingly collect personally identifiable information from anyone under the age of 13. If You are a parent or guardian and You are aware that Your child has provided Us with Personal Data, please contact Us. If We become aware that We have collected Personal Data from anyone under the age of 13 without verification of parental consent, We take steps to remove that information from Our servers.', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('If We need to rely on consent as a legal basis for processing Your information and Your country requires consent from a parent, We may require Your parent\'s consent before We collect and use that information.', themeProvider),
          
          const SizedBox(height: 24),
          _buildSectionTitle('Links to Other Websites', themeProvider),
          const SizedBox(height: 16),
          _buildParagraph('Our Service may contain links to other websites that are not operated by Us. If You click on a third party link, You will be directed to that third party\'s site. We strongly advise You to review the Privacy Policy of every site You visit.', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('We have no control over and assume no responsibility for the content, privacy policies or practices of any third party sites or services.', themeProvider),
          
          const SizedBox(height: 24),
          _buildSectionTitle('Changes to this Privacy Policy', themeProvider),
          const SizedBox(height: 16),
          _buildParagraph('We may update Our Privacy Policy from time to time. We will notify You of any changes by posting the new Privacy Policy on this page.', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('We will let You know via email and/or a prominent notice on Our Service, prior to the change becoming effective and update the "Last updated" date at the top of this Privacy Policy.', themeProvider),
          const SizedBox(height: 8),
          _buildParagraph('You are advised to review this Privacy Policy periodically for any changes. Changes to this Privacy Policy are effective when they are posted on this page.', themeProvider),
          
          const SizedBox(height: 24),
          _buildSectionTitle('Contact Us', themeProvider),
          const SizedBox(height: 16),
          _buildParagraph('If you have any questions about this Privacy Policy, You can contact us:', themeProvider),
          const SizedBox(height: 8),
          _buildBulletList(['By email: sanalikk01@gmail.com'], themeProvider),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, ThemeProvider themeProvider) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: themeProvider.currentTheme.colorScheme.primary,
      ),
    );
  }

  Widget _buildSubSectionTitle(String title, ThemeProvider themeProvider) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: themeProvider.currentTheme.colorScheme.onSurface,
      ),
    );
  }

  Widget _buildSubSubSectionTitle(String title, ThemeProvider themeProvider) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: themeProvider.currentTheme.colorScheme.onSurface,
      ),
    );
  }

  Widget _buildParagraph(String text, ThemeProvider themeProvider) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 14,
        height: 1.6,
        color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.8),
      ),
    );
  }

  Widget _buildBulletList(List<String> items, ThemeProvider themeProvider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items.map((item) => Padding(
        padding: const EdgeInsets.only(left: 16, bottom: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '• ',
              style: TextStyle(
                fontSize: 14,
                color: themeProvider.currentTheme.colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            Expanded(
              child: Text(
                item,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.6,
                  color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.8),
                ),
              ),
            ),
          ],
        ),
      )).toList(),
    );
  }

  Widget _buildDefinitionList(ThemeProvider themeProvider) {
    final definitions = [
      {'term': 'Account', 'definition': 'means a unique account created for You to access our Service or parts of our Service.'},
      {'term': 'Affiliate', 'definition': 'means an entity that controls, is controlled by or is under common control with a party, where "control" means ownership of 50% or more of the shares, equity interest or other securities entitled to vote for election of directors or other managing authority.'},
      {'term': 'Application', 'definition': 'refers to AyurScan, the software program provided by the Company.'},
      {'term': 'Company', 'definition': '(referred to as either "the Company", "We", "Us" or "Our" in this Agreement) refers to AyurScan.'},
      {'term': 'Country', 'definition': 'refers to: Sri Lanka'},
      {'term': 'Device', 'definition': 'means any device that can access the Service such as a computer, a cellphone or a digital tablet.'},
      {'term': 'Personal Data', 'definition': 'is any information that relates to an identified or identifiable individual.'},
      {'term': 'Service', 'definition': 'refers to the Application.'},
      {'term': 'Service Provider', 'definition': 'means any natural or legal person who processes the data on behalf of the Company. It refers to third-party companies or individuals employed by the Company to facilitate the Service, to provide the Service on behalf of the Company, to perform services related to the Service or to assist the Company in analyzing how the Service is used.'},
      {'term': 'Usage Data', 'definition': 'refers to data collected automatically, either generated by the use of the Service or from the Service infrastructure itself (for example, the duration of a page visit).'},
      {'term': 'You', 'definition': 'means the individual accessing or using the Service, or the company, or other legal entity on behalf of which such individual is accessing or using the Service, as applicable.'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: definitions.map((def) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: '${def['term']} ',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: themeProvider.currentTheme.colorScheme.primary,
                ),
              ),
              TextSpan(
                text: def['definition']!,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.6,
                  color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.8),
                ),
              ),
            ],
          ),
        ),
      )).toList(),
    );
  }

  String _getLocalizedTitle(String key, String currentLanguage) {
    switch (currentLanguage) {
      case 'si':
        switch (key) {
          case 'privacyPolicy':
            return 'පෞද්ගලිකත්ව ප්‍රතිපත්තිය';
          default:
            return key;
        }
      default:
        switch (key) {
          case 'privacyPolicy':
            return 'Privacy Policy';
          default:
            return key;
        }
    }
  }

  String _getLocalizedSubtitle(String currentLanguage) {
    switch (currentLanguage) {
      case 'si':
        return 'ඔබේ පෞද්ගලිකත්වය අපට වැදගත්ය';
      default:
        return 'Your privacy matters to us';
    }
  }
}
