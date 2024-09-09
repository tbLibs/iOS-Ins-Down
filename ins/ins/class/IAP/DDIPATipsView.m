//
//  DDIPATipsView.m
//  ins
//
//  Created by DaVinci on 2024/4/3.
//

#import "DDIPATipsView.h"

@implementation DDIPATipsView

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.icon_imageView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"ic_common_pay_check"]];
        [self addSubview:self.icon_imageView];
        [self.icon_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self);
            make.left.equalTo(self);
            make.size.mas_equalTo(CGSizeMake(24, 24));
        }];
        self.title_label = [[UILabel alloc] init];
        self.title_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.title_label.font = [UIFont fontWithName:@"Poppins-Medium" size:16];
        [self addSubview:self.title_label];
        [self.title_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self);
            make.left.equalTo(self.icon_imageView.mas_right).offset(10);
            make.right.equalTo(self);
        }];

    }
    return self;
}

@end
