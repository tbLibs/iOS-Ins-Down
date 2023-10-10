//
//  DDIAPTrialView.m
//  ins
//
//  Created by DaVinci on 2023/8/8.
//

#import "DDIAPTrialView.h"

@implementation DDIAPTrialView

- (instancetype)init
{
    self = [super init];
    if (self) {
        
        self.sui_cornerRadius =  10;
        self.sui_borderWidth = 1;
        self.sui_borderColor = [UIColor colorWithHexString:@"#FFFFFF"];
        
        self.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        
       
        self.title_label = [[UILabel alloc] init];
        self.title_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.title_label.font = [UIFont fontWithName:@"Poppins-Regular" size:16];
        self.title_label.text = @"Not sure?Activate free trial";
        self.title_label.adjustsFontSizeToFitWidth = YES;
        [self addSubview:self.title_label];
        [self.title_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self);
            make.centerX.equalTo(self).offset(18);
            make.width.lessThanOrEqualTo(@(SCREENW-90));
        }];
        
        self.icon_imageView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"iap_trail_unselect"]];
        [self addSubview:self.icon_imageView];
        [self.icon_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self);
            make.right.equalTo(self.title_label.mas_left).offset(-11);
            make.size.mas_equalTo(CGSizeMake(25, 25));
        }];
    }
    return self;
}
@end
