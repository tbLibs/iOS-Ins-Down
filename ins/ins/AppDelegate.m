//
//  AppDelegate.m
//  ins
//
//  Created by DaVinci on 2023/7/27.
//

#import "AppDelegate.h"
#import "DDNavigationController.h"
#import "DDRepostViewController.h"
#import "InsGuideIntroVC.h"

#import "DDTabbarControllerConfig.h"
#import <UserNotifications/UserNotifications.h>
#import "DDRepostDetailViewController.h"
#import <AppTrackingTransparency/AppTrackingTransparency.h>
#import <Flurry_iOS_SDK/Flurry_iOS_SDK.h>
#import <ThinkingSDK.h>

#import <FirebaseCore.h>
#import "DDIAPTool.h"

#import "DDCaptionViewController.h"
#import "DDHashTagsViewController.h"
#import "DDScheduleViewController.h"
#import <FIRRemoteConfig.h>

#import <CoreTelephony/CTCellularData.h>
#import <GCDWebServer/GCDWebServer.h>
#import "Armchair.h"
#import "FloatingButtonManager.h"
#import <GoogleMobileAds/GoogleMobileAds.h>
#import <ins-Swift.h>

@interface AppDelegate ()<UNUserNotificationCenterDelegate,UITabBarControllerDelegate> {
    GCDWebServer* _webServer;
}
@property(nonatomic, strong) FIRRemoteConfig *remoteConfig;
@end

@implementation AppDelegate


- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    self.window = [[UIWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
    [self initAdmob];
    [self customizeInterface];
    [self firstInstall];
    [self Getipinfo];
    [self installData];
    [self initIAP];
    [self initNotification];
    [self setPayInfo];
    //test
    [self initFirebase];
    [self initFlurry];
    [self initThinkingData];
    [self configRealm];
    [self initArmchair];
    [self initLocalNotice];
    self.window.rootViewController = [[DDLaunchViewController alloc] init];
    [self.window makeKeyAndVisible];
    UINavigationBarAppearance *appearance = [[UINavigationBarAppearance alloc] init];
    [appearance configureWithTransparentBackground];
    [UINavigationBar appearance].standardAppearance = appearance;
    [UINavigationBar appearance].scrollEdgeAppearance = appearance;
    
    
//    GCDWebServer* webServer = [[GCDWebServer alloc] init];
//    [webServer addGETHandlerForBasePath:@"/" directoryPath:NSHomeDirectory() indexFilename:nil cacheAge:3600 allowRangeRequests:YES];
//    [webServer startWithOptions:@{GCDWebServerOption_Port: @(8080)} error:nil];
//    NSLog(@"Visit %@ in your web browser", webServer.serverURL.absoluteString);
    
    return YES;
}

/// 初始化本地通知
- (void)initLocalNotice {
    [[DDLocalNotice shared] addObserver];
}

/// 初始化Armchair
- (void)initArmchair {
    [[ArmchairTool shared] configArmchair];
}

/// 初始化Admob
- (void)initAdmob {
    [[GADMobileAds sharedInstance] startWithCompletionHandler:^(GADInitializationStatus * _Nonnull status) {
        NSLog(@"status=%@", status)
    }];
}

-(void)setPayInfo{
    // 在此设置内购的票据校验，防止掉单问题的发生
    [[XYStore defaultStore] registerReceiptVerifier:[XYStoreiTunesReceiptVerifier shareInstance]];
    // 在此设置内购的票据校验，防止掉单问题的发生
    [[XYStore defaultStore] registerTransactionPersistor:[XYStoreUserDefaultsPersistence shareInstance]];
    //设置共享密钥，判断是否已购买产品
    [XYStoreiTunesReceiptVerifier shareInstance].sharedSecretKey=[DDIAPTool shareInstance].sharedSecretKey;
}

-(void)setNormalRootVC{
    DDTabbarControllerConfig *config = [[DDTabbarControllerConfig alloc] init];
    config.tabBarController.delegate = [DDRoute shared];
    [DDCommon shared].ddTabBarController = config.tabBarController;
    self.window.rootViewController =config.tabBarController;
}

- (BOOL)application:(UIApplication *)application continueUserActivity:(NSUserActivity *)userActivity restorationHandler:(void (^)(NSArray * _Nullable))restorationHandler {
    if ([userActivity.activityType isEqualToString:NSUserActivityTypeBrowsingWeb]) {
        NSURL *url = userActivity.webpageURL;
        // 处理通用链接
        [self handleUniversalLink:url];
    }
    return YES;
}

- (void)handleUniversalLink:(NSURL *)url {
    NSString *path = url.path;
    if ([path isEqual:@"/Home"]) {
        DDTabbarControllerConfig *config = [[DDTabbarControllerConfig alloc] init];
        config.tabBarController.delegate = [DDRoute shared];
        config.tabBarController.selectedIndex = 0;
        [self customizeInterface];
        __weak typeof(self)weakself = self;
        dispatch_async(dispatch_get_main_queue(), ^{
            weakself.window.rootViewController =config.tabBarController;
        });
        
    } else if ([path isEqual:@"/Caption"]){
        
        DDTabbarControllerConfig *config = [[DDTabbarControllerConfig alloc] init];
        config.tabBarController.delegate = [DDRoute shared];
        config.tabBarController.selectedIndex = 1;
        UINavigationController *nvc = config.tabBarController.selectedViewController;
        [self customizeInterface];
        __weak typeof(self)weakself = self;
        dispatch_async(dispatch_get_main_queue(), ^{
            weakself.window.rootViewController =config.tabBarController;
        });
        
        
        DDCaptionViewController *vc = [[DDCaptionViewController alloc] init];
        [nvc pushViewController:vc animated:YES];
        
    }else if ([path isEqual:@"/HashTags"]){
        DDTabbarControllerConfig *config = [[DDTabbarControllerConfig alloc] init];
        config.tabBarController.delegate = [DDRoute shared];
        config.tabBarController.selectedIndex = 1;
        UINavigationController *nvc = config.tabBarController.selectedViewController;
        [self customizeInterface];
        __weak typeof(self)weakself = self;
        dispatch_async(dispatch_get_main_queue(), ^{
            weakself.window.rootViewController =config.tabBarController;
        });
        
        
        DDHashTagsViewController *vc = [[DDHashTagsViewController alloc] init];
        [nvc pushViewController:vc animated:YES];
    }else if ([path isEqual:@"/Schedule"]){
        DDTabbarControllerConfig *config = [[DDTabbarControllerConfig alloc] init];
        config.tabBarController.delegate = [DDRoute shared];
        config.tabBarController.selectedIndex = 1;
        UINavigationController *nvc = config.tabBarController.selectedViewController;
        [self customizeInterface];
        __weak typeof(self)weakself = self;
        dispatch_async(dispatch_get_main_queue(), ^{
            weakself.window.rootViewController =config.tabBarController;
        });
        DDScheduleViewController *vc = [[DDScheduleViewController alloc] init];
        [nvc pushViewController:vc animated:YES];
    }else{
       
    }

}

- (void)customizeInterface {
  
    if (@available(iOS 13.0, *)) {
        UITabBar *tabBar = [UITabBar appearance];
        [tabBar setTintColor:[UIColor colorWithHexString:@"#3797ef"]];
        [tabBar setUnselectedItemTintColor:[[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.5]];
    }else {
        // 设置文字属性
        // 普通状态下的文字属性
        NSMutableDictionary *normalAttrs = [NSMutableDictionary dictionary];
        normalAttrs[NSForegroundColorAttributeName] = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.5];
        normalAttrs[NSFontAttributeName] = [UIFont fontWithName:@"Poppins-Regular" size:11];
        // 选中状态下的文字属性
        NSMutableDictionary *selectedAttrs = [NSMutableDictionary dictionary];
        selectedAttrs[NSForegroundColorAttributeName] = [UIColor colorWithHexString:@"#3797ef"];
        selectedAttrs[NSFontAttributeName] = [UIFont fontWithName:@"Poppins-Regular" size:11];
        UITabBarItem *tabBar = [UITabBarItem appearance];
        [tabBar setTitleTextAttributes:normalAttrs forState:UIControlStateNormal];
        [tabBar setTitleTextAttributes:selectedAttrs forState:UIControlStateSelected];
    }
}
-(void)installData{
    [UIApplication sharedApplication].statusBarStyle = UIStatusBarStyleLightContent;
    
    CSToastStyle *style = [[CSToastStyle alloc] initWithDefaultStyle];

    // this is just one of many style options
    style.backgroundColor = [UIColor colorWithHexString:@"#3797EF"];
    style.messageColor = [UIColor whiteColor];
    [CSToastManager setSharedStyle:style];
    
    
    SDImageCache *imageCache = [SDImageCache sharedImageCache];
    SDImageCacheConfig *cacheConfig = imageCache.config;
    cacheConfig.maxDiskAge = -1;
}
-(void)firstInstall{
    BOOL isNoFirstInstall = [[NSUserDefaults standardUserDefaults] boolForKey:UserDefaultfirstInstall];
    if(isNoFirstInstall){
        
    }else{
        [self networkStatus];
        //第一次
        [[NSUserDefaults standardUserDefaults] setBool:YES forKey:UserDefaultfirstInstall];
        [[NSUserDefaults standardUserDefaults] setObject:[NSString stringWithFormat:@"%ld",(long)[DDDeviceInfoTool applicationLaunchedCurrentTimestamp]] forKey:UserDefaultfirstInstallTime];
        
        
    }
}
-(void)readPastboard{
    [[ThinkingAnalyticsSDK sharedInstance] track:@"ins_detect_from_clipboard"];
    UIPasteboard *pasteboard = [UIPasteboard generalPasteboard];
    NSString *string = [pasteboard.string copy];
    if(pasteboard.hasStrings){
        [[ThinkingAnalyticsSDK sharedInstance] track:@"ins_detect_from_clipboard_delog"];
        if(string.length == 0){
            [[ThinkingAnalyticsSDK sharedInstance] track:@"ins_detect_from_clipboard_dissagree"];
            
        }else{
            [[DDAnalyzeTool shareInstance] track:@"ins_detect_from_clipboard_agree" properties:@{ @"islink": string?:@""}];
        }
    }
    if(string.length == 0){
        return;
    }
    [[DDAnalyzeTool shareInstance] track:@"ins_detect" properties:@{ @"islink": string?:@""}];
    if([string sui_isInsURL]){
        [[NSNotificationCenter defaultCenter] postNotificationName:NOTIFACATIION_PASTEBOARD_STRING object:string];
    }else{
        [[DDAnalyzeTool shareInstance] track:@"ins_detect" properties:@{ @"site": @"other"}];
        [[DDAnalyzeTool shareInstance] track:@"ins_detect" properties:@{@"noislink":string?:@""}];
    }
}
-(void)applicationDidBecomeActive:(UIApplication *)application{
    [ATTrackingManager requestTrackingAuthorizationWithCompletionHandler:^(ATTrackingManagerAuthorizationStatus status) {}];
    if(ATTrackingManager.trackingAuthorizationStatus == ATTrackingManagerAuthorizationStatusDenied){
        [ATTrackingManager requestTrackingAuthorizationWithCompletionHandler:^(ATTrackingManagerAuthorizationStatus status) {}];
    }
    [[AppOpenAdManager shared] showAdIfAvailable];
    NSLog(@"App 已经进入前台并激活，可以交互了");
}
//- (void)applicationDidBecomeActive:(UIApplication *)application {
//    NSLog(@"已经获得焦点：%s",__func__);
//}
//
//- (void)applicationWillResignActive:(UIApplication *)application {
//    NSLog(@"将要释放焦点：%s",__func__);
//}
//
//- (void)applicationDidEnterBackground:(UIApplication *)application {
//    NSLog(@"已经进入后台：%s",__func__);
//}

- (void)applicationWillEnterForeground:(UIApplication *)application {
    [self readPastboard];
    [DDCommon shared].isHotLaunch = true;
    NSLog(@"App 从后台即将进入前台，但还没激活");
}

//- (void)applicationWillTerminate:(UIApplication *)application {
//
//    NSLog(@"程序将要退出：%s",__func__);
//}


-(void)Getipinfo{
    [[AFHTTPSessionManager manager] GET:@"https://ipinfo.io/json" parameters:nil headers:@{} progress:^(NSProgress * _Nonnull downloadProgress) {
        } success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
            [[NSUserDefaults standardUserDefaults] setObject:responseObject forKey:UserDefaultIpinfo];
            [self initializeNetparameter];
        } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
            [self initializeNetparameter];
        }];
}
-(void)initFirebase{
    [FIRApp configure];
//    self.remoteConfig = [FIRRemoteConfig remoteConfig];
//    FIRRemoteConfigSettings *remoteConfigSettings = [[FIRRemoteConfigSettings alloc] init];
//    remoteConfigSettings.minimumFetchInterval = 0;
//    self.remoteConfig.configSettings = remoteConfigSettings;
//    [self.remoteConfig fetchAndActivateWithCompletionHandler:^(FIRRemoteConfigFetchAndActivateStatus status, NSError * _Nullable error) {
//        if (status == FIRRemoteConfigFetchAndActivateStatusSuccessFetchedFromRemote) {
//            FIRRemoteConfigValue *value =   [self.remoteConfig configValueForKey:@"iapType"];
//            if (value.numberValue) {
//                DDVipTool.iapType = value.numberValue;
//            }
//        }
//    }];
}
-(void)initFlurry{
        FlurrySessionBuilder* builder = [[[[FlurrySessionBuilder new]
                      withLogLevel:FlurryLogLevelAll]
                      withCrashReporting:YES]
                      withSessionContinueSeconds:10];
        [Flurry startSession:@"SFJB3R659ZG78SNVBM42" withSessionBuilder:builder];
}
-(void)initThinkingData{
    [[DDAnalyzeTool shareInstance] initializeApi];
}
-(void)initializeNetparameter{

    AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
    manager.responseSerializer = [AFHTTPResponseSerializer  serializer];
    manager.responseSerializer.acceptableContentTypes  = [NSSet setWithObjects:@"text/html",@"application/json", @"text/json" ,@"text/javascript", nil];
  
    
    
    NSMutableDictionary *paramters = [[NSMutableDictionary alloc] init];
    [self addCommentWith:paramters];
    NSString *parametersString = [self URLString:paramters];
    NSString *encodeString =  [ASDESTools encodeDesCBCWithString:parametersString];
    NSDictionary *encoodeParameters = [[NSDictionary alloc] initWithObjectsAndKeys:encodeString,@"v",nil];
    [manager GET:@"https://ins.freeapptools.com/ins.php" parameters:encoodeParameters headers:@{} progress:^(NSProgress * _Nonnull downloadProgress) {

        } success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {

            NSString *des_string = [[NSString alloc] initWithData:responseObject encoding:NSUTF8StringEncoding];
            NSString *json_string= [ASDESTools decodeDesCBCWithString:des_string];

            NSDictionary *dict_responseObject = [json_string mj_JSONObject];
             if([dict_responseObject.allKeys containsObject:@"err_code"]){
                if([[NSString sui_stringFromObject:dict_responseObject[@"err_code"]] integerValue] == 0){
                    [[NSUserDefaults standardUserDefaults] setObject:dict_responseObject forKey:UserDefaultNetParameter];
                }
            }
        } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {

        }];
}

-(NSString *)URLString:(NSDictionary *)dict{
    __block NSString *paramString = @"m=init";
    [dict enumerateKeysAndObjectsUsingBlock:^(NSString *  _Nonnull key, NSString *   _Nonnull obj, BOOL * _Nonnull stop) {
       paramString = [paramString stringByAppendingString:[NSString stringWithFormat:@"&%@=%@",key,obj]];
    }];
    return [paramString copy];
}
-(void)addCommentWith:(NSMutableDictionary *)paramters{
    
    NSDictionary *dict = [[NSUserDefaults standardUserDefaults] objectForKey:UserDefaultIpinfo];
    if(dict){
        [paramters sui_setObj:dict[@"country"] forKey:@"country"];
        [paramters sui_setObj:dict[@"org"] forKey:@"isp"];
    }
    [paramters sui_setObj:[[NSBundle mainBundle] objectForInfoDictionaryKey:@"CFBundleIdentifier"] forKey:@"pk"];
    [paramters sui_setObj:[DDLanguageTool preferredLanguage] forKey:@"lang"];
    [paramters sui_setObj:[[[[NSBundle mainBundle] infoDictionary] objectForKey:@"CFBundleShortVersionString"] sui_replaceString:@"." withString:@""] forKey:@"ver"];
    [paramters sui_setObj:[[UIDevice currentDevice] uuid] forKey:@"uuid"];
    [paramters sui_setObj:[DDDeviceInfoTool networkType] forKey:@"network_type"];
    [paramters sui_setObj:[[NSUserDefaults standardUserDefaults] objectForKey:UserDefaultfirstInstallTime]?:@"" forKey:@"firstInstallTime"];
    [paramters sui_setObj:[DDDeviceInfoTool phoneSystemVersion] forKey:@"sdk"];
    [paramters sui_setObj:[DDDeviceInfoTool getOperatorInfomation] forKey:@"operator"];
}

-(void)initIAP{
    
    [DDIAPTool shareInstance].production = NO;
    NSDate *datenow = [NSDate date];
    NSString *timeSp = [NSString stringWithFormat:@"%ld", (long)[datenow timeIntervalSince1970]*1000];
    if(DDVipTool.expires_date_ms.doubleValue >timeSp.doubleValue){
        DDVipTool.isVip = YES;
    }else{
        DDVipTool.isVip = NO;
    }
    [[DDIAPTool shareInstance] checkPurchaseStatus];
}

//通知
-(void)initNotification{
    UNUserNotificationCenter *center = [UNUserNotificationCenter currentNotificationCenter];
    center.delegate = self;
    [center requestAuthorizationWithOptions:UNAuthorizationOptionAlert|UNAuthorizationOptionSound completionHandler:^(BOOL granted, NSError * _Nullable error) {
        if (granted) {
            // 用户同意通知授权
        } else {
            // 用户拒绝通知授权
        }
    }];
}

//// The method will be called on the delegate only if the application is in the foreground. If the method is not implemented or the handler is not called in a timely manner then the notification will not be presented. The application can choose to have the notification presented as a sound, badge, alert and/or in the notification list. This decision should be based on whether the information in the notification is otherwise visible to the user.
- (void)userNotificationCenter:(UNUserNotificationCenter *)center willPresentNotification:(UNNotification *)notification withCompletionHandler:(void (^)(UNNotificationPresentationOptions options))completionHandler{
    completionHandler(UNNotificationPresentationOptionList | UNNotificationPresentationOptionBanner|UNNotificationPresentationOptionSound);
}

// The method will be called on the delegate when the user responded to the notification by opening the application, dismissing the notification or choosing a UNNotificationAction. The delegate must be set before the application returns from application:didFinishLaunchingWithOptions:.
- (void)userNotificationCenter:(UNUserNotificationCenter *)center didReceiveNotificationResponse:(UNNotificationResponse *)response withCompletionHandler:(void(^)(void))completionHandler {
    
    [[ThinkingAnalyticsSDK sharedInstance] track:@"click_notify_scheduie"];
    NSDictionary *dict = response.notification.request.content.userInfo;
    NSString * flag = dict[@"flag"];
    if ([flag isEqualToString:@"login/logout"]) {
        // 点击登录相关的通知
        
        
    } else {
        DDRepostDetailViewController *VC = [[DDRepostDetailViewController alloc] init];
        VC.repostType = 1;
        VC.repostModel = [DDRepostModel mj_objectWithKeyValues:dict];
        [[[DDKitTool sharemanager] getCurrentRootViewController].navigationController pushViewController:VC animated:YES];
    }
}
//
- (void)updateTabbarByLogin:(NSInteger)selectIndex controllers:(NSMutableArray *)controllers {
    DDTabbarControllerConfig *tabBarControllerConfig = [[DDTabbarControllerConfig alloc] init];
    CYLTabBarController *tabBarController = tabBarControllerConfig.tabBarController;
    [DDCommon shared].ddTabBarController = tabBarController;
    tabBarController.hidesBottomBarWhenPushed = YES;
    tabBarController.selectedIndex = selectIndex;
    tabBarController.delegate = [DDRoute shared];
    UINavigationController *nvc = tabBarController.selectedViewController;
    NSMutableArray *vcs = nvc.viewControllers.mutableCopy;
    [vcs addObjectsFromArray:controllers];
    [self customizeInterface];
    //解决奇怪的动画bug。异步执行
    __weak typeof(self)weakself = self;
    dispatch_async(dispatch_get_main_queue(), ^{
        [weakself.window setRootViewController:tabBarController];
        nvc.viewControllers = vcs;
    });
}


/*
 获取网络权限状态
 */
- (void)networkStatus{
    //2.根据权限执行相应的交互
    CTCellularData *cellularData = [[CTCellularData alloc] init];
      
    /*
     此函数会在网络权限改变时再次调用
     */
    cellularData.cellularDataRestrictionDidUpdateNotifier = ^(CTCellularDataRestrictedState state) {
        switch (state) {
            case kCTCellularDataRestricted:
         
                break;
            case kCTCellularDataNotRestricted:
                [[DDIAPTool shareInstance] requestProduct];

                break;
            case kCTCellularDataRestrictedStateUnknown:
                break;
                  
            default:
                break;
        }
    };
}

@end
