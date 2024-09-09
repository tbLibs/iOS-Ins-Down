//
//  DDKitTool.h
//  AIPhoto
//
//  Created by DaVinci on 2023/6/7.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface DDKitTool : NSObject
+(UIWindow *)getMainWindow;
+ (DDKitTool *)sharemanager;
- (UIViewController *)getCurrentRootViewController;
@end

NS_ASSUME_NONNULL_END
