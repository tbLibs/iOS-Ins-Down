//
//  DDHasTagsDetailHead.m
//  ins
//
//  Created by DaVinci on 2023/8/14.
//

#import "DDHasTagsDetailHead.h"

@implementation DDHasTagsDetailHead

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.title_label = [[UILabel alloc] init];
        self.title_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.title_label.font = [UIFont fontWithName:@"Poppins-SemiBold" size:30];
        [self addSubview:self.title_label];
        [self.title_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self).offset(20);
            make.top.equalTo(self).offset(12);
            make.right.equalTo(self).offset(-20);
        }];
        
        
        self.describe_imageView = [[UIImageView alloc] init];
        self.describe_imageView.image = [UIImage imageNamed:@"prompt_describe"];
        [self addSubview:self.describe_imageView];
        [self.describe_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self).offset(20);
            make.top.equalTo(self.title_label.mas_bottom).offset(4);
            make.size.mas_equalTo(CGSizeMake(16, 16));
        }];
        
        
        self.describe_label = [[UILabel alloc] init];
        self.describe_label.textColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.5];
        self.describe_label.font = [UIFont fontWithName:@"Poppins-Regular" size:11];
        self.describe_label.text = STRING(@"Hashtags_HashtagsDetail_describe");
        self.describe_label.adjustsFontSizeToFitWidth = YES;
        [self addSubview:self.describe_label];
        [self.describe_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.describe_imageView.mas_right).offset(6);
            make.centerY.equalTo(self.describe_imageView);
            make.right.equalTo(self).offset(-6);
        }];
    }
    return self;
}

@end
