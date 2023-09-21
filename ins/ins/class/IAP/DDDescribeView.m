//
//  DDDescribeView.m
//  ins
//
//  Created by DaVinci on 2023/8/8.
//

#import "DDDescribeView.h"

@implementation DDDescribeView

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.icon_imageView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"iap_select"]];
        [self addSubview:self.icon_imageView];
        [self.icon_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self);
            make.left.equalTo(self);
            make.size.mas_equalTo(CGSizeMake(19, 19));
        }];
        
        
        self.title_label = [[YYLabel alloc] init];
        [self addSubview:self.title_label];
        [self.title_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self);
            make.left.equalTo(self.icon_imageView.mas_right).offset(16);
            make.right.equalTo(self);
        }];
        
    }
    return self;
}
@end
