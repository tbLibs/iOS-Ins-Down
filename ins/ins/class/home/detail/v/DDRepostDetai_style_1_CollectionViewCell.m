//
//  DDRepostDetai_style_1_CollectionViewCell.m
//  ins
//
//  Created by DaVinci on 2023/7/31.
//

#import "DDRepostDetai_style_1_CollectionViewCell.h"

@implementation DDRepostDetai_style_1_CollectionViewCell
- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.contentView.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        self.contentView.sui_cornerRadius = 10;
        self.sui_cornerRadius = 10;
        self.content_imageView = [[UIImageView alloc] init];
        [self.contentView addSubview:self.content_imageView];
        [self.content_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.contentView).offset(14);
            make.size.mas_equalTo(CGSizeMake(33, 33));
            make.centerX.equalTo(self.contentView);
        }];
        
        self.title_label = [[UILabel alloc] init];
        self.title_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.title_label.textAlignment = NSTextAlignmentCenter;
        self.title_label.font = [UIFont fontWithName:@"Poppins-Regular" size:12];
        self.title_label.text = @"--";
        self.title_label.adjustsFontSizeToFitWidth = YES;
        [self.contentView addSubview:self.title_label];
        [self.title_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.contentView).offset(4);
            make.right.equalTo(self.contentView).offset(-4);
            make.top.equalTo(self.content_imageView.mas_bottom).offset(5);
        }];
    }
    return self;
}
@end
