//
//  DDRepostDetailMoreSetViewController.h
//  ins
//
//  Created by DaVinci on 2023/8/1.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface DDRepostDetailMoreSetViewController : UIViewController
@property(nonatomic, strong) NSString *captions_string;
@property(nonatomic, assign) BOOL isAutoCopy;
@property(nonatomic,copy) void(^callBack)(BOOL isAutoCopy);
@end

NS_ASSUME_NONNULL_END
