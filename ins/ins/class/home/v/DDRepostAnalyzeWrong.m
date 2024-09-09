//
//  DDRepostAnalyzeWrong.m
//  ins
//
//  Created by DaVinci on 2023/8/17.
//

#import "DDRepostAnalyzeWrong.h"

@implementation DDRepostAnalyzeWrong

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        self.sui_cornerRadius = 10;
        
        self.iconImageView = [[UIImageView alloc] init];
        self.iconImageView.image = [UIImage imageNamed:@"repost_wrong"];
        [self addSubview:self.iconImageView];
        [self.iconImageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self).offset(20);
            make.centerY.equalTo(self);
            make.size.mas_offset(CGSizeMake(60, 60));
        }];
        
        self.title_label = [[UILabel alloc] init];
        self.title_label.textColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.6];
        self.title_label.font = [UIFont fontWithName:@"Poppins-Regular" size:15];
        self.title_label.numberOfLines = 0;
        self.title_label.text = @"Sorry, this link cannot be\nforwarded, it has been reported\nto us, we will check";
        [self addSubview:self.title_label];
        [self.title_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.iconImageView.mas_right).offset(20);
            make.right.equalTo(self.mas_right).offset(-20);
            make.centerY.equalTo(self);
        }];
    }
    return self;
}
- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor colorWithHexString:@"#1B1B1B"];
        self.sui_cornerRadius = 10;
        
        self.iconImageView = [[UIImageView alloc] init];
        self.iconImageView.image = [UIImage imageNamed:@"repost_wrong"];
        [self addSubview:self.iconImageView];
        [self.iconImageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self).offset(20);
            make.centerY.equalTo(self);
            make.size.mas_offset(CGSizeMake(60, 60));
        }];
        
        self.title_label = [[UILabel alloc] init];
        self.title_label.textColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.6];
        self.title_label.font = [UIFont fontWithName:@"Poppins-Regular" size:15];
        self.title_label.numberOfLines = 0;
        self.title_label.text = @"Sorry, this link cannot be forwarded, it has been reported to us, we will check";
        [self addSubview:self.title_label];
        [self.title_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.iconImageView.mas_right).offset(20);
            make.right.equalTo(self.mas_right).offset(-20);
            make.centerY.equalTo(self);
        }];
    }
    return self;
}
@end
