//
//  DDRepostDetailHeaderCollectionViewCell.h
//  ins
//
//  Created by DaVinci on 2023/7/31.
//

#import <UIKit/UIKit.h>
#import "DDRepostDetailTableViewCell_style_0.h"
#import "DDRepostDetailTableViewCell_style_1.h"
#import "DDWaterMark_view.h"
NS_ASSUME_NONNULL_BEGIN

@interface DDRepostDetailHeaderCollectionViewCell : UICollectionViewCell
@property(nonatomic, strong) UIImageView *content_imageView;
@property(nonatomic, strong) DDWaterMark_view *WaterMark_view;
@property(nonatomic, assign) WarterMarkStyle WarterMarkStyle;
@property(nonatomic,assign)  MarkPositionStyle markPositionStyle;

-(void)fillCell:(NSString *)url;
-(void)SwitchWater_markMarkPositionStyle:(MarkPositionStyle )MarkPositionStyle WarterMarkStyle:(WarterMarkStyle )WarterMarkStyle;
@end

NS_ASSUME_NONNULL_END
