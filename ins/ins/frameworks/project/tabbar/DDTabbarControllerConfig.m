//
//  DDTabbarControllerConfig.m
//  AIPhoto
//
//  Created by DaVinci on 2023/5/19.
//

#import "DDTabbarControllerConfig.h"
#import "DDNavigationController.h"
#import "DDRepostViewController.h"
#import "DDHashTagsViewController.h"
#import "DDScheduleViewController.h"
#import "DDCaptionViewController.h"
//#import "DDSearchViewController.h"
//#import "DDUserViewController.h"

#import "DDMoreViewController.h"

@interface  DDTabbarControllerConfig()
@property (nonatomic, readwrite, strong) CYLTabBarController *tabBarController;
@end
@implementation DDTabbarControllerConfig
- (CYLTabBarController *)tabBarController {
    if (_tabBarController == nil) {
        CYLTabBarController *tabBarController = [CYLTabBarController tabBarControllerWithViewControllers:self.viewControllers tabBarItemsAttributes:self.tabBarItemsAttributesForController];

        if (@available(iOS 15.0, *)) {
                UITabBarAppearance *appearance = [UITabBarAppearance new];
                [appearance configureWithOpaqueBackground];
                appearance.backgroundColor = [UIColor baseViewBackgroundColor];
                    appearance.shadowColor = [UIColor clearColor];
                tabBarController.tabBar.standardAppearance = appearance;
                tabBarController.tabBar.scrollEdgeAppearance = appearance;
        }else {
            tabBarController.tabBar.barTintColor = [UIColor colorWithHexString:@"#010101"];
            tabBarController.tabBar.backgroundColor = [UIColor colorWithHexString:@"#010101"];
            [tabBarController.tabBar setBackgroundImage:[[UIImage alloc] init]];
        }
        _tabBarController = tabBarController;
    }
    return _tabBarController;
}
- (NSArray *)viewControllers {
    DDRepostViewController *Repost_vc = [[DDRepostViewController alloc] init];
    DDNavigationController *Repost_nav = [[DDNavigationController alloc] initWithRootViewController:Repost_vc];
    
    
    DDHashTagsViewController *hashTags_vc = [[DDHashTagsViewController alloc] init];
    DDNavigationController *hashTags_nav = [[DDNavigationController alloc] initWithRootViewController:hashTags_vc];
    
    DDScheduleViewController *Schedule_vc = [[DDScheduleViewController alloc] init];
    DDNavigationController *Schedule_nav = [[DDNavigationController alloc] initWithRootViewController:Schedule_vc];
    
    DDCaptionViewController *caption_vc = [[DDCaptionViewController alloc] init];
    DDNavigationController *caption_nav = [[DDNavigationController alloc] initWithRootViewController:caption_vc];
    
    
    DDMoreViewController *more_vc = [[DDMoreViewController alloc] init];
    DDNavigationController *more_nav = [[DDNavigationController alloc] initWithRootViewController:more_vc];
    
  
    NSArray *viewControllers = @[
                                    Repost_nav,
//                                    caption_nav,
//                                    Schedule_nav,
//                                    hashTags_nav,
                                    more_nav,
                                 ];
    

    return viewControllers;
}

- (NSArray *)tabBarItemsAttributesForController {

    
    NSDictionary *firstTabBarItemsAttributes = @{
                                                    CYLTabBarItemTitle :STRING(@"RepostVideo_RepostVideo"),
                                                    CYLTabBarItemImage : @"tabbar_Repost_unselect",
                                                    CYLTabBarItemSelectedImage : @"tabbar_Repost_select"
                                                };
    NSDictionary *secondTabBarItemsAttributes = @{
                                                    CYLTabBarItemTitle :STRING(@"Hashtags_Hashtags"),
                                                    CYLTabBarItemImage : @"tabbar_Hastags_unselect",
                                                    CYLTabBarItemSelectedImage : @"tabbar_Hastags_select"
                                                  };
    
    
    NSDictionary *thirdTabBarItemsAttributes = @{
                                                    CYLTabBarItemTitle :STRING(@"Schedule_Schedule"),
                                                    CYLTabBarItemImage : @"tabbar_Schedule_unselect",
                                                    CYLTabBarItemSelectedImage : @"tabbar_Schedule_select"
                                                  };
    NSDictionary *fourTabBarItemsAttributes  = @{
                                                    CYLTabBarItemTitle : STRING(@"AICaption_AICaption"),
                                                    CYLTabBarItemImage : @"tabbar_caption_unselect",
                                                    CYLTabBarItemSelectedImage : @"tabbar_caption_select"
                                                  };
    NSDictionary *fiveTabBarItemsAttributes = @{
                                                    CYLTabBarItemTitle : STRING(@"More_More"),
                                                    CYLTabBarItemImage : @"home_more_unselete",
                                                    CYLTabBarItemSelectedImage : @"home_more_seleted",
                                                  };
    
    NSArray *tabBarItemsAttributes = @[
                                        firstTabBarItemsAttributes,
//                                        fourTabBarItemsAttributes,
//                                        thirdTabBarItemsAttributes,
//                                        secondTabBarItemsAttributes,
                                        
                                        
                                        fiveTabBarItemsAttributes,
                                       ];
    return tabBarItemsAttributes;
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}
@end
