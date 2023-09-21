//
//  DDlanguageTableViewCell.h
//  ins
//
//  Created by DaVinci on 2023/8/22.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface DDlanguageTableViewCell : UITableViewCell
@property(nonatomic, strong) UIView *content_view;
@property(nonatomic, strong) UILabel *title_label;
@property(nonatomic, strong) UIImageView *icon_imageView;
@property(nonatomic, strong) UIImageView *arrow_imageView;
@end

NS_ASSUME_NONNULL_END
