//
//  DDMenuViewController.h
//  ins
//
//  Created by DaVinci on 2023/8/3.
//

#import "DDViewController.h"

NS_ASSUME_NONNULL_BEGIN

@interface DDMenuViewController : DDViewController
@property(nonatomic, copy) void(^calBack)(NSInteger select_idx);
@end

NS_ASSUME_NONNULL_END
