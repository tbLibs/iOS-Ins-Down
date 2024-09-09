//
//  DDThemColorTool.m
//  ins
//
//  Created by DaVinci on 2023/7/27.
//

#import "DDThemColorTool.h"

@implementation DDThemColorTool
+(BOOL)isDarkThemeModel{
    return YES;
}


+(void)StatusBarStyle{
    if (@available(iOS 13.0, *)) {
        if ([DDThemColorTool isDarkThemeModel]) {
            [UIApplication sharedApplication].statusBarStyle = UIStatusBarStyleLightContent;
        } else {
            [UIApplication sharedApplication].statusBarStyle = UIStatusBarStyleDarkContent;
        }
    } else {
        if ([DDThemColorTool isDarkThemeModel]) {
            [UIApplication sharedApplication].statusBarStyle = UIStatusBarStyleLightContent;
        } else {
            [UIApplication sharedApplication].statusBarStyle = UIStatusBarStyleDefault;
        }
    }
    
    
}
@end
