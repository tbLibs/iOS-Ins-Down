//
//  UIView+ddcategory.m
//  AIPhoto
//
//  Created by DaVinci on 2023/5/29.
//

#import "UIView+ddcategory.h"

@implementation UIView (ddcategory)

-(void)addGradientLayerWithCornerRadius:(float)cornerRadius withLineWidth:(float)lineWidth withColors:(NSArray *)colors{
    
    CGRect mapRect = CGRectMake(lineWidth/2, lineWidth/2, self.frame.size.width-lineWidth, self.frame.size.height-lineWidth);
    CAGradientLayer * gradientLayer = [CAGradientLayer layer];
    gradientLayer.frame = CGRectMake(0, 0, self.frame.size.width, self.frame.size.height);
    gradientLayer.colors = colors;
    gradientLayer.startPoint = CGPointMake(0, 0.5);
    gradientLayer.endPoint = CGPointMake(1, 0.5);
    gradientLayer.cornerRadius = cornerRadius;
    
    CAShapeLayer *maskLayer = [CAShapeLayer layer];
    maskLayer.lineWidth = lineWidth;
    UIBezierPath * path = [UIBezierPath bezierPathWithRoundedRect:mapRect cornerRadius:cornerRadius];
    maskLayer.path = path.CGPath;
    maskLayer.fillColor = [UIColor clearColor].CGColor;
    maskLayer.strokeColor = [UIColor blueColor].CGColor;
    gradientLayer.mask = maskLayer;
    [self.layer addSublayer:gradientLayer];
}
@end
