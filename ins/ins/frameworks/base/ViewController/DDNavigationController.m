//
//  DDNavigationController.m
//  AIPhoto
//
//  Created by DaVinci on 2023/5/19.
//

#import "DDNavigationController.h"
#import "UIColor+ddCategory.h"

@interface DDNavigationController ()<UIGestureRecognizerDelegate>

@end

@implementation DDNavigationController

- (void)viewDidLoad {
    [super viewDidLoad];
    //navigation标题文字颜色
    NSDictionary *dic = @{NSForegroundColorAttributeName:[UIColor baseNavTitleColor],
                          NSFontAttributeName:[UIFont fontWithName:@"Poppins-Medium" size:22]};
    if (@available(iOS 15.0, *)) {
        UINavigationBarAppearance *barApp = [UINavigationBarAppearance new];
        barApp.backgroundColor = [UIColor baseNavBackgroundColor];
        barApp.shadowColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.2];
        barApp.titleTextAttributes = dic;
        self.navigationBar.scrollEdgeAppearance = barApp;
        self.navigationBar.standardAppearance = barApp;
    } else {
        //背景色
        self.navigationBar.barTintColor = [UIColor baseNavBackgroundColor];
        self.navigationBar.titleTextAttributes = dic;
//        [self.navigationBar setShadowImage:[UIImage new]];
//        [self.navigationBar setBackgroundImage:[UIImage new] forBarMetrics:UIBarMetricsDefault];
    }
    //不透明
    self.navigationBar.translucent = NO;
    //navigation控件颜色
//    self.navigationBar.tintColor = [UIColor whiteColor];
    //右滑返回上一级
    self.interactivePopGestureRecognizer.delegate = self;
}
-(void)pushViewController:(UIViewController *)viewController animated:(BOOL)animated{
    
    if ([[self showBottomBarArray] containsObject:NSStringFromClass([viewController class])]) {
          viewController.hidesBottomBarWhenPushed = NO;
    }else{
        if (self.viewControllers.count > 0) {
            viewController.hidesBottomBarWhenPushed = YES;
        }
    }
    [super pushViewController:viewController animated:animated];
    
}
- (NSArray *)showBottomBarArray {
    return @[@"DDHashTagsDetailViewController"];
}
//当返回到跟控制器时，就不需要接受出没时间，需要禁用，不然会出现程序卡顿现象
- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    if([NSStringFromClass([self.topViewController class]) isEqualToString:@""]){
        return NO;
    }
    return self.childViewControllers.count > 1;
}
@end
