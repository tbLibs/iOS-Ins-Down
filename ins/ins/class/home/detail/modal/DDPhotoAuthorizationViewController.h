//
//  DDPhotoAuthorizationViewController.h
//  ins
//
//  Created by DaVinci on 2023/8/3.
//

#import "DDViewController.h"

NS_ASSUME_NONNULL_BEGIN

@interface DDPhotoAuthorizationViewController : DDViewController
@property(nonatomic, copy) void(^callBack)(void);
@end

NS_ASSUME_NONNULL_END
