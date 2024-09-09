//
//  UIImage+DDWaterMark.m
//  ins
//
//  Created by DaVinci on 2023/8/2.
//

#import "UIImage+DDWaterMark.h"

@implementation UIImage (DDWaterMark)
-(UIImage *)markImage:(UIImage *)waterMark size:(CGSize )size position:(CGPoint )point{
    
    UIImage *bgImage = self;
    UIGraphicsBeginImageContextWithOptions(size, NO, 0.0);
    [bgImage drawInRect:CGRectMake(0, 0, size.width, size.height)];
    
    float widthRatio = self.size.width/SCREENW;
    float heightRatio = self.size.height/SCREENW;
    float scale = MIN(widthRatio,heightRatio);
    [waterMark drawInRect:CGRectMake(point.x, point.y, waterMark.size.width*scale, waterMark.size.height*scale)];
    UIImage *newImage = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return newImage;
}
@end
