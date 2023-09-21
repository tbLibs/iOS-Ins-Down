//
//  DDCaptionTableViewCell.h
//  ins
//
//  Created by DaVinci on 2023/8/14.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface DDCaptionTableViewCell : UITableViewCell
@property(nonatomic,strong) UIView *conten_view;
@property(nonatomic,strong) UILabel *title_label;
@property(nonatomic,strong) UIImageView *captioin_copy_imageView;
@end

NS_ASSUME_NONNULL_END
