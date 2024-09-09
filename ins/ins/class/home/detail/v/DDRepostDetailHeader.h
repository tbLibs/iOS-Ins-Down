//
//  DDRepostDetailHeader.h
//  ins
//
//  Created by DaVinci on 2023/7/31.
//

#import <UIKit/UIKit.h>
#import "DDRepostDetailHeaderCollectionViewCell.h"
#import "DDRepostDetailHeaderCollectionViewCell_vedio.h"
#import "DDWaterMark_view.h"
NS_ASSUME_NONNULL_BEGIN

@interface DDRepostDetailHeader : UIView
@property(nonatomic, strong) DDRepostModel *repostModel;
@property (nonatomic, strong,readonly) UICollectionView *collectionView;
@property(nonatomic, copy) NSArray *dataArray;
@property(nonatomic, copy) void(^callBack)(NSInteger index);


@property(nonatomic, assign) WarterMarkStyle WarterMarkStyle;
@property(nonatomic,assign)  MarkPositionStyle markPositionStyle;

@property(nonatomic, strong) DDWaterMark_view *WaterMark_view;


-(void)switchWaterMark;
@end

NS_ASSUME_NONNULL_END
