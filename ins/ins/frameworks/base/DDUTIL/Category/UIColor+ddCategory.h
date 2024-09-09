//
//  UIColor+ddCategory.h
//  AIPhoto
//
//  Created by DaVinci on 2023/5/19.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIColor (ddCategory)
/**
 *  通过16进制字符串转换成UIColor对象
 *
 *  @param hexString 16进制字符串
 *
 *  @return color
 */
+(UIColor *)colorWithHexString:(NSString *)hexString;

/// 通过16进制字符串转换成UIColor对象 可添加透明度
+ (UIColor *)colorWithHexString:(NSString *)hexString alpha:(CGFloat)alpha;

/// 把透明度转成16进制字符串
+ (NSString *)colorAlpha:(CGFloat)alpha;
@end

NS_ASSUME_NONNULL_END
