//
//  JTViewTool.h
//  jingtan
//
//  Created by miaoxiansheng on 2017/4/3.
//  Copyright © 2017年 Beijing Jingtan Technology Co., Ltd. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface JTViewTool : NSObject
/**
 *  通过文字多少得到Label宽高
 *
 *  @param str        传入计算的字符串
 *  @param fontSize   字体大小
 *  @param lines      限制行数
 *  @param labelWidth 限制宽度
 *
 *  @return 宽和高
 */
+(CGSize)getLabelActualSize:(NSString *)str andFont:(CGFloat)fontSize andLines:(NSInteger)lines andlabelWidth:(CGFloat)labelWidth;


+(CGSize)getLabelSize:(NSString *)str andFont:(UIFont *)font andLines:(NSInteger)lines andlabelWidth:(CGFloat)labelWidth;
@end
