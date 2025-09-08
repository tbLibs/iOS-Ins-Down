//
//  insMarco.h
//  ins
//
//  Created by DaVinci on 2023/7/27.
//

#ifndef insMarco_h
#define insMarco_h
//
#define APP_Secret_Key IS_Real_APP ? @"8f062b66f69047dfb9f53039d331c846" : @"4d09466b40264791bf1e249dd568dd9f"
#define APP_product_id_week IS_Real_APP ? @"weekly_pro_default" : @"month_0_49"
#define APP_product_id_week_trial IS_Real_APP ? @"weekly_pro_default" : @"month_0_49"
#define APP_product_id_week_discount IS_Real_APP ? @"weekly_pro_default" : @"month_0_49"
#define APP_product_id_month IS_Real_APP ? @"repost_week_one" : @"LGTVRemote_yeay_3_99"

//realse
//#define APP_Secret_Key @"8f062b66f69047dfb9f53039d331c846"
//#define APP_product_id_week @"repost_week_one"
//#define APP_product_id_week_trial @"weekly_pro_default"
//#define APP_product_id_week_discount @"weekly_pro"
//#define APP_product_id_month @"repost_week_one"

#define IS_Real_APP ([[[NSBundle mainBundle] bundleIdentifier] isEqualToString:@"com.seamobitech.repost"])

#define USER_VIP_Statue_Change @"USER_VIP_Statue_Change"
#define USER_IAP_Success @"USER_IAP_Success"


#define USER_INS_login @"USER_INS_login"
#define USER_INS_login_SessionID @"USER_INS_login_SessionID"
#define USER_INS_login_UserAgent @"USER_INS_login_UserAgent"





#define IAP_KEYCHAIN_ServiceNamee @"insDownLoad_repost"
#define UserDefaultNetParameter @"UserDefaultNetParameter"
#define UserDefaultIpinfo @"UserDefaultIpinfo"

#define UserDefaultfirstInstall @"UserDefaultfirstInstall"

#define UserDefaultfirstInstallTime @"UserDefaultfirstInstallTime"


/**********************************************************小工具*************************************************************/
#define SCREENW [UIScreen mainScreen].bounds.size.width//screenwidth
#define SCREENH [UIScreen mainScreen].bounds.size.height//screenheight
#define DD_IS_IPHONE (UI_USER_INTERFACE_IDIOM() == UIUserInterfaceIdiomPhone)
#define DD_IS_IOS_11  ([[[UIDevice currentDevice] systemVersion] floatValue] >= 11.f)
#define DD_IS_IPHONE_X (DD_IS_IOS_11 && DD_IS_IPHONE && (MIN([UIScreen mainScreen].bounds.size.width, [UIScreen mainScreen].bounds.size.height) >= 375 && MAX([UIScreen mainScreen].bounds.size.width, [UIScreen mainScreen].bounds.size.height) >= 812))

#define StatusBar_Height [[UIApplication sharedApplication] statusBarFrame].size.height

#define Navigation_Height ([[UIApplication sharedApplication] statusBarFrame].size.height + self.navigationController.navigationBar.frame.size.height)
#define TabBar_Height (DD_IS_IPHONE_X ? 83 : 49)
#define TabBar_Bottom (DD_IS_IPHONE_X ? 34 : 0)

//多国语言包
#define STRING(stringkey)  NSLocalizedString(stringkey, nil)
/*****************************************************************************************************************************/

//
#define  NOTIFACATIION_PASTEBOARD_STRING @"Notification_pasteboard_String"



#endif /* insMarco_h */
