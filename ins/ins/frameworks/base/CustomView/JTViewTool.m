//
//  JTViewTool.m
//  jingtan
//
//  Created by miaoxiansheng on 2017/4/3.
//  Copyright © 2017年 Beijing Jingtan Technology Co., Ltd. All rights reserved.
//

#import "JTViewTool.h"

@implementation JTViewTool
+(CGSize)getLabelActualSize:(NSString *)str andFont:(CGFloat)fontSize andLines:(NSInteger)lines andlabelWidth:(CGFloat)labelWidth{

    NSString *fomateStr = str;
    
    CGSize size11 = [fomateStr sizeWithAttributes:[NSDictionary dictionaryWithObject:[UIFont systemFontOfSize:fontSize] forKey:NSFontAttributeName]];
    
    CGSize size = [fomateStr boundingRectWithSize:CGSizeMake(labelWidth, 100000) options:(NSStringDrawingUsesLineFragmentOrigin | NSStringDrawingUsesFontLeading) attributes:[NSDictionary dictionaryWithObject:[UIFont systemFontOfSize:fontSize] forKey:NSFontAttributeName] context:nil].size;
    
    if (size.width == 0.0)
    {
        size = CGSizeMake(0.0f, 0.0f);
    }
    
    
    if (lines == 0)
    {
        if (size.width < labelWidth)
        {
            labelWidth = size.width;
        }
        return CGSizeMake(labelWidth,size.height);
    }
    else
    {
        NSInteger labelLines = (int)(size.height/size11.height);
        if (labelLines >= lines)
        {
            return CGSizeMake(labelWidth, lines * size11.height);
        }
        else
        {
            return CGSizeMake(labelWidth, labelLines * size11.height);
        }
    }

}


+(CGSize)getLabelSize:(NSString *)str andFont:(UIFont *)font andLines:(NSInteger)lines andlabelWidth:(CGFloat)labelWidth{

    NSString *fomateStr = str;
    
    CGSize size11 = [fomateStr sizeWithAttributes:[NSDictionary dictionaryWithObject:font forKey:NSFontAttributeName]];
    
    CGSize size = [fomateStr boundingRectWithSize:CGSizeMake(labelWidth, 100000) options:(NSStringDrawingUsesLineFragmentOrigin | NSStringDrawingUsesFontLeading) attributes:[NSDictionary dictionaryWithObject:font forKey:NSFontAttributeName] context:nil].size;
    
    if (size.width == 0.0)
    {
        size = CGSizeMake(0.0f, 0.0f);
    }
    
    
    if (lines == 0)
    {
        if (size.width < labelWidth)
        {
            labelWidth = size.width;
        }
        return CGSizeMake(labelWidth,size.height);
    }
    else
    {
        NSInteger labelLines = (int)(size.height/size11.height);
        if (labelLines >= lines)
        {
            return CGSizeMake(labelWidth, lines * size11.height);
        }
        else
        {
            return CGSizeMake(labelWidth, labelLines * size11.height);
        }
    }

}
@end
