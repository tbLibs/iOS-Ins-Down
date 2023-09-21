//
//  DDEditCaptionViewController.h
//  ins
//
//  Created by DaVinci on 2023/8/15.
//

#import "DDViewController.h"

NS_ASSUME_NONNULL_BEGIN

@interface DDEditCaptionViewController : DDViewController
@property(nonatomic, copy)  NSString *originCaption_string;
@property(nonatomic, copy)  NSString *caption_string;
@property (nonatomic, assign) BOOL isAutoCopy;
@property(nonatomic, copy) void(^callBack)(NSString *cation_string);
@end

NS_ASSUME_NONNULL_END
