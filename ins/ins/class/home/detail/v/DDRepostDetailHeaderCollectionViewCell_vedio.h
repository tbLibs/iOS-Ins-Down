//
//  DDRepostDetailHeaderCollectionViewCell_vedio.h
//  ins
//
//  Created by DaVinci on 2023/8/2.
//

#import <UIKit/UIKit.h>
#import <AVKit/AVKit.h>
#import "DDRepostDetailTableViewCell_style_0.h"
#import "DDRepostDetailTableViewCell_style_1.h"
#import "DDWaterMark_view.h"
NS_ASSUME_NONNULL_BEGIN

@interface DDRepostDetailHeaderCollectionViewCell_vedio : UICollectionViewCell
@property(nonatomic, copy) NSString *urlStr;
@property(nonatomic, strong)  AVPlayerViewController *avPlayerVC;
@property(nonatomic, strong)  UIImageView *video_lplay_imageView;

@property(nonatomic, assign) repostStuate repostStuate;
@property(nonatomic, strong) DDWaterMark_view *WaterMark_view;
@property(nonatomic, assign) WarterMarkStyle WarterMarkStyle;
@property(nonatomic,assign)  MarkPositionStyle markPositionStyle;
-(void)SwitchWater_markMarkPositionStyle:(MarkPositionStyle )MarkPositionStyle WarterMarkStyle:(WarterMarkStyle )WarterMarkStyle;
@end

NS_ASSUME_NONNULL_END
