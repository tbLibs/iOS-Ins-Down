//
//  DDKitTool.m
//  AIPhoto
//
//  Created by DaVinci on 2023/6/7.
//

#import "DDKitTool.h"
#import <CYLTabBarController.h>

@implementation DDKitTool
+(UIWindow *)getMainWindow
{
    UIWindow * window = [UIApplication sharedApplication].keyWindow;
    if (!window)
    {
        window = [[UIApplication sharedApplication].windows sui_objectWithIndex:0];
    }
    return window;
}
+ (DDKitTool *)sharemanager {
    static DDKitTool *tool;
    
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        tool = [[DDKitTool alloc] init];
    });
    return tool;
}
- (UIViewController *)getCurrentRootViewController {
    UIViewController *vc = [self getTopMostViewController];
    if (vc == nil) {
        if ([UIApplication sharedApplication].windows.count > 0) {
            if ([[UIApplication sharedApplication].windows[0].rootViewController isKindOfClass:[CYLTabBarController class]]) {
                if ([((CYLTabBarController *)[UIApplication sharedApplication].windows[0].rootViewController).selectedViewController isKindOfClass:[UINavigationController class]]) {
                    if ([((UINavigationController *)((CYLTabBarController *)[UIApplication sharedApplication].windows[0].rootViewController).selectedViewController).visibleViewController isKindOfClass:[UIViewController class]]) {
                        UIViewController *pushVC = (UIViewController *)((UINavigationController *)((CYLTabBarController *)[UIApplication sharedApplication].windows[0].rootViewController).selectedViewController).visibleViewController;
                        vc = pushVC;
                    }
                }
            }
        }
    }
    return vc;
}
- (UIViewController*)getTopMostViewController {
    UIWindow *window = [[UIApplication sharedApplication] keyWindow];
    if (window.windowLevel != UIWindowLevelNormal) {
        NSArray *windows = [[UIApplication sharedApplication] windows];
        for (window in windows) {
            if (window.windowLevel == UIWindowLevelNormal) {
                break;
            }
        }
    }
    
    for (UIView *subView in [window subviews]) {
        if (![subView isKindOfClass:[UIView class]]) {
            continue;
        }
        UIResponder *responder = [subView nextResponder];
        //added this block of code for iOS 8 which puts a UITransitionView in between the UIWindow and the UILayoutContainerView
        if ([responder isEqual:window]) {
            //this is a UITransitionView
            if ([[subView subviews] count]) {
                UIView *subSubView = [subView subviews][0]; //this should be the UILayoutContainerView
                responder = [subSubView nextResponder];
            }
        }
        //当从四个tab按钮可见的页面进来的情况
        if ([responder isKindOfClass:[UITabBarController class]]) {
            UINavigationController *naviCtr = (UINavigationController *)[(UITabBarController *)responder selectedViewController];
            return [naviCtr visibleViewController];
        } else if ([responder isKindOfClass:[UIViewController class]]) {
            return [self topViewController: (UIViewController *) responder];
        }
    }
    return nil;
}

- (UIViewController *)topViewController:(UIViewController *)controller {
    BOOL isPresenting = NO;
    do {
        // this path is called only on iOS 6+, so -presentedViewController is fine here.
        UIViewController *presented = [controller presentedViewController];
        isPresenting = presented != nil;
        if(presented != nil) {
            controller = presented;
        }
        
    } while (isPresenting);
    
    return controller;
}
@end
