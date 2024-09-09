//
//  DDRepostDetailProcessingViewController.h
//  ins
//
//  Created by DaVinci on 2023/8/1.
//

#import <UIKit/UIKit.h>
#import "DDRepostDetailTableViewCell_style_1.h"

#import "DDWaterMark_view.h"


NS_ASSUME_NONNULL_BEGIN

@interface DDRepostDetailProcessingViewController : UIViewController
@property(nonatomic, strong) DDWaterMark_view *WaterMark_view;
@property(nonatomic,assign) MarkPositionStyle markPositionStyle;
@property(nonatomic, copy) NSArray *dataArray;
@property(nonatomic, assign) NSInteger selectIndex;

@property(nonatomic, copy) void(^callback)(void);

-(void)downAllMedia;
@end

NS_ASSUME_NONNULL_END
