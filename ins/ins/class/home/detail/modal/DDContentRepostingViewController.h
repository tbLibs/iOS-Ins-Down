//
//  DDContentRepostingViewController.h
//  ins
//
//  Created by DaVinci on 2023/8/1.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface DDContentRepostingViewController : UIViewController
@property(nonatomic,copy) void(^callBack)(void);
@end

NS_ASSUME_NONNULL_END
