//
//  DDscheduleNoDataView.m
//  ins
//
//  Created by DaVinci on 2023/8/16.
//

#import "DDscheduleNoDataView.h"

@implementation DDscheduleNoDataView

- (instancetype)init
{
    self = [super init];
    if (self) {
//        self.bgView = [[UIImageView alloc] init];
//        self.bgView.image = [UIImage imageNamed:@"schedule_bg"];
//        [self addSubview:self.bgView];
//        [self.bgView mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.edges.equalTo(self);
//        }];
        
        self.content_imageView = [[UIImageView alloc] init];
        self.content_imageView.image = [UIImage imageNamed:@"Schedule_big"];
        [self addSubview:self.content_imageView];
        [self.content_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self).offset(160);
            make.centerX.equalTo(self);
            make.size.mas_equalTo(CGSizeMake(SCREENW-50, (SCREENW-50)*0.8));
        }];
        
        
        self.title_label = [[UILabel alloc] init];
        self.title_label.text = STRING(@"Schedule_Schedule_ScheduledPosts");
        self.title_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.title_label.font = [UIFont fontWithName:@"Poppins-SemiBold" size:30];
        self.title_label.adjustsFontSizeToFitWidth = YES;
        self.title_label.textAlignment = NSTextAlignmentCenter;
        [self addSubview:self.title_label];
        [self.title_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.content_imageView.mas_bottom).offset(12);
            make.centerX.equalTo(self);
            make.left.equalTo(self).offset(-12);
            make.right.equalTo(self).offset(-12);
        }];
        
        self.describe_label = [[UILabel alloc] init];
        self.describe_label.text = STRING(@"Schedule_Schedule_nodata_detail");
        self.describe_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.describe_label.font = [UIFont fontWithName:@"Poppins-Regular" size:13];
        self.describe_label.numberOfLines = 0;
        self.describe_label.textAlignment = NSTextAlignmentCenter;
        [self addSubview:self.describe_label];
        [self.describe_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.equalTo(self.mas_right).offset(-25);
            make.left.equalTo(self.mas_left).offset(25);
            make.top.equalTo(self.title_label.mas_bottom).offset(15);
        }];
    }
    return self;
}

@end
