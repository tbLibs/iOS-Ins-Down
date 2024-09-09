//
//  DDRepostDetailTableViewCell_style_1.h
//  ins
//
//  Created by DaVinci on 2023/7/31.
//

#import <UIKit/UIKit.h>

typedef enum : NSUInteger {
    MarkPosition_NoWatermark,
    MarkPosition_BottomLeft,
    MarkPosition_BottomRight,
    MarkPosition_TopLeft,
    MarkPosition_TopRight
} MarkPositionStyle;

NS_ASSUME_NONNULL_BEGIN

@interface DDRepostDetailTableViewCell_style_1 : UITableViewCell
@property(nonatomic, strong) UIView *line;
@property(nonatomic, strong) UILabel *title_label;
@property(nonatomic,assign) MarkPositionStyle markPositionStyle;

@property(nonatomic, copy) void(^callBack)(MarkPositionStyle style);


@end

NS_ASSUME_NONNULL_END
