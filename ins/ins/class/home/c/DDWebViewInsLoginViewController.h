//
//  DDWebViewInsLoginViewController.h
//  ins
//
//  Created by DaVinci on 2023/8/25.
//

#import "DDViewController.h"

NS_ASSUME_NONNULL_BEGIN

@interface DDWebViewInsLoginViewController : DDViewController
@property(nonatomic, copy) void(^callBack)(void);
@property(nonatomic, copy) void(^closeCallBack)(void);
- (void)reload;
@end

NS_ASSUME_NONNULL_END
