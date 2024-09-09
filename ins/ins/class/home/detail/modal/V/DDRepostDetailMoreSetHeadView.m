//
//  DDRepostDetailMoreSetHeadView.m
//  ins
//
//  Created by DaVinci on 2023/8/1.
//

#import "DDRepostDetailMoreSetHeadView.h"

@implementation DDRepostDetailMoreSetHeadView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        UIView *topView  = [[UIView alloc] init];
        topView.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.35];
        topView.sui_cornerRadius = 1.5;
        [self addSubview:topView];
        [topView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(self);
            make.top.equalTo(self).offset(15);
            make.size.mas_equalTo(CGSizeMake(50, 3));
        }];
        
        
        self.title_label = [[UILabel alloc] init];
        self.title_label.textColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.5];
        self.title_label.font = [UIFont fontWithName:@"Poppins-Regular" size:15];
        self.title_label.text = @"More Settings";
        [self addSubview:self.title_label];
        [self.title_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(self);
            make.top.equalTo(topView.mas_bottom).offset(12);
        }];
        
        
        UIView *lineView  = [[UIView alloc] init];
        lineView.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        [self addSubview:lineView];
        [lineView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(1);
            make.bottom.left.right.equalTo(self);
           
        }];
    }
    return self;
}

@end
