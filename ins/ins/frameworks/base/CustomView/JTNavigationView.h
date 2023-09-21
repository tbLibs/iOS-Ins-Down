//
//  JTNavigationView.h
//  jingtan
//
//  Created by miaoxiansheng on 2017/4/6.
//  Copyright © 2017年 Beijing Jingtan Technology Co., Ltd. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "JTViewTool.h"
#define kNavigationViewLeftTitleColor   [UIColor whiteColor]
#define kNavigationViewRightTitleColor  [UIColor whiteColor]



#define kNavigationViewLeftTitleFont    13.0f

#define kNavigationViewRightTitleFont   14.0f
/*左右扩展间隔，用于增加点击区域*/
#define kNavigationViewSpace            20.0f
@interface JTNavigationView : UIView
+(instancetype)shareManager;
@end

@interface JTNavigationLeftView : JTNavigationView
/**
 *  navi左视图(带返回箭头的特殊性)
 *
 *  @param title       文字文本
 *  @param vc          当前视图控制器
 *  @param clickAction 响应事件
 */
-(void)initWithTitle:(NSString *)title andNavi:(UIViewController *)vc andSEL:(SEL)clickAction;

/**
 *  navi左视图(自定义)
 *
 *  @param title       文字文本
 *  @param image       图片
 *  @param vc          当前视图控制器
 *  @param clickAction 响应事件
 */
-(void)initWithTitle:(NSString *)title andImage:(UIImage *)image andNavi:(UIViewController *)vc andSEL:(SEL)clickAction;

/**
 *  navi左视图(图片在右边)
 *
 *  @param title       文字文本
 *  @param image       图片
 *  @param vc          当前视图控制器
 *  @param clickAction 响应事件
 */
-(instancetype)initWithRightImageTitle:(NSString *)title andImage:(UIImage *)image andNavi:(UIViewController *)vc andSEL:(SEL)clickAction;
@end

@interface JTNavigationRightView : JTNavigationView
/**
 *  navi右视图(自定义)
 *
 *  @param title       文字文本
 *  @param image       右边图片
 *  @param vc          当前视图控制器
 *  @param clickAction 响应事件
 */
-(void)initWithTitle:(NSString *)title andImage:(UIImage *)image andTextColor:(UIColor *)color andNavi:(UIViewController *)vc andSEL:(SEL)clickAction;
-(void)initWithTitle:(NSString *)title andImage:(UIImage *)image andNavi:(UIViewController *)vc andblock:(void(^)(void))clickBlock;
- (void)initWithTitle:(NSString *)title textColor:(UIColor *)textColor andImage:(UIImage *)image andSize:(CGSize)imgSize andNavi:(UIViewController *)vc andSEL:(SEL)clickAction;
/**
 *  navi右视图(自定义)
 *
 *  @param title       文字文本
 *  @param image       右边图片
 *  @param imgSize     图片宽高
 *  @param vc          当前视图控制器
 *  @param clickAction 响应事件
 */
-(void)initWithTitle:(NSString *)title andImage:(UIImage *)image andSize:(CGSize)imgSize andNavi:(UIViewController *)vc andSEL:(SEL)clickAction;


@end
