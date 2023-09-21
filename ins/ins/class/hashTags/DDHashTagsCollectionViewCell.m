//
//  DDHashTagsCollectionViewCell.m
//  ins
//
//  Created by DaVinci on 2023/8/14.
//

#import "DDHashTagsCollectionViewCell.h"

@implementation DDHashTagsCollectionViewCell
- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.title_label = [[UILabel alloc] init];
        self.title_label.textColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.5];
        self.title_label.font = [UIFont fontWithName:@"Poppins-Regular" size:13];
        self.title_label.textAlignment = NSTextAlignmentCenter;
        self.contentView.sui_cornerRadius = 10;
        self.contentView.sui_borderWidth = 1;
        self.contentView.sui_borderColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.5];
       [self.contentView addSubview:self.title_label];
       [self.title_label mas_makeConstraints:^(MASConstraintMaker *make) {
           make.center.equalTo(self.contentView);
       }];
    }
    return self;
}
@end
