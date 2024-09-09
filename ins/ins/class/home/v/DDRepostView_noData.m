//
//  DDRepostView_noData.m
//  ins
//
//  Created by DaVinci on 2023/7/27.
//

#import "DDRepostView_noData.h"
@interface DDRepostView_noData()

@end

@implementation DDRepostView_noData

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor colorWithHexString:@"#010101"];
        [self initUI];
    }
    return self;
}
-(void)initUI{
    
    UIImageView *bg_imageView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"noData_bg"]];
    
    [self addSubview:bg_imageView];
    [bg_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self);
        make.height.equalTo(@(546*(SCREENW/375)));
        
    }];
    
    
    
    
    UILabel *title_label = [[UILabel alloc] init];
    title_label.font = [UIFont fontWithName:@"Poppins-Medium" size:20];
    title_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
    title_label.text = STRING(@"RepostVideo_Howtorepost");
    [self addSubview:title_label];
    [title_label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self).offset(22);
        make.top.equalTo(self).offset(30);
    }];
    
    
    UILabel *content_label = [[UILabel alloc] init];
    content_label.font = [UIFont fontWithName:@"Poppins-Regular" size:13];
    content_label.numberOfLines = 0;
    content_label.textColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.5];
    content_label.text = STRING(@"RepostVideo_Howtorepost_detail");
    [self addSubview:content_label];
    [content_label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self).offset(22);
        make.right.equalTo(self).offset(-22);
        make.top.equalTo(title_label.mas_bottom).offset(30);
    }];
    
    
//    UIView *user_content_View = [[UIView alloc] init];
//    user_content_View.sui_cornerRadius = 20;
//    user_content_View.alpha = 0.08;
//    [self addSubview:user_content_View];
//    [user_content_View mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.left.equalTo(self).offset(15);
//        make.right.equalTo(self).offset(-15);
//        make.top.equalTo(content_label.mas_bottom).offset(40);
//        make.height.mas_equalTo(SCREENH);
//    }];
//
//
//
//    CAGradientLayer *gl = [CAGradientLayer layer];
//    gl.frame = CGRectMake(0, 0, SCREENW-30, SCREENH);
//    gl.startPoint = CGPointMake(0, 1);
//    gl.endPoint = CGPointMake(0, 0);
//    gl.colors = @[(__bridge id)[UIColor colorWithHexString:@"#010101"].CGColor,(__bridge id)[UIColor colorWithHexString:@"#FFFFFF"].CGColor];
//    gl.locations = @[@(0.0),@(1.0f)];
//    [user_content_View.layer addSublayer:gl];
//
//
//    UIView *avatar_View = [[UIView alloc] init];
//    avatar_View.sui_cornerRadius = 20;
//    avatar_View.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.06];
//    [self addSubview:avatar_View];
//    [avatar_View mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.left.equalTo(user_content_View).offset(15);
//        make.top.equalTo(user_content_View).offset(15);
//        make.size.mas_equalTo(CGSizeMake(40, 40));
//    }];
//
//    UILabel *name_label = [[UILabel alloc] init];
//    name_label.font = [UIFont fontWithName:@"Poppins-Medium" size:15];
//    name_label.textColor = [UIColor colorWithHexString:@"#3F3F3F"];
//    name_label.text = @"user_name";
//    [self addSubview:name_label];
//    [name_label mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.left.equalTo(avatar_View.mas_right).offset(15);
//        make.centerY.equalTo(avatar_View);
//    }];
//
//
//    UIView *user_content_content_View = [[UIView alloc] init];
//    user_content_content_View.sui_cornerRadius = 20;
//    user_content_content_View.alpha = 0.04;
//    [self addSubview:user_content_content_View];
//    [user_content_content_View mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.left.equalTo(user_content_View).offset(10);
//        make.right.equalTo(user_content_View).offset(-10);
//        make.top.equalTo(avatar_View.mas_bottom).offset(14);
//        make.bottom.equalTo(user_content_View);
//    }];
//
//
    CAGradientLayer *contentgl = [CAGradientLayer layer];
    contentgl.frame = CGRectMake(0, 0, SCREENW, (546*(SCREENW/375)));
    contentgl.startPoint = CGPointMake(0, 0);
    contentgl.endPoint = CGPointMake(0, 1);
    contentgl.colors = @[(__bridge id)[[UIColor colorWithHexString:@"#010101"] colorWithAlphaComponent:1].CGColor,(__bridge id)[[UIColor colorWithHexString:@"#010101"] colorWithAlphaComponent:0].CGColor];
    contentgl.locations = @[@(0.0),@(1.0f)];
    [bg_imageView.layer addSublayer:contentgl];
//
//
//
    UIView *line = [[UIView alloc] init];
    line.backgroundColor =[[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
    [self addSubview:line];
    [line mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self);
        make.right.equalTo(self);
        make.height.equalTo(@1);
        make.bottom.equalTo(self).offset(-100);
    }];
    
   
    NSDictionary *attributes = @{NSFontAttributeName:[UIFont fontWithName:@"Poppins-Regular" size:14], NSForegroundColorAttributeName:[UIColor colorWithHexString:@"#999999"]};
    NSMutableAttributedString *text = [[NSMutableAttributedString alloc] initWithString:@"More questions? Use FAQ" attributes:attributes];
    
    [text yy_setAttribute:NSFontAttributeName value:[UIFont fontWithName:@"Poppins-Medium" size:14] range:[[text string] rangeOfString:@"Use FAQ"]];
        //设置高亮色和点击事件
    [text yy_setTextHighlightRange:[[text string] rangeOfString:@"Use FAQ"] color:[UIColor  colorWithHexString:@"#3797EF"] backgroundColor:[UIColor clearColor] tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect) {
       

    }];
    
    
    YYLabel *question_label = [[YYLabel alloc] init];
    question_label.attributedText = text;
    [self addSubview:question_label];
    [question_label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.top.equalTo(line.mas_bottom).offset(35);
    }];
  
}
@end
