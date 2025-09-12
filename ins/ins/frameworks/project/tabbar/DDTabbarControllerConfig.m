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
    
    DDAnalyticsViewController * analyticsVC = [[DDAnalyticsViewController alloc] init];
    DDNavigationController * analytics_nav = [[DDNavigationController alloc] initWithRootViewController:analyticsVC];
    
    DDFeedViewController * storiesVC = [[DDFeedViewController alloc] init];
    DDNavigationController * storiesVC_nav = [[DDNavigationController alloc] initWithRootViewController:storiesVC];
    
    DDRepostViewController *Repost_vc = [[DDRepostViewController alloc] init];
    DDNavigationController *Repost_nav = [[DDNavigationController alloc] initWithRootViewController:Repost_vc];
    
    DDMoreViewController *more_vc = [[DDMoreViewController alloc] init];
    DDNavigationController *more_nav = [[DDNavigationController alloc] initWithRootViewController:more_vc];
    
  
    NSArray *viewControllers = @[
        analytics_nav,
        storiesVC_nav,
        Repost_nav,
        more_nav,
    ];
    

    return viewControllers;
}

- (NSArray *)tabBarItemsAttributesForController {
    
    NSDictionary * analyticsTabBarItemsAttributes = @{
        CYLTabBarItemTitle : STRING(@"Analytics"),
        CYLTabBarItemImage : @"tabbar_analytics_nom",
        CYLTabBarItemSelectedImage : @"tabbar_analytics_select"
    };
    
    NSDictionary * feedTabBarItemsAttributes = @{
        CYLTabBarItemTitle : STRING(@"Stories"),
        CYLTabBarItemImage : @"tabbar_stories_nom",
        CYLTabBarItemSelectedImage : @"tabbar_stories_select"
    };
    
    NSDictionary *firstTabBarItemsAttributes = @{
        CYLTabBarItemTitle :STRING(@"RepostVideo_RepostVideo"),
        CYLTabBarItemImage : @"tabbar_Repost_unselect",
        CYLTabBarItemSelectedImage : @"tabbar_Repost_select"
    };
    
    NSDictionary *fiveTabBarItemsAttributes = @{
        CYLTabBarItemTitle : STRING(@"More_More"),
        CYLTabBarItemImage : @"home_more_unselete",
        CYLTabBarItemSelectedImage : @"home_more_seleted",
    };
    
    NSArray *tabBarItemsAttributes = @[
        analyticsTabBarItemsAttributes,
        feedTabBarItemsAttributes,
        firstTabBarItemsAttributes,
        fiveTabBarItemsAttributes,
    ];
    return tabBarItemsAttributes;
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}
@end
