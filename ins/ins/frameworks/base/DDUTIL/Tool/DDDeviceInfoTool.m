//
//  DDDeviceInfoTool.m
//  ins
//
//  Created by DaVinci on 2023/8/4.
//

#import "DDDeviceInfoTool.h"
#import "Reachability.h"
#import <CoreTelephony/CTTelephonyNetworkInfo.h>
#import <CoreTelephony/CTCarrier.h>
@implementation DDDeviceInfoTool
+ (NSTimeInterval)applicationLaunchedCurrentTimestamp{

    NSDate * currentDate = [NSDate dateWithTimeIntervalSinceNow:0];
    
    return [currentDate timeIntervalSince1970] * 1000;

}

+ (NSString *)applicationTimestampString{
    
    NSDateFormatter* formatter = [[NSDateFormatter alloc] init];
    [formatter setDateFormat:@"yyyy-MM-dd HH:mm:ss"];
    NSDate* date = [NSDate dateWithTimeIntervalSince1970:[[self class] applicationLaunchedCurrentTimestamp]/ 1000.0];
    return [formatter stringFromDate:date];

}

+ (NSString *)applicationDisplayName{

    return appInfoDictionary()[@"CFBundleDisplayName"];
}

+ (NSString *)applicationVersion{

    return appInfoDictionary()[@"CFBundleShortVersionString"];
}

+ (NSString *)phoneSystemVersion{

    return [currentDevice() systemVersion];

}

+ (NSString *)phoneSystemName{

    return [currentDevice() systemName];
}

+ (NSString *)systemPreferredLanguage{
    
    return [NSLocale preferredLanguages][0];

}
+(NSString *)networkType{
    NSString *netconnType = @"";
       switch ([[Reachability reachabilityForInternetConnection]currentReachabilityStatus]) {
           case NotReachable:
               netconnType = @"NONE";
           case ReachableViaWiFi:
               netconnType = @"WIFI";
               break;
           case ReachableViaWWAN:
           {
               // 获取手机网络类型
               CTTelephonyNetworkInfo *info = [[CTTelephonyNetworkInfo alloc] init];
               
               NSString *currentStatus = info.currentRadioAccessTechnology;
               
               if ([currentStatus isEqualToString:@"CTRadioAccessTechnologyGPRS"]) {
                   
                   netconnType = @"GPRS";
               }else if ([currentStatus isEqualToString:@"CTRadioAccessTechnologyEdge"]) {
                   
                   netconnType = @"2.75G EDGE";
               }else if ([currentStatus isEqualToString:@"CTRadioAccessTechnologyWCDMA"]){
                   
                   netconnType = @"3G";
               }else if ([currentStatus isEqualToString:@"CTRadioAccessTechnologyHSDPA"]){
                   
                   netconnType = @"3.5G HSDPA";
               }else if ([currentStatus isEqualToString:@"CTRadioAccessTechnologyHSUPA"]){
                   
                   netconnType = @"3.5G HSUPA";
               }else if ([currentStatus isEqualToString:@"CTRadioAccessTechnologyCDMA1x"]){
                   
                   netconnType = @"2G";
               }else if ([currentStatus isEqualToString:@"CTRadioAccessTechnologyCDMAEVDORev0"]){
                   
                   netconnType = @"3G";
               }else if ([currentStatus isEqualToString:@"CTRadioAccessTechnologyCDMAEVDORevA"]){
                   
                   netconnType = @"3G";
               }else if ([currentStatus isEqualToString:@"CTRadioAccessTechnologyCDMAEVDORevB"]){
                   
                   netconnType = @"3G";
               }else if ([currentStatus isEqualToString:@"CTRadioAccessTechnologyeHRPD"]){
                   
                   netconnType = @"HRPD";
               }else if ([currentStatus isEqualToString:@"CTRadioAccessTechnologyLTE"]){
                   
                   netconnType = @"4G";
               }else if ([currentStatus isEqualToString:@"CTRadioAccessTechnologyNRNSA"]){
                   netconnType = @"5G";
               }else if ([currentStatus isEqualToString:@"CTRadioAccessTechnologyNR"]){
                   netconnType = @"5G";
               }
           }
               break;
           default:
               break;
       }
       if ([netconnType isEqualToString:@""]) {
           netconnType = @"NO DISPLAY";
       }
       return netconnType;
}
+ (NSString *)getOperatorInfomation {
    
    CTTelephonyNetworkInfo *networkInfo = [[CTTelephonyNetworkInfo alloc] init];
    CTCarrier *carrier = [networkInfo subscriberCellularProvider];
    NSString *iccid = [carrier mobileNetworkCode];
    if(!iccid){
        iccid = @"none";
    }
    return iccid;
}
@end
