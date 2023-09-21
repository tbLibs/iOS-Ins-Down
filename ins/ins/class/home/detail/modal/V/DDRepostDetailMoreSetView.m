//
//  DDRepostDetailMoreSetView.m
//  ins
//
//  Created by DaVinci on 2023/8/1.
//

#import "DDRepostDetailMoreSetView.h"

@implementation DDRepostDetailMoreSetView

- (instancetype)init
{
    self = [super init];
    if (self) {

        self.title_label = [[UILabel alloc] init];
        self.title_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.title_label.font = [UIFont fontWithName:@"Poppins-Medium" size:16];
        self.title_label.text = @"Copy caption automatically";
        [self addSubview:self.title_label];
        [self.title_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self).offset(20);
            make.top.equalTo(self).offset(12);
            make.height.equalTo(@23);
        }];
        
        self.detial_switch = [[UISwitch alloc] init];
        self.detial_switch.onTintColor = [UIColor colorWithHexString:@"#3797EF"];
        [self addSubview:self.detial_switch];
        [self.detial_switch mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self);
            make.right.equalTo(self).offset(-20);
        }];
        
        
        self.detail_imageView = [[UIImageView alloc] init];
        self.detail_imageView.image = [UIImage imageNamed:@"canCopy"];
        [self addSubview:self.detail_imageView];
        [self.detail_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self);
            make.right.equalTo(self).offset(-20);
            make.size.mas_equalTo(CGSizeMake(32, 32));
        }];
        
        
        self.content_label = [[UILabel alloc] init];
        self.content_label.textColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.5];
        self.content_label.font = [UIFont fontWithName:@"Poppins-Regular" size:12];
        self.content_label.numberOfLines = 2;
        self.content_label.text = @"Copying the caption to your clipboard, allows you to paste ito Instagram manually";
        [self addSubview:self.content_label];
        [self.content_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self).offset(20);
            make.right.equalTo(self.detail_imageView.mas_left).offset(-30);
            make.top.equalTo(self.title_label.mas_bottom).offset(5);
        }];
        UIView *lineView  = [[UIView alloc] init];
        lineView.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        [self addSubview:lineView];
        [lineView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(1);
            make.bottom.left.right.equalTo(self);
           
        }];
        self.lineView = lineView;
    }
    return self;
}

@end
