//
//  DDAnalyzeTool.m
//  ins
//
//  Created by DaVinci on 2023/8/22.
//

#import "DDAnalyzeTool.h"
#import <ThinkingSDK.h>

@implementation DDAnalyzeTool
+ (instancetype)shareInstance{
    
    static DDAnalyzeTool *instance;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[DDAnalyzeTool alloc] init];
    });
    return instance;
}

-(void)initializeApi{
            // debug
        TDConfig *config = [[TDConfig alloc] init];
        config.debugMode = ThinkingAnalyticsDebugOnly;
        ThinkingAnalyticsSDK *instance = [ThinkingAnalyticsSDK startWithAppId:@"7bfe3435973b4523bcce52da6e6dd3d7" withUrl:@"https://ss.seamobi.org" withConfig:config];
        [ThinkingAnalyticsSDK setLogLevel:TDLoggingLevelDebug];
    
     [instance getDeviceId];
    
              //release
//        TDConfig *config = [[TDConfig alloc] initWithAppId:@"7bfe3435973b4523bcce52da6e6dd3d7" serverUrl:@"https://ss.seamobi.org"];
//        ThinkingAnalyticsSDK *instance = [ThinkingAnalyticsSDK startWithConfig: config];
        // 用户的登录唯一标识，此数据对应上报数据里的#account_id，此时#account_id的值为TA
        [instance login:[[UIDevice currentDevice] uuid]];
        //设置公共事件属性
        NSMutableDictionary *superProperties = [NSMutableDictionary new];
        [superProperties setValue:@"ins1-ios@seamobi" forKey:@"appcode"];//字符串
        [superProperties setValue:@"AppStore" forKey:@"user_channel"];//数字
        [instance setSuperProperties:superProperties];//设置公共事件属性
        // 开启自动采集事件(安装，启动，关闭事件)
        [instance enableAutoTrack:ThinkingAnalyticsEventTypeAll];
}

-(void)track:(NSString *)event properties:(NSDictionary *)propertiesDict{
    [[ThinkingAnalyticsSDK sharedInstance] track:event properties:propertiesDict];  
}

-(void)server_track:(NSDictionary *)paragram{
    
    AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
    manager.requestSerializer = [AFJSONRequestSerializer serializer];
    NSMutableDictionary *paramters = [[NSMutableDictionary alloc] initWithDictionary:paragram];
    [self addCommentWith:paramters];
    [manager POST:@"https://ins.freeapptools.com/report.php" parameters:paramters headers:@{} progress:^(NSProgress * _Nonnull downloadProgress) {} success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
        
    } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {}];
}
-(void)addCommentWith:(NSMutableDictionary *)paramters{
    NSDictionary *dict = [[NSUserDefaults standardUserDefaults] objectForKey:UserDefaultIpinfo];
    if(dict){
        [paramters sui_setObj:dict[@"country"] forKey:@"country"];
        [paramters sui_setObj:dict[@"org"] forKey:@"isp"];
        [paramters sui_setObj:dict[@"ip"] forKey:@"ip"];
    }
    [paramters sui_setObj:[DDLanguageTool preferredLanguage] forKey:@"lang"];
    [paramters sui_setObj:[[NSBundle mainBundle] objectForInfoDictionaryKey:@"CFBundleIdentifier"] forKey:@"pk"];
    [paramters sui_setObj:[[[[NSBundle mainBundle] infoDictionary] objectForKey:@"CFBundleShortVersionString"] sui_replaceString:@"." withString:@""] forKey:@"ver"];
    [paramters sui_setObj:[[UIDevice currentDevice] uuid] forKey:@"uuid"];
    [paramters sui_setObj:[DDDeviceInfoTool networkType] forKey:@"network_type"];
    [paramters sui_setObj:[[NSUserDefaults standardUserDefaults] objectForKey:UserDefaultfirstInstallTime]?:@"" forKey:@"firstInstallTime"];
    [paramters sui_setObj:[DDDeviceInfoTool phoneSystemVersion] forKey:@"sdk"];
    [paramters sui_setObj:[DDDeviceInfoTool getOperatorInfomation] forKey:@"operator"];
    [paramters sui_setObj:[NSString stringWithFormat:@"%ld",(long)[DDDeviceInfoTool applicationLaunchedCurrentTimestamp]] forKey:@"session_id"];
    [paramters sui_setBool:NO forKey:@"is_vip"];
    [paramters sui_setBool:NO forKey:@"is_root"];
    [paramters sui_setObj:[UIDevice currentDevice].model forKey:@"phone_model"];
    [paramters sui_setObj:[UIDevice currentDevice].systemVersion forKey:@"phone_sdk"];
    [paramters sui_setObj: [NSTimeZone systemTimeZone].name forKey:@"timezone"];
    [paramters sui_setObj: @"" forKey:@"campaign"];
    [paramters sui_setObj: @"" forKey:@"channel"];
}
@end
