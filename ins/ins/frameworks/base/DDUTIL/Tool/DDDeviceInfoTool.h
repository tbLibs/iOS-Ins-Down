//
//  DDDeviceInfoTool.h
//  ins
//
//  Created by DaVinci on 2023/8/4.
//

#import <Foundation/Foundation.h>


@interface DDDeviceInfoTool : NSObject
/**
 获取当前时间戳

 @return 时间戳
 */
+ (NSTimeInterval)applicationLaunchedCurrentTimestamp;

/**
 当前时间

 @return yyyy-MM-dd HH:mm
 */
+ (NSString *)applicationTimestampString;
/**
 应用名称

 @return 应用名称
 */
+ (NSString *)applicationDisplayName;

/**
 应用版本号

 @return 应用版本号
 */
+ (NSString *)applicationVersion;

/**
 系统版本号

 @return 系统版本号
 */
+ (NSString *)phoneSystemVersion;

/**
 系统名称

 @return 系统名称
 */
+ (NSString *)phoneSystemName;

/**
 系统使用语言

 @return 系统使用语言
 */
+ (NSString *)systemPreferredLanguage;
/**
 network type

 @return network type
 */
+ (NSString *)networkType;
///SIM卡所属的运营商
+ (NSString *)getOperatorInfomation;

@end

NS_INLINE NSDictionary * appInfoDictionary (void){

    return [[NSBundle mainBundle] infoDictionary];
}

NS_INLINE UIDevice * currentDevice (void){

    return [UIDevice currentDevice];
}
