//
//  DDSearchView.m
//  ins
//
//  Created by DaVinci on 2023/8/11.
//

#import "DDSearchView.h"
@interface DDSearchView()
@property(nonatomic, strong)UIView *content_View;

@end
@implementation DDSearchView

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.borderline = [[UIView alloc] init];
        self.borderline.sui_cornerRadius = 10;
        self.borderline.sui_borderColor = [UIColor colorWithHexString:@"#3797EF"];
        self.borderline.sui_borderWidth = 1;
        self.borderline.hidden = YES;
        [self addSubview:self.borderline];
        [self.borderline mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self);
            make.height.equalTo(@40);
            make.left.equalTo(self).offset(21);
            make.right.equalTo(self).offset(-21);
        }];
        self.content_View = [[UIView alloc] init];
        self.content_View.sui_cornerRadius = 10;
        self.content_View.backgroundColor = [UIColor colorWithHexString:@"#272727"];
        [self addSubview:self.content_View];
        [self.content_View mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self.borderline).with.insets(UIEdgeInsetsMake(1,1,1,1));
        }];
        
        self.search_imageview = [[UIImageView alloc] init];
        self.search_imageview.image = [UIImage imageNamed:@"search"];
        [self.content_View addSubview:self.search_imageview];
        [self.search_imageview mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.content_View).offset(14);
            make.centerY.equalTo(self.content_View);
            make.size.mas_equalTo(CGSizeMake(22, 22));
        }];
        
        
        
        NSAttributedString *str = [[NSAttributedString alloc] initWithString:@"search hashtags" attributes:@{NSFontAttributeName:[UIFont fontWithName:@"Poppins-Regular" size:14],NSForegroundColorAttributeName:[[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.2]}];
        self.search_textfield = [[UITextField alloc] init];
        self.search_textfield.clearButtonMode = UITextFieldViewModeWhileEditing;
        self.search_textfield.attributedPlaceholder = str;
        self.search_textfield.font = [UIFont fontWithName:@"Poppins-Regular" size:14];
        self.search_textfield.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.search_textfield.returnKeyType = UIReturnKeySearch;
        
        UIButton *userNameClearButton = [self.search_textfield valueForKey:@"_clearButton"];
        [userNameClearButton setImage:[UIImage imageNamed:@"clear"] forState:UIControlStateNormal];
        [self.content_View addSubview:self.search_textfield];
        [self.search_textfield mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.search_imageview.mas_right).offset(10);
            make.right.equalTo(self.content_View).offset(-20);
            make.top.bottom.equalTo(self);
        }];
    }
    return self;
}
@end
