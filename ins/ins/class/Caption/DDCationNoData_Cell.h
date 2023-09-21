//
//  DDCationNoData_Cell.h
//  ins
//
//  Created by DaVinci on 2023/8/24.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface DDCationNoData_Cell : UIView
@property(nonatomic,strong) UIView *search_View;
@property(nonatomic,strong) UIImageView *search_icon_imageView;
@property(nonatomic,strong) UILabel *search_title_Label;

@property(nonatomic,strong) UIView *cell1_View;
@property(nonatomic,strong) UIImageView *cell1_icon_imageView;
@property(nonatomic,strong) UILabel *cell1_title_Label;

@property(nonatomic,strong) UIView *cell2_View;
@property(nonatomic,strong) UIImageView *cell2_icon_imageView;
@property(nonatomic,strong) UILabel *cell2_title_Label;

@property(nonatomic,strong) UIView *gpt_View;
@property(nonatomic,strong) UIImageView *gpt_icon_imageView;
@property(nonatomic,strong) UILabel *gpt_title_Label;
@end

NS_ASSUME_NONNULL_END
