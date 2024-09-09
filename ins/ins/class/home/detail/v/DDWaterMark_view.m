//
//  DDWaterMark_view.m
//  ins
//
//  Created by DaVinci on 2023/7/31.
//

#import "DDWaterMark_view.h"

@implementation DDWaterMark_view

- (instancetype)init
{
    self = [super init];
    if (self) {
        
        self.backgroundColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.logo_imageView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"warterMark_logo"]];
        [self addSubview:self.logo_imageView];
        [self.logo_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self);
            make.left.equalTo(self).offset(6.5);
            make.size.mas_equalTo(CGSizeMake(17, 17));
        }];
        
        self.avatar_imageView = [[UIImageView alloc] init];
        self.avatar_imageView.sui_cornerRadius  = 8;
        [self addSubview:self.avatar_imageView];
        [self.avatar_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self);
            make.left.equalTo(self.logo_imageView.mas_right).offset(4);
            make.size.mas_equalTo(CGSizeMake(16, 16));
        }];
        
        self.name_label = [[UILabel alloc] init];
        self.name_label.textColor = [UIColor colorWithHexString:@"#000000"];
        self.name_label.font = [UIFont fontWithName:@"Poppins-Medium" size:11];
        self.name_label.text = @"--";
        [self addSubview:self.name_label];
        [self.name_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self);
            make.left.equalTo(self.avatar_imageView.mas_right).offset(4);
            make.right.equalTo(self).offset(-8);
        }];
       
    }
    return self;
}

@end
