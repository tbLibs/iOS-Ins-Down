//
//  DDRepostSectionView.m
//  ins
//
//  Created by DaVinci on 2023/7/28.
//

#import "DDRepostSectionView.h"

@implementation DDRepostSectionView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor baseViewBackgroundColor];
        self.title_label = [[UILabel alloc] init];
        self.title_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.title_label.font = [UIFont fontWithName:@"Poppins-Medium" size:20];
        [self addSubview:self.title_label];
        [self.title_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self).offset(21);
            make.bottom.equalTo(self);
        }];
        
        
        self.clear_btn = [UIButton buttonWithType:UIButtonTypeCustom];
        [self.clear_btn setTitle:@"clear" forState:UIControlStateNormal];
        self.clear_btn.titleLabel.font = [UIFont fontWithName:@"Poppins-Regular" size:12];
        [self.clear_btn setTitleColor:[UIColor colorWithHexString:@"#3797EF"] forState:UIControlStateNormal];
        self.clear_btn.backgroundColor = [[UIColor colorWithHexString:@"#3797EF"] colorWithAlphaComponent:0.1];
        self.clear_btn.titleLabel.textAlignment = NSTextAlignmentCenter;
        self.clear_btn.sui_cornerRadius = 13;
        [self addSubview:self.clear_btn];
        [self.clear_btn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.equalTo(self).offset(-21);
            make.bottom.equalTo(self);
            make.size.mas_equalTo(CGSizeMake(51, 26));
        }];
    }
    return self;
}

@end
