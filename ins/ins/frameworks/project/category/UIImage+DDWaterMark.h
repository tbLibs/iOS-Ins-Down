//
//  UIImage+DDWaterMark.h
//  ins
//
//  Created by DaVinci on 2023/8/2.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIImage (DDWaterMark)
-(UIImage *)markImage:(UIImage *)waterMark size:(CGSize )size position:(CGPoint )point;
@end

NS_ASSUME_NONNULL_END
