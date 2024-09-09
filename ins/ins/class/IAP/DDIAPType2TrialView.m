//
//  DDIAPType2TrialView.m
//  ins
//
//  Created by DaVinci on 2024/4/3.
//

#import "DDIAPType2TrialView.h"

@implementation DDIAPType2TrialView

- (instancetype)init
{
    self = [super init];
    if (self) {
        
        self.sui_cornerRadius =  12;
        self.sui_borderWidth = 1;
        self.sui_borderColor = [UIColor colorWithHexString:@"#FFFFFF"];
        
        self.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        
       
        self.icon_imageView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"ic_pay_card_unselected"]];
        [self addSubview:self.icon_imageView];
        [self.icon_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self);
            make.left.equalTo(self.mas_left).offset(20);
            make.size.mas_equalTo(CGSizeMake(22, 22));
        }];
        
        
        self.title_label = [[UILabel alloc] init];
        self.title_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.title_label.font = [UIFont fontWithName:@"Poppins-Medium" size:16];
        self.title_label.text = @"Monthly";
        self.title_label.adjustsFontSizeToFitWidth = YES;
        [self addSubview:self.title_label];
        [self.title_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.icon_imageView.mas_right).offset(20);
            make.top.equalTo(self).offset(10);
            make.right.equalTo(self).offset(-20);
        }];
        self.price_label = [[UILabel alloc] init];
        self.price_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.price_label.font = [UIFont fontWithName:@"Poppins-Medium" size:14];
        self.price_label.text = @"$6.98/month";
        self.price_label.adjustsFontSizeToFitWidth = YES;
        [self addSubview:self.price_label];
        [self.price_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.icon_imageView.mas_right).offset(20);
            make.bottom.equalTo(self).offset(-10);
            make.right.equalTo(self).offset(-20);
        }];

    }
    return self;
}

@end
