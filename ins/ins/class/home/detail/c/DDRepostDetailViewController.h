//
//  DDRepostDetailViewController.h
//  ins
//
//  Created by DaVinci on 2023/7/31.
//

#import "DDViewController.h"
#import "DDRepostModel.h"
typedef enum : NSUInteger {
    insLinkType_other,
    insLinkType_post,
    insLinkType_reel,
    insLinkType_story,
    
} insLinkType;
NS_ASSUME_NONNULL_BEGIN

@interface DDRepostDetailViewController : DDViewController
@property(nonatomic, strong) DDRepostModel *repostModel;
@property(nonatomic, assign) insLinkType inslinktype;
@property(nonatomic, assign) NSUInteger repostType;;
@end

NS_ASSUME_NONNULL_END
