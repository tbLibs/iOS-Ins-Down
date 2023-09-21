//
//  DDNetWrongViewController.m
//  ins
//
//  Created by DaVinci on 2023/8/3.
//

#import "DDNetWrongViewController.h"

@interface DDNetWrongViewController ()

@end

@implementation DDNetWrongViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self initUI];
}

-(void)viewWillLayoutSubviews{
    [super viewWillLayoutSubviews];
    self.view.frame = CGRectMake(0,SCREENH-240, SCREENW, 240);
    self.view.backgroundColor = [UIColor colorWithHexString:@"#232323"];
    self.view.layer.cornerRadius = 25;
    self.view.layer.maskedCorners = kCALayerMaxXMinYCorner |kCALayerMinXMinYCorner ;
}
-(void)initUI{
    UIImageView *errorNetImageView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"netError"]];
    [self.view addSubview:errorNetImageView];
    [errorNetImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.size.mas_equalTo(CGSizeMake(90, 90));
        make.top.equalTo(self.view).offset(20);
    }];
    UILabel  *title_label = [[UILabel alloc] init];
    title_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
    title_label.font = [UIFont fontWithName:@"Poppins-Regular" size:18];
    title_label.text = @"Could not connect to the server.";
    [self.view addSubview:title_label];
    [title_label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.top.equalTo(errorNetImageView.mas_bottom).offset(6);
    }];
    UIButton *agree_btn = [UIButton buttonWithType:UIButtonTypeCustom];
    agree_btn.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
    agree_btn.sui_cornerRadius  = 10;
    [agree_btn setTitle:@"Retry" forState:UIControlStateNormal];
    [agree_btn setTitleColor:[UIColor colorWithHexString:@"#3797EF"] forState:UIControlStateNormal];
    agree_btn.titleLabel.font = [UIFont fontWithName:@"Poppins-Medium" size:19];
    [self.view addSubview:agree_btn];
    [agree_btn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(20);
        make.right.equalTo(self.view).offset(-20);
        make.bottom.equalTo(self.view).offset(-TabBar_Bottom);
        make.height.equalTo(@54);
    }];
    __weak typeof(self)weakself = self;
    
    [agree_btn sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
        [weakself dismissViewControllerAnimated:YES completion:^{
            if(weakself.callBack){
                weakself.callBack();
            }
        }];
    }];
}
@end
