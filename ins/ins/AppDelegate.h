//
//  AppDelegate.h
//  ins
//
//  Created by DaVinci on 2023/7/27.
//

#import <UIKit/UIKit.h>

@interface AppDelegate : UIResponder <UIApplicationDelegate>
@property (nonatomic,strong) UIWindow *window;
- (void)updateTabbarByLogin:(NSInteger)selectIndex controllers:(NSMutableArray *)controllers;
-(void)setNormalRootVC;
@end

