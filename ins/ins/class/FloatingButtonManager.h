//
//  FloatingButtonManager.h
//  UniversalTVRemoteControl
//
//  Created by 123 on 2024/8/28.
//

#import <Foundation/Foundation.h>
#import "EventLogger.h"

NS_ASSUME_NONNULL_BEGIN

@interface FloatingButtonManager : NSObject
+ (instancetype)sharedManager;
- (void)showFloatingButton;
- (void)hideFloatingButton;
- (BOOL)isFloatingButtonVisible;
@end

NS_ASSUME_NONNULL_END
