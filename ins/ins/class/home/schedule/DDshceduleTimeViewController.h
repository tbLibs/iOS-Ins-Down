//
//  DDshceduleTimeViewController.h
//  ins
//
//  Created by DaVinci on 2023/8/14.
//

#import "DDViewController.h"

typedef enum : NSUInteger {
    add_shceduleTimeType = 1,
    edit_shceduleTimeType,

} shceduleTimeType;

NS_ASSUME_NONNULL_BEGIN

@interface DDshceduleTimeViewController : DDViewController
@property(nonatomic, strong) DDRepostModel *repostModel;
@property(nonatomic, assign) shceduleTimeType shceduleTimeType;
@property(nonatomic, copy) void(^callBack)(void);
@end

NS_ASSUME_NONNULL_END
