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
@end
