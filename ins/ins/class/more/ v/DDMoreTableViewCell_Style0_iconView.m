//
//  DDMoreTableViewCell_Style0_iconView.m
//  ins
//
//  Created by DaVinci on 2023/10/9.
//

#import "DDMoreTableViewCell_Style0_iconView.h"

@implementation DDMoreTableViewCell_Style0_iconView

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.icon_ImageView = [[UIImageView alloc] init];
        [self addSubview:self.icon_ImageView];
        [self.icon_ImageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self);
            make.centerX.equalTo(self);
            make.size.mas_equalTo(CGSizeMake(69, 69));
        }];
        
        self.Title_label = [[UILabel alloc] init];
        self.Title_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.Title_label.font = [UIFont fontWithName:@"Poppins-Regular" size:12];
        self.Title_label.adjustsFontSizeToFitWidth =  YES;
        self.Title_label.textAlignment = NSTextAlignmentCenter;
        [self addSubview:self.Title_label];
        [self.Title_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.icon_ImageView.mas_bottom).offset(10);
            make.centerX.equalTo(self);
            make.left.equalTo(self).inset(8);
            make.right.equalTo(self).inset(-8);
        }];
        
    }
    return self;
}
@end
