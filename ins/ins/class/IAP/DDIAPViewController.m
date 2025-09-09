//
//  DDIAPViewController.m
//  ins
//
//  Created by DaVinci on 2023/8/8.
//

#import "DDIAPViewController.h"
#import "DDIAPTrialView.h"
#import "DDDescribeView.h"
#import <StoreKit/StoreKit.h>
#import "DDIAPTool.h"
#import <SafariServices/SafariServices.h>

typedef enum : NSUInteger {
    IAPStyle_week = 1,
    IAPStyle_week_trial,
} IAPStyle;
@interface DDIAPViewController ()
@property(nonatomic, strong) DDIAPTrialView *trialView;
@property(nonatomic, strong) UIImageView *closeBtn;
@property(nonatomic, strong) UIButton *restoreBtn;
@property(nonatomic, strong) UIButton *continue_button;

@property(nonatomic, strong) UILabel *fee_label;





//iap
@property(nonatomic, assign) IAPStyle iapStyle;


@property (nonatomic, strong) SKProduct* product;
@property (nonatomic, strong) NSMutableArray* productArray;
@end

@implementation DDIAPViewController
//-(void)viewWillAppear:(BOOL)animated{
//    [super viewWillAppear:animated];
//
//}
-(void)viewDidDisappear:(BOOL)animated{
        [super viewDidDisappear:animated];
        NSLog(@"%s",__func__);
        [DDIAPTool shareInstance].restoreCompleted = nil;
        [DDIAPTool shareInstance].validateReceipt = nil;
        [DDIAPTool shareInstance].productsRequest = nil;
        [DDIAPTool shareInstance].TransactionFailed = nil;
}
- (void)viewDidLoad {
    [super viewDidLoad];
    [self initData];
    [self initUI];
    NSLog(@"%s",__func__);
}

-(void)initData{
    self.iapStyle = IAPStyle_week;
    self.productArray = [[NSMutableArray alloc] init];
    if([DDIAPTool shareInstance].products.count > 0){
        [self reloadProducts];
    }else{
        [[DDIAPTool shareInstance] requestProduct];
    }
}
-(void)reloadProducts{
    for (SKProduct* product in [DDIAPTool shareInstance].products) {
        if ([product.productIdentifier isEqualToString:APP_product_id_week_trial]) {
            if(self.iapStyle == IAPStyle_week){
                self.product = product;
            }
            NSDictionary *dict  = [[NSDictionary alloc] initWithObjectsAndKeys:product,@"product",@(IAPStyle_week),@"IAPStyle", nil];
            [self.productArray addObject:dict];
        }else if ([product.productIdentifier isEqualToString:APP_product_id_week_trial]){
            if(self.iapStyle == IAPStyle_week_trial){
                self.product = product;
            }
            NSDictionary *dict  = [[NSDictionary alloc] initWithObjectsAndKeys:product,@"product",@(IAPStyle_week_trial),@"IAPStyle", nil];
            [self.productArray addObject:dict];
        }
        
       
        if(self.product.price){
            NSNumberFormatter *priceFormatter = [[NSNumberFormatter alloc] init];
            [priceFormatter setNumberStyle:NSNumberFormatterCurrencyStyle];
            [priceFormatter setLocale:self.product.priceLocale];
            NSString *formattedPrice = [priceFormatter stringFromNumber:self.product.price];
            if(self.iapStyle == IAPStyle_week){
                self.fee_label.text = [NSString stringWithFormat:@"%@ %@ %@",STRING(@"IAP_Justfor"),formattedPrice,STRING(@"IAP_month")];
            }else{
                self.fee_label.text = [NSString stringWithFormat:@"%@ %@ %@",STRING(@"IAP_freetrial"),formattedPrice,STRING(@"IAP_month")];
            }
            
        }else{
            if(self.iapStyle == IAPStyle_week){
                self.fee_label.text = [NSString stringWithFormat:@"%@ %@ %@",STRING(@"IAP_Justfor"),@"--",STRING(@"IAP_month")];
            }else{
                self.fee_label.text = [NSString stringWithFormat:@"%@ %@ %@",STRING(@"IAP_freetrial"),@"--",STRING(@"IAP_month")];
            }
           
        }
    }
}
-(void)initUI{
    __weak typeof(self)weakself = self;

    UIImageView *content_BGView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"iap_bg"]];
    [self.view addSubview:content_BGView];
    [content_BGView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.right.left.equalTo(self.view);
        make.height.mas_equalTo(SCREENW*(562.00/414.00));
    }];

    CAGradientLayer *gl = [CAGradientLayer layer];
    gl.frame = CGRectMake(0,0, SCREENW, SCREENH);
    gl.startPoint = CGPointMake(0,1);
    gl.endPoint = CGPointMake(0, 0);
    gl.colors = @[(__bridge id)[[UIColor colorWithHexString:@"#040617"] colorWithAlphaComponent:0.84].CGColor,(__bridge id)[[UIColor colorWithHexString:@"#040617"] colorWithAlphaComponent:0.0].CGColor];
    gl.locations = @[@(0.0f),@(1.0f)];
    [self.view.layer addSublayer:gl];

    
    
//    __weak typeof(self) weakself = self;
    
    
    NSDictionary *attributes = @{NSFontAttributeName:[UIFont fontWithName:@"Poppins-Regular" size:10], NSForegroundColorAttributeName:[[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.4]};
    NSMutableAttributedString *text = [[NSMutableAttributedString alloc] initWithString:STRING(@"IAP_PrivacyPolicyandTermsofUse") attributes:attributes];
    [text yy_setUnderlineStyle:NSUnderlineStyleSingle range:[[text string] rangeOfString:STRING(@"IAP_PrivacyPolicy")]];
    [text yy_setUnderlineStyle:NSUnderlineStyleSingle range:[[text string] rangeOfString:STRING(@"IAP_TermsofUse")]];
    [text yy_setTextHighlightRange:[[text string] rangeOfString:STRING(@"IAP_PrivacyPolicy")] color:[[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.4] backgroundColor:[UIColor clearColor] tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect) {
        NSURL *url = [NSURL URLWithString:@"https://www.seamobitech.com/about/repost_privacy.html"]; // 替换为您要打开的网页的URL
        SFSafariViewController *safariViewController = [[SFSafariViewController alloc] initWithURL:url];
        [weakself presentViewController:safariViewController animated:YES completion:nil];

    }];
    //设置高亮色和点击事件
    [text yy_setTextHighlightRange:[[text string] rangeOfString:STRING(@"IAP_TermsofUse")] color:[[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.4] backgroundColor:[UIColor clearColor] tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect) {
        NSURL *url = [NSURL URLWithString:@"https://www.seamobitech.com/about/repost_tos.html"]; // 替换为您要打开的网页的URL
        SFSafariViewController *safariViewController = [[SFSafariViewController alloc] initWithURL:url];
        [weakself presentViewController:safariViewController animated:YES completion:nil];

    }];
    YYLabel *bottom_label = [[YYLabel alloc] init];
    bottom_label.attributedText = text;
    [self.view addSubview:bottom_label];
    [bottom_label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.bottom.equalTo(self.view).offset(-TabBar_Bottom-20);
    }];

    UILabel *cancel_label = [[UILabel alloc] init];
    cancel_label.textColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.4];
    cancel_label.font = [UIFont fontWithName:@"Poppins-Regular" size:10];
    cancel_label.text = STRING(@"IAP_Youcancancelsubscriptionanytime");
    [self.view addSubview:cancel_label];
    [cancel_label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(bottom_label.mas_top);
        make.centerX.equalTo(self.view);
    }];


    UIButton *continue_button = [UIButton buttonWithType:UIButtonTypeCustom];
    continue_button.backgroundColor = [UIColor colorWithHexString:@"#3797EF"];
    continue_button.sui_cornerRadius  = 10;
    [continue_button setTitle:STRING(@"IAP_Continue") forState:UIControlStateNormal];
    [continue_button setTitleColor:[UIColor colorWithHexString:@"#FFFFFF"] forState:UIControlStateNormal];
    continue_button.titleLabel.font = [UIFont fontWithName:@"Poppins-Medium" size:20];
    [self.view addSubview:continue_button];
    [continue_button mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(20);
        make.right.equalTo(self.view).offset(-20);
        make.bottom.equalTo(cancel_label.mas_top).offset(-15);
        make.height.equalTo(@60);
    }];
    self.continue_button = continue_button;

    [self.view addSubview:self.trialView];
    [self.trialView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(20);
        make.right.equalTo(self.view).offset(-20);
        make.bottom.equalTo(continue_button.mas_top).offset(-24);
        make.height.equalTo(@60);
    }];

    UILabel *fee_label = [[UILabel alloc] init];
    fee_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
    fee_label.font = [UIFont fontWithName:@"Poppins-Regular" size:18];
    if(self.product.price){
        NSNumberFormatter *priceFormatter = [[NSNumberFormatter alloc] init];
        [priceFormatter setNumberStyle:NSNumberFormatterCurrencyStyle];
        [priceFormatter setLocale:self.product.priceLocale];
        NSString *formattedPrice = [priceFormatter stringFromNumber:self.product.price];
        fee_label.text = [NSString stringWithFormat:@"%@ %@ %@",STRING(@"IAP_Justfor"),formattedPrice,STRING(@"IAP_month")];
    }else{
        fee_label.text = [NSString stringWithFormat:@"%@ %@ %@",STRING(@"IAP_Justfor"),@"--",STRING(@"IAP_month")];
    }
    fee_label.textAlignment = NSTextAlignmentCenter;
    fee_label.adjustsFontSizeToFitWidth = YES;
    [self.view addSubview:fee_label];
    [fee_label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.trialView.mas_top).offset(-15);
//        make.centerX.equalTo(self.view);
        make.left.equalTo(self.view).offset(12);
        make.right.equalTo(self.view).offset(-12);
    }];


    NSDictionary *Removeattributes = @{NSFontAttributeName:[UIFont fontWithName:@"Poppins-Regular" size:18], NSForegroundColorAttributeName:[UIColor colorWithHexString:@"#FFFFFF"]};
    NSMutableAttributedString *Removetext = [[NSMutableAttributedString alloc] initWithString:STRING(@"IAP_Removewatermark") attributes:Removeattributes];
    [Removetext yy_setFont:[UIFont fontWithName:@"Poppins-SemiBold" size:18] range:[[Removetext string] rangeOfString:@"Remove"]];
    [Removetext yy_setColor:[UIColor colorWithHexString:@"#3797EF"] range:[[Removetext string] rangeOfString:@"Remove"]];
    DDDescribeView *RemoveView = [[DDDescribeView alloc] init];
    RemoveView.title_label.attributedText  = Removetext;
    [self.view addSubview:RemoveView];
    [RemoveView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.bottom.equalTo(fee_label.mas_top).offset(-80);
    }];

    NSDictionary *Noadsattributes = @{NSFontAttributeName:[UIFont fontWithName:@"Poppins-Regular" size:18], NSForegroundColorAttributeName:[UIColor colorWithHexString:@"#FFFFFF"]};
    NSMutableAttributedString *noAdstext = [[NSMutableAttributedString alloc] initWithString:STRING(@"IAP_100%Noads") attributes:Noadsattributes];
    [noAdstext yy_setFont:[UIFont fontWithName:@"Poppins-SemiBold" size:18] range:[[noAdstext string] rangeOfString:@"100%"]];
    [noAdstext yy_setColor:[UIColor colorWithHexString:@"#3797EF"] range:[[noAdstext string] rangeOfString:@"100%"]];
    DDDescribeView *noAdsView = [[DDDescribeView alloc] init];
    noAdsView.title_label.attributedText  = noAdstext;
    [self.view addSubview:noAdsView];
    [noAdsView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(RemoveView);
        make.top.equalTo(RemoveView.mas_bottom).offset(40);
    }];

    UILabel *title_label = [[UILabel alloc] init];
    title_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
    title_label.font = [UIFont fontWithName:@"Poppins-SemiBold" size:44];
    title_label.text = STRING(@"IAP_Getunlimitedaccessnow");
    title_label.numberOfLines = 2;
    title_label.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:title_label];
    [title_label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(RemoveView.mas_top).offset(-30);
        make.centerX.equalTo(self.view);
    }];
    self.fee_label = fee_label;
    [self.view addSubview:self.closeBtn];
    [self.closeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(21);
        make.size.mas_equalTo(CGSizeMake(28, 28));
        make.top.equalTo(self.view).offset(16+StatusBar_Height);
    }];

    [self.closeBtn sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
        [[ThinkingAnalyticsSDK sharedInstance] track:@"pro_plan_close"];
        [weakself back];
    }];


    [self.view addSubview:self.restoreBtn];
    [self.restoreBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.view).offset(-23);
        make.centerY.equalTo(self.closeBtn);
        make.size.mas_equalTo(CGSizeMake(80, 30));
    }];


    //methods
    [self.trialView sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
        [[ThinkingAnalyticsSDK sharedInstance] track:@"pro_plan_cutover"];
        if(weakself.iapStyle == IAPStyle_week){
            weakself.iapStyle = IAPStyle_week_trial;
        }else{
            weakself.iapStyle = IAPStyle_week;
        }
    }];
    [self.continue_button sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
//        if(!weakself.product || !weakself.product.productIdentifier){
//            return;
//        }
        if([DDIAPTool shareInstance].products.count == 0 ){
            dispatch_async(dispatch_get_main_queue(), ^{
                [MBProgressHUD showHUDAddedTo:weakself.view animated:YES];
            });
            [[DDIAPTool shareInstance] requestProduct];
        }else{
            dispatch_async(dispatch_get_main_queue(), ^{
                [MBProgressHUD showHUDAddedTo:weakself.view animated:YES];
            });
            SKPayment *payment = [SKPayment paymentWithProduct:weakself.product];
            [[DDIAPTool shareInstance] buyPaymen:payment];
        }
    }];
    [self.restoreBtn sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
        dispatch_async(dispatch_get_main_queue(), ^{
            [MBProgressHUD showHUDAddedTo:weakself.view animated:YES];
        });
        [[DDIAPTool shareInstance] restorePaymen];
    }];
    
    [DDIAPTool shareInstance].productsRequest = ^{
        dispatch_async(dispatch_get_main_queue(), ^{
            [MBProgressHUD hideHUDForView:weakself.view animated:YES];
            [weakself reloadProducts];
        });
    };
    [DDIAPTool shareInstance].validateReceipt = ^(NSString * _Nonnull error_string, BOOL success) {
        if(success){
            dispatch_async(dispatch_get_main_queue(), ^{
                   [MBProgressHUD hideHUDForView:weakself.view animated:YES];
                   [weakself.view makeToast:error_string duration:2.0 position:CSToastPositionCenter];
                   [weakself back];
               });
            if([self.product.productIdentifier isEqualToString:@"APP_product_id_week_trial"]){
                [[DDAnalyzeTool shareInstance] track:@"Pro_plan_subscribe" properties:@{ @"plan": @"trial plan"}];
            }else{
                [[DDAnalyzeTool shareInstance] track:@"Pro_plan_subscribe" properties:@{ @"plan": @"monthly plan"}];
            }
            [[DDAnalyzeTool shareInstance] track:@"Pro_plan_subscribe" properties:@{ @"cost": @"4.99$"}];
        }else{
            dispatch_async(dispatch_get_main_queue(), ^{
                   [MBProgressHUD hideHUDForView:weakself.view animated:YES];
                   [weakself.view makeToast:error_string duration:2.0 position:CSToastPositionCenter];
               });
        }
    };
    
    [DDIAPTool shareInstance].restoreCompleted = ^(NSString * _Nonnull error_string, BOOL success) {
         dispatch_async(dispatch_get_main_queue(), ^{
               [MBProgressHUD hideHUDForView:weakself.view animated:YES];
               [weakself.view makeToast:error_string duration:2.0 position:CSToastPositionCenter];
           });
    };
    
    [DDIAPTool shareInstance].TransactionFailed = ^(NSString * _Nonnull error_string, BOOL success) {
        dispatch_async(dispatch_get_main_queue(), ^{
              [MBProgressHUD hideHUDForView:weakself.view animated:YES];
              [weakself.view makeToast:error_string duration:2.0 position:CSToastPositionCenter];
          });
    };
}
-(void)back{
    [super back];
    [self dismissViewControllerAnimated:YES completion:^{ }];
    [[NSNotificationCenter defaultCenter] postNotificationName:USER_IAP_Success object:nil];
}

//
-(DDIAPTrialView *)trialView{

    if(!_trialView){

        _trialView = [[DDIAPTrialView alloc] init];
        _trialView.sui_cornerRadius = 10;
    }


    return _trialView;
}

-(UIImageView *)closeBtn{
    if(!_closeBtn){
        _closeBtn = [[UIImageView alloc] init];
        _closeBtn.image = [UIImage imageNamed:@"iap_close"];
    }
    return _closeBtn;

}
-(UIButton *)restoreBtn{
    if(!_restoreBtn){
        _restoreBtn = [[UIButton alloc] init];
        _restoreBtn.backgroundColor = [[UIColor colorWithHexString:@"#000000"] colorWithAlphaComponent:0.2];
        _restoreBtn.sui_cornerRadius = 8;
        [_restoreBtn setTitle:STRING(@"IAP_Restore") forState:UIControlStateNormal];
        [_restoreBtn setTitleColor:[UIColor colorWithHexString:@"#FFFFFF"] forState:UIControlStateNormal];
        _restoreBtn.titleLabel.font = [UIFont fontWithName:@"Poppins-Regular" size:12];
        [_restoreBtn setImage:[UIImage imageNamed:@"restore"] forState:UIControlStateNormal];
    }
    return _restoreBtn;
}
//
////function
-(void)setIapStyle:(IAPStyle)iapStyle{
    _iapStyle = iapStyle;
    
    if(_iapStyle == IAPStyle_week){
        self.trialView.icon_imageView.image = [UIImage imageNamed:@"iap_trail_unselect"];
        self.trialView.title_label.text  = STRING(@"IAP_NotsureActivatefreetrial");
        self.trialView.sui_borderColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.continue_button.backgroundColor = [UIColor colorWithHexString:@"#3797EF"];
        if(self.product.price){
            NSNumberFormatter *priceFormatter = [[NSNumberFormatter alloc] init];
            [priceFormatter setNumberStyle:NSNumberFormatterCurrencyStyle];
            [priceFormatter setLocale:self.product.priceLocale];
            NSString *formattedPrice = [priceFormatter stringFromNumber:self.product.price];
            self.fee_label.text = [NSString stringWithFormat:@"%@ %@ %@",STRING(@"IAP_Justfor"),formattedPrice,STRING(@"IAP_month")];
        }else{
            self.fee_label.text = [NSString stringWithFormat:@"%@ %@ %@",STRING(@"IAP_Justfor"),@"--",STRING(@"IAP_month")];
        }
       
        for (NSDictionary *dict in self.productArray) {
            if([dict[@"IAPStyle"] intValue] ==  IAPStyle_week){
                self.product = dict[@"product"];
            }
        }
    }else{
        self.trialView.icon_imageView.image = [UIImage imageNamed:@"iap_trail_select"];
        self.trialView.title_label.text  = STRING(@"IAP_freetrialactivated");
        self.trialView.sui_borderColor = [UIColor colorWithHexString:@"#2AF0A5"];
        self.continue_button.backgroundColor = [UIColor colorWithHexString:@"#2AF0A5"];
        if(self.product.price){
            NSNumberFormatter *priceFormatter = [[NSNumberFormatter alloc] init];
            [priceFormatter setNumberStyle:NSNumberFormatterCurrencyStyle];
            [priceFormatter setLocale:self.product.priceLocale];
            NSString *formattedPrice = [priceFormatter stringFromNumber:self.product.price];
            self.fee_label.text = [NSString stringWithFormat:@"%@ %@ %@",STRING(@"IAP_freetrial"),formattedPrice,STRING(@"IAP_month")];
        }else{
            self.fee_label.text = [NSString stringWithFormat:@"%@ %@ %@",STRING(@"IAP_freetrial"),@"--",STRING(@"IAP_month")];
        }
        for (NSDictionary *dict in self.productArray) {
            if([dict[@"IAPStyle"] intValue] ==  IAPStyle_week_trial){
                self.product = dict[@"product"];
            }
        }
    }
}

@end
