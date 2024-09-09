//
//  DDVipTool.m
//  ins
//
//  Created by DaVinci on 2023/8/9.
//

#import "DDVipTool.h"

@implementation DDVipTool
+ (void)setIsVip:(BOOL)isVip{
    [[NSUserDefaults standardUserDefaults] setBool:isVip forKey:@"UserDefaults_isVip"];
    [[NSUserDefaults standardUserDefaults] synchronize];
}
+ (BOOL)isVip{
    return [[NSUserDefaults standardUserDefaults] boolForKey:@"UserDefaults_isVip"];
}

+ (void)setExpires_date_ms:(NSString *)expires_date_ms{
    [[NSUserDefaults standardUserDefaults] setObject:expires_date_ms forKey:@"expires_date_ms"];
    [[NSUserDefaults standardUserDefaults] synchronize];
}

+(NSString *)expires_date_ms{
    return [[NSUserDefaults standardUserDefaults] objectForKey:@"expires_date_ms"];
}


+(void)setIapType:(NSNumber *)iapType {
    
    [[NSUserDefaults standardUserDefaults] setObject:iapType forKey:@"Defaults_iapType"];
    [[NSUserDefaults standardUserDefaults] synchronize];
}
+ (NSNumber *)iapType {
    return [[NSUserDefaults standardUserDefaults] objectForKey:@"Defaults_iapType"] ?:@1;
}
@end
