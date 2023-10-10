//
//  DDMoreSectionView.m
//  ins
//
//  Created by DaVinci on 2023/10/9.
//

#import "DDMoreSectionView.h"

@implementation DDMoreSectionView

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.backgroundColor = [UIColor baseViewBackgroundColor];
        self.title_Label = [[UILabel alloc] init];
        self.title_Label.textColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.5];
        self.title_Label.font = [UIFont fontWithName:@"Poppins-Regular" size:15];
        [self addSubview:self.title_Label];
        [self.title_Label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self).offset(22);
            make.centerY.equalTo(self);
        }];
    }
    return self;
}

@end
