//
//  UIColor+themColor.m
//  ins
//
//  Created by DaVinci on 2023/7/27.
//

#import "UIColor+themColor.h"

@implementation UIColor (themColor)
+ (UIColor *)changeColorWithLightColor:(UIColor *)lightColor darkColor:(UIColor *)darkColor {
    if([DDThemColorTool isDarkThemeModel]){
        return darkColor;
    }else{
        return lightColor;
    }
   
}

//color
#pragma mark -- base
+(UIColor *)baseNavBackgroundColor{
    UIColor *lightColor = [UIColor colorWithHexString:@""];
    UIColor *darkColor = [UIColor colorWithHexString:@"#010101"];
    
    return [self changeColorWithLightColor:lightColor darkColor:darkColor];
    
}
+(UIColor *)baseNavTitleColor{
    UIColor *lightColor = [UIColor colorWithHexString:@""];
    UIColor *darkColor = [UIColor colorWithHexString:@"#FFFFFF"];
    
    return [self changeColorWithLightColor:lightColor darkColor:darkColor];
    
}
+(UIColor *)baseViewBackgroundColor{
    UIColor *lightColor = [UIColor colorWithHexString:@""];
    UIColor *darkColor = [UIColor colorWithHexString:@"#010101"];
    
    return [self changeColorWithLightColor:lightColor darkColor:darkColor];
    
}

#pragma mark -- base
@end
