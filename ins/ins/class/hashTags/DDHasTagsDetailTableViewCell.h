//
//  DDHasTagsDetailTableViewCell.h
//  ins
//
//  Created by DaVinci on 2023/8/11.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface DDHasTagsDetailTableViewCell : UITableViewCell
@property(nonatomic, strong) UIButton *tags_share_button;
@property(nonatomic, strong) UIButton *tags_copy_button;
@property(nonatomic, copy) void(^callBackShare)(NSString *title);
@property(nonatomic, copy) void(^callBackCopy)(NSString *title);



-(void)fillCell:(NSArray *)array title:(NSString *)title;
@end

NS_ASSUME_NONNULL_END
