//
//  DDRepostDetailTableViewCell_style_0.h
//  ins
//
//  Created by DaVinci on 2023/7/31.
//

#import <UIKit/UIKit.h>

typedef enum : NSUInteger {
    WarterMark_Light = 1,
    WarterMark_Dark,
} WarterMarkStyle;
NS_ASSUME_NONNULL_BEGIN

@interface DDRepostDetailTableViewCell_style_0 : UITableViewCell
@property(nonatomic, strong) UIView *line;
@property(nonatomic, strong) UILabel *title_label;

@property(nonatomic, strong) UIView *light_View;
@property(nonatomic, strong) UIImageView *light_imageView;
@property(nonatomic, strong) UIView *dark_View;
@property(nonatomic, strong) UIImageView *dark_imageView;
@property(nonatomic, assign) WarterMarkStyle WarterMarkStyle;

@property(nonatomic, copy) void(^callBack)(WarterMarkStyle style);

@end

NS_ASSUME_NONNULL_END
