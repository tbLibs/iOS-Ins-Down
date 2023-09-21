//
//  UIView+ddcategory.h
//  AIPhoto
//
//  Created by DaVinci on 2023/5/29.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIView (ddcategory)
- (void)addGradientLayerWithCornerRadius:(float)cornerRadius withLineWidth:(float)lineWidth withColors:(NSArray *)colors;
@end

NS_ASSUME_NONNULL_END
