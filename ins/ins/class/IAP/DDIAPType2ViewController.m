//
//  DDIAPType2ViewController.m
//  ins
//
//  Created by DaVinci on 2024/4/3.
//

#import "DDIAPType2ViewController.h"
#import <SafariServices/SafariServices.h>
#import "DDIAPType2TrialView.h"
#import "DDIPATipsView.h"
typedef enum : NSUInteger {
    IAPStyle_month = 1,
    IAPStyle_month_trial,
} IAPStyle;
@interface DDIAPType2ViewController ()
@property (nonatomic, strong) UIButton *cancelButton;
@property(nonatomic, strong) UIButton *restoreBtn;
@property(nonatomic, strong) UILabel *titleLabel;


@property(nonatomic, strong) UILabel *explainLabel;
@property(nonatomic, strong) UIButton *continue_button;


@property(nonatomic, strong) DDIAPType2TrialView *monthView;
@property(nonatomic, strong) DDIAPType2TrialView *monthTrialView;


@property(nonatomic, assign) IAPStyle iapStyle;
@end

@implementation DDIAPType2ViewController




- (void)viewDidLoad {
    [super viewDidLoad];
    [self configUI];
    self.iapStyle = IAPStyle_month;
}

- (void)viewDidAppear:(BOOL)animated{
    [super viewDidAppear:animated];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        self.cancelButton.hidden = NO;
    });
}

-(void)configUI{
    UIImageView *bgImageView = [[UIImageView alloc] initWithImage:[UIImage  imageNamed:@"bg_common_pay"]];
    [self.view addSubview:bgImageView];
    [bgImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.equalTo(self.view);
        make.height.equalTo(@(SCREENW/375 * 812));
    }];

    [self.view addSubview:self.cancelButton];
    [self.cancelButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(15);
        make.top.equalTo(self.view).offset(12 + StatusBar_Height);
        make.size.mas_equalTo(CGSizeMake(24, 24));
    }];
    
    [self.view addSubview:self.restoreBtn];
    [self.restoreBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.cancelButton);
        make.right.equalTo(self.view).offset(-15);
        make.size.mas_equalTo(CGSizeMake(73, 37));
    }];
    
    self.titleLabel.text = STRING(@"IAP_Getunlimitedaccessnow");
    
    [self.view addSubview:self.titleLabel];
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.top.equalTo(self.cancelButton.mas_bottom).offset(77);
    }];
    
    
    UIImageView *prologoImageView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"ic_pay_pro"]];
    [self.view addSubview:prologoImageView];
    [prologoImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.titleLabel.mas_top);
        make.left.equalTo(self.titleLabel.mas_right).offset(-16);
        make.size.mas_offset(CGSizeMake(52, 26));
    }];
    
 
    __weak typeof(self)weakself = self;
    NSDictionary *attributes = @{NSFontAttributeName:[UIFont fontWithName:@"Poppins-Regular" size:12], NSForegroundColorAttributeName:[[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.5]};
    NSMutableAttributedString *text = [[NSMutableAttributedString alloc] initWithString:STRING(@"IAP_PrivacyPolicyandTermsofUse") attributes:attributes];
    [text yy_setUnderlineStyle:NSUnderlineStyleSingle range:[[text string] rangeOfString:STRING(@"IAP_PrivacyPolicy")]];
    [text yy_setUnderlineStyle:NSUnderlineStyleSingle range:[[text string] rangeOfString:STRING(@"IAP_TermsofUse")]];
    [text yy_setTextHighlightRange:[[text string] rangeOfString:STRING(@"IAP_PrivacyPolicy")] color:[[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.5] backgroundColor:[UIColor clearColor] tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect) {
        NSURL *url = [NSURL URLWithString:@"https://www.seamobitech.com/about/repost_privacy.html"]; // 替换为您要打开的网页的URL
        SFSafariViewController *safariViewController = [[SFSafariViewController alloc] initWithURL:url];
        [weakself presentViewController:safariViewController animated:YES completion:nil];

    }];
    //设置高亮色和点击事件
    [text yy_setTextHighlightRange:[[text string] rangeOfString:STRING(@"IAP_TermsofUse")] color:[[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.5] backgroundColor:[UIColor clearColor] tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect) {
        NSURL *url = [NSURL URLWithString:@"https://www.seamobitech.com/about/repost_tos.html"]; // 替换为您要打开的网页的URL
        SFSafariViewController *safariViewController = [[SFSafariViewController alloc] initWithURL:url];
        [weakself presentViewController:safariViewController animated:YES completion:nil];

    }];
    YYLabel *bottom_label = [[YYLabel alloc] init];
    bottom_label.attributedText = text;
    [self.view addSubview:bottom_label];
    [bottom_label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.bottom.equalTo(self.view).offset(-TabBar_Bottom-8);
    }];
    
    self.explainLabel.text = @"Billed $1.99/week, free trial for 3 days. Request a refund if you're not 100% satisfied. ";
    
    [self.view addSubview:self.explainLabel];
    [self.explainLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(25);
        make.right.equalTo(self.view).offset(-25);
        make.bottom.equalTo(bottom_label.mas_top).offset(-7);
        make.height.equalTo(@32);
    }];
    
    
    [self.view addSubview:self.continue_button];
    [self.continue_button mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(43);
        make.right.equalTo(self.view).offset(-43);
        make.bottom.equalTo(self.explainLabel.mas_top).offset(-9);
        make.height.equalTo(@54);
    }];
    
    
    
    [self.view addSubview:self.monthView];
    [self.monthView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(20);
        make.right.equalTo(self.view).offset(-20);
        make.bottom.equalTo(self.continue_button.mas_top).offset(-24);
        make.height.equalTo(@64);
    }];
    [self.view addSubview:self.monthTrialView];
    [self.monthTrialView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(20);
        make.right.equalTo(self.view).offset(-20);
        make.bottom.equalTo(self.monthView.mas_top).offset(-16);
        make.height.equalTo(@64);
    }];
    
    
    UIScrollView *scrolleView = [[UIScrollView alloc] init];
    scrolleView.contentSize = CGSizeMake(0, 200);
    [self.view addSubview:scrolleView];
    
    [scrolleView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.left.equalTo(self.view);
        make.top.equalTo(self.titleLabel.mas_bottom).offset(28);
        make.bottom.equalTo(self.monthTrialView.mas_top).offset(-28);
    }];
    
    
    DDIPATipsView *tips1 = [[DDIPATipsView alloc] init];
    tips1.title_label.text = STRING(@"IAP_Nowatermark");
    [scrolleView addSubview:tips1];
    [tips1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(scrolleView);
        make.left.equalTo(self.view).offset(46);
        make.height.equalTo(@24);
    }];
    DDIPATipsView *tips2 = [[DDIPATipsView alloc] init];
    tips2.title_label.text = STRING(@"IAP_Removeallads");
    [scrolleView addSubview:tips2];
    [tips2 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(tips1.mas_bottom).offset(14);
        make.left.equalTo(self.view).offset(46);
        make.height.equalTo(@24);
    }];
    DDIPATipsView *tips3 = [[DDIPATipsView alloc] init];
    tips3.title_label.text = STRING(@"IAP_Repoststoryandpost");
    [scrolleView addSubview:tips3];
    [tips3 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(tips2.mas_bottom).offset(14);
        make.left.equalTo(self.view).offset(46);
        make.height.equalTo(@24);
    }];
    DDIPATipsView *tips4 = [[DDIPATipsView alloc] init];
    tips4.title_label.text = STRING(@"IAP_FullaccesstoAlcaption");
    [scrolleView addSubview:tips4];
    [tips4 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(tips3.mas_bottom).offset(14);
        make.left.equalTo(self.view).offset(46);
        make.height.equalTo(@24);
    }];
    DDIPATipsView *tips5 = [[DDIPATipsView alloc] init];
    tips5.title_label.text = STRING(@"IAP_Fullaccesstotrendinghashtags");
    [scrolleView addSubview:tips5];
    [tips5 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(tips4.mas_bottom).offset(14);
        make.left.equalTo(self.view).offset(46);
        make.height.equalTo(@24);
    }];
    
    
    [self.monthTrialView sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
        weakself.iapStyle = IAPStyle_month_trial;
    }];
    [self.monthView sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
        weakself.iapStyle = IAPStyle_month;
    }];
}

-(UILabel *)titleLabel{
    if (!_titleLabel) {
        _titleLabel = [[UILabel alloc] init];
        _titleLabel.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        _titleLabel.font = [UIFont fontWithName:@"Poppins-SemiBold" size:32];
        _titleLabel.textAlignment = NSTextAlignmentCenter;
        _titleLabel.numberOfLines = 2;
        _titleLabel.sui_shadowColor = [[UIColor colorWithHexString:@"#000000"] colorWithAlphaComponent:0.3];
        _titleLabel.sui_shadowOpacity = 1;
        _titleLabel.sui_shadowRadius = 1;
        _titleLabel.sui_shadowOffset = CGSizeMake(0, 1);

    }
    return _titleLabel;
}
- (UILabel *)explainLabel {
    if (!_explainLabel) {
        _explainLabel = [[UILabel alloc]  init];
        _explainLabel.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        _explainLabel.font = [UIFont fontWithName:@"Poppins-Regular" size:11];
        _explainLabel.textAlignment = NSTextAlignmentCenter;
        _explainLabel.numberOfLines = 0;
    }
    
    return _explainLabel;
}

-(UIButton *)continue_button {
    
    if (!_continue_button) {
        _continue_button = [UIButton buttonWithType:UIButtonTypeCustom];
        _continue_button.backgroundColor = [UIColor colorWithHexString:@"#FFFFFF"];
        _continue_button.sui_cornerRadius  = 27;
        [_continue_button setTitle:STRING(@"IAP_Startfreetrail") forState:UIControlStateNormal];
        [_continue_button setTitleColor:[UIColor colorWithHexString:@"#512DDE"] forState:UIControlStateNormal];
        _continue_button.titleLabel.font = [UIFont fontWithName:@"Poppins-SemiBold" size:18];
        [_continue_button setImage:[UIImage imageNamed:@"ic_pay_rightarrow"] forState:UIControlStateNormal];
    }
    return  _continue_button;
}

- (UIButton *)cancelButton{
    if (!_cancelButton) {
        _cancelButton = [UIButton buttonWithType:UIButtonTypeCustom];
        _cancelButton.hidden = YES;
        [_cancelButton setImage:[UIImage imageNamed:@"ic_pay_close"] forState:UIControlStateNormal];
        [_cancelButton addTarget:self action:@selector(canccelHandel) forControlEvents:UIControlEventTouchUpInside];
    }
    
    return  _cancelButton;
}
-(UIButton *)restoreBtn{
    if(!_restoreBtn){
        _restoreBtn = [[UIButton alloc] init];
        [_restoreBtn setTitleColor:[[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.7] forState:UIControlStateNormal];
        _restoreBtn.titleLabel.font = [UIFont fontWithName:@"Poppins-Medium" size:14];
        [_restoreBtn setTitle:STRING(@"IAP_Restore") forState:UIControlStateNormal];
    }
    return _restoreBtn;
}


- (DDIAPType2TrialView *)monthView{
    if (!_monthView) {
        _monthView = [[DDIAPType2TrialView alloc] init];
        _monthView.title_label.textColor = [UIColor colorWithHexString:@"FFFFFF"];
        _monthView.title_label.text = @"Monthly";
        _monthView.price_label.text = @"$6.98/month";
    }
    return _monthView;
}

- (DDIAPType2TrialView *)monthTrialView{
    if (!_monthTrialView) {
        _monthTrialView = [[DDIAPType2TrialView alloc] init];
        _monthTrialView.title_label.textColor = [UIColor colorWithHexString:@"FFF85A"];
        _monthTrialView.title_label.text = @"3-Day Free Trial";
        _monthTrialView.price_label.text = @"then $1.99/week";
    }
    return _monthTrialView;
}





#pragma mark -- function
-(void)canccelHandel{
    [super back];
    [self dismissViewControllerAnimated:YES completion:^{}];
}

-(void)setIapStyle:(IAPStyle)iapStyle{
    _iapStyle = iapStyle;
    if (iapStyle == IAPStyle_month) {
        self.monthTrialView.sui_borderColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.monthTrialView.icon_imageView.image = [UIImage imageNamed:@"ic_pay_card_unselected"];
        self.monthView.sui_borderColor = [UIColor colorWithHexString:@"#FFF85A"];
        self.monthView.icon_imageView.image = [UIImage imageNamed:@"ic_pay_card_selected"];
        [self.continue_button setTitle:STRING(@"IAP_Continue") forState:UIControlStateNormal];
        
        self.explainLabel.hidden = YES;
    }else{
        self.monthTrialView.sui_borderColor = [UIColor colorWithHexString:@"#FFF85A"];
        self.monthTrialView.icon_imageView.image = [UIImage imageNamed:@"ic_pay_card_selected"];
        self.monthView.sui_borderColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.monthView.icon_imageView.image = [UIImage imageNamed:@"ic_pay_card_unselected"];
        [self.continue_button setTitle:STRING(@"IAP_Startfreetrail") forState:UIControlStateNormal];
        
        self.explainLabel.hidden = NO;
    }
    
    
}
@end

