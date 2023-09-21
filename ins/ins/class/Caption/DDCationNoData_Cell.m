//
//  DDCationNoData_Cell.m
//  ins
//
//  Created by DaVinci on 2023/8/24.
//

#import "DDCationNoData_Cell.h"

@implementation DDCationNoData_Cell

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.sui_cornerRadius = 13;
        self.sui_borderWidth = 2;
        self.sui_borderColor = [[UIColor colorWithHexString:@"#FFFFFF"]  colorWithAlphaComponent:0.1];
        
        
        self.search_View = [[UIView alloc] init];
        self.search_View.backgroundColor = [UIColor colorWithHexString:@"#1C1C1C"];
        self.search_View.sui_cornerRadius = 8;
        self.search_View.sui_borderColor = [UIColor colorWithHexString:@"#112F4E"];
        self.search_View.sui_borderWidth = 2;
        [self addSubview:self.search_View];
        [self.search_View mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self).offset(12);
            make.right.equalTo(self).offset(-12);
            make.top.equalTo(self).offset(12);
            make.height.equalTo(@42);
        }];
        
        self.search_icon_imageView  = [[UIImageView alloc] init];
        self.search_icon_imageView.image = [UIImage imageNamed:@"search"];
        [self.search_View addSubview:self.search_icon_imageView];
        [self.search_icon_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.search_View);
            make.left.equalTo(self.search_View).offset(14);
            make.size.mas_equalTo(CGSizeMake(20, 20));
        }];
        
        self.search_title_Label = [[UILabel alloc] init];
        self.search_title_Label.font = [UIFont fontWithName:@"Poppins-Medium" size:13];
        self.search_title_Label.textColor = [UIColor colorWithHexString:@"#747474"];
        self.search_title_Label.text = @"rewrite the weather is so nice today";
        self.search_title_Label.adjustsFontSizeToFitWidth = YES;
        [self.search_View addSubview:self.search_title_Label];
        [self.search_title_Label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.search_View);
            make.left.equalTo(self.search_icon_imageView.mas_right).offset(12);
            make.right.equalTo(self.search_View.mas_right).offset(-12);
        }];
        
        self.cell1_View = [[UIView alloc] init];
        self.cell1_View.sui_cornerRadius = 10;
        self.cell1_View.backgroundColor = [UIColor colorWithHexString:@"#131313"];;
        [self addSubview:self.cell1_View];
        [self.cell1_View mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self).offset(12);
            make.right.equalTo(self).offset(-12);
            make.top.equalTo(self.search_View.mas_bottom).offset(15);
            make.height.equalTo(@40);
        }];
        
        self.cell1_icon_imageView  = [[UIImageView alloc] init];
        self.cell1_icon_imageView.image = [UIImage imageNamed:@"caption_nodata_copy"];
        [self.cell1_View addSubview:self.cell1_icon_imageView];
        [self.cell1_icon_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.cell1_View);
            make.right.equalTo(self.cell1_View).offset(-10);
            make.size.mas_equalTo(CGSizeMake(20, 20));
        }];
        
        self.cell1_title_Label = [[UILabel alloc] init];
        self.cell1_title_Label.font = [UIFont fontWithName:@"Poppins-Medium" size:13];
        self.cell1_title_Label.textColor = [UIColor colorWithHexString:@"#747474"];
        self.cell1_title_Label.text = @"rewrite the weather is so nice today";
        self.cell1_title_Label.adjustsFontSizeToFitWidth = YES;
        [self.cell1_View addSubview:self.cell1_title_Label];
        [self.cell1_title_Label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.cell1_View);
            make.right.equalTo(self.cell1_icon_imageView.mas_left).offset(-12);
            make.left.equalTo(self.cell1_View).offset(12);
        }];
        
        self.cell2_View = [[UIView alloc] init];
        self.cell2_View.sui_cornerRadius = 10;
        self.cell2_View.backgroundColor = [UIColor colorWithHexString:@"#131313"];;
        [self addSubview:self.cell2_View];
        [self.cell2_View mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self).offset(12);
            make.right.equalTo(self).offset(-12);
            make.top.equalTo(self.cell1_View.mas_bottom).offset(10);
            make.height.equalTo(@60);
        }];
        
        self.cell2_icon_imageView  = [[UIImageView alloc] init];
        self.cell2_icon_imageView.image = [UIImage imageNamed:@"caption_nodata_copy"];
        [self.cell2_View addSubview:self.cell2_icon_imageView];
        [self.cell2_icon_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.cell2_View);
            make.right.equalTo(self.cell2_View).offset(-10);
            make.size.mas_equalTo(CGSizeMake(20, 20));
        }];
        
        self.cell2_title_Label = [[UILabel alloc] init];
        self.cell2_title_Label.font = [UIFont fontWithName:@"Poppins-Medium" size:13];
        self.cell2_title_Label.textColor = [UIColor colorWithHexString:@"#747474"];
        self.cell2_title_Label.text = @"The weather is simply perfect forrewriting today.";
        self.cell2_title_Label.numberOfLines = 0;
        self.cell2_title_Label.adjustsFontSizeToFitWidth = YES;
        [self.cell2_View addSubview:self.cell2_title_Label];
        [self.cell2_title_Label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.cell2_View);
            make.right.equalTo(self.cell2_icon_imageView.mas_left).offset(-12);
            make.left.equalTo(self.cell2_View).offset(12);
        }];
        
        self.gpt_View = [[UIView alloc] init];
        [self addSubview:self.gpt_View];
        [self.gpt_View mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.equalTo(self);
            make.left.equalTo(self);
            make.top.equalTo(self.cell2_View.mas_bottom);
            make.bottom.equalTo(self);
        }];
        self.gpt_title_Label = [[UILabel alloc] init];
        self.gpt_title_Label.font = [UIFont fontWithName:@"Poppins-Regular" size:12];
        self.gpt_title_Label.textColor = [UIColor colorWithHexString:@"#373737"];
        self.gpt_title_Label.text = STRING(@"Caption_Nodata_chatGpt");
        self.gpt_title_Label.adjustsFontSizeToFitWidth = YES;
        [self.gpt_View addSubview:self.gpt_title_Label];
        [self.gpt_title_Label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.gpt_View);
            make.right.equalTo(self.gpt_View).offset(-12);
            make.width.lessThanOrEqualTo(@(SCREENW-84));
        }];
        
        self.gpt_icon_imageView  = [[UIImageView alloc] init];
        self.gpt_icon_imageView.image = [UIImage imageNamed:@"chatgpt_icon"];
        [self.gpt_View addSubview:self.gpt_icon_imageView];
        [self.gpt_icon_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.gpt_View);
            make.right.equalTo(self.gpt_title_Label.mas_left).offset(-6);
            make.size.mas_equalTo(CGSizeMake(14, 14));
        }];
    }
    return self;
}

@end
