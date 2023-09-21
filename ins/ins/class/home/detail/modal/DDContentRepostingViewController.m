//
//  DDContentRepostingViewController.m
//  ins
//
//  Created by DaVinci on 2023/8/1.
//

#import "DDContentRepostingViewController.h"

@interface DDContentRepostingViewController ()
@property(nonatomic, strong) UITapGestureRecognizer *tapBehindGesture;
@end

@implementation DDContentRepostingViewController
-(void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    [[ThinkingAnalyticsSDK sharedInstance] track:@"disclaimer_dialog_show"];
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.tapBehindGesture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleTapBehind:)];
    [self.tapBehindGesture setNumberOfTapsRequired:1];
    [self.tapBehindGesture setCancelsTouchesInView:NO]; //So the user can still interact with controls in the modal view
    [[DDKitTool getMainWindow] addGestureRecognizer:self.tapBehindGesture];
    [self initUI];
}
-(void)dealloc{
    [[DDKitTool getMainWindow] removeGestureRecognizer:self.tapBehindGesture];
}
#pragma mark - UIGestureRecognizer Delegate
- (void)handleTapBehind:(UITapGestureRecognizer *)sender

{

    if (sender.state == UIGestureRecognizerStateEnded) {
        CGPoint location = [sender locationInView:nil];
        if (![self.view pointInside:[self.view convertPoint:location fromView:self.view.window] withEvent:nil]) {
          
            [self dismissViewControllerAnimated:YES completion:nil];

        }

    }

}
-(void)viewWillLayoutSubviews{
    [super viewWillLayoutSubviews];
    self.view.frame = CGRectMake(0,SCREENH-376-Navigation_Height, SCREENW, 376);
    self.view.sui_cornerRadius = 25;
    self.view.backgroundColor = [UIColor colorWithHexString:@"#232323"];
}
-(void)initUI{
    UIView *topView  = [[UIView alloc] init];
    topView.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.35];
    topView.sui_cornerRadius = 1.5;
    [self.view addSubview:topView];
    [topView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.top.equalTo(self.view).offset(15);
        make.size.mas_equalTo(CGSizeMake(50, 3));
    }];
    
    UILabel  *title_label = [[UILabel alloc] init];
    title_label.textColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.5];
    title_label.font = [UIFont fontWithName:@"Poppins-Regular" size:15];
    title_label.text = STRING(@"RepostVideo_repost_ContentReposting");
    [self.view addSubview:title_label];
    [title_label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.top.equalTo(topView.mas_bottom).offset(12);
    }];
    
    UILabel *content_label = [[UILabel alloc] init];
    content_label.textColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.5];
    content_label.font = [UIFont fontWithName:@"Poppins-Regular" size:12];
    content_label.numberOfLines = 0;
    content_label.text = STRING(@"RepostVideo_repost_ContentReposting_detail");
    [self.view addSubview:content_label];
    [content_label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(30);
        make.right.equalTo(self.view).offset(-30);
        make.top.equalTo(title_label.mas_bottom).offset(25);
    }];
    
    
    
    
    UIButton *agree_btn = [UIButton buttonWithType:UIButtonTypeCustom];
    agree_btn.backgroundColor = [UIColor colorWithHexString:@"#3797EF"];
    agree_btn.sui_cornerRadius  = 10;
    [agree_btn setTitle:STRING(@"RepostVideo_repost_IAgree") forState:UIControlStateNormal];
    [agree_btn setTitleColor:[UIColor colorWithHexString:@"#FFFFFF"] forState:UIControlStateNormal];
    agree_btn.titleLabel.font = [UIFont fontWithName:@"Poppins-Medium" size:19];
    [self.view addSubview:agree_btn];
    [agree_btn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(20);
        make.right.equalTo(self.view).offset(-20);
        make.bottom.equalTo(self.view).offset(-TabBar_Bottom-20);
        make.height.equalTo(@54);
    }];
    
    
    UIButton *disagree_btn = [UIButton buttonWithType:UIButtonTypeCustom];
    disagree_btn.backgroundColor = [[UIColor colorWithHexString:@"#EF3748"] colorWithAlphaComponent:0.06];
    disagree_btn.sui_cornerRadius  = 10;
    [disagree_btn setTitle:STRING(@"RepostVideo_repost_IDisagree") forState:UIControlStateNormal];
    [disagree_btn setTitleColor:[UIColor colorWithHexString:@"#EF3748"] forState:UIControlStateNormal];
    disagree_btn.titleLabel.font = [UIFont fontWithName:@"Poppins-Medium" size:19];
    [self.view addSubview:disagree_btn];
    [disagree_btn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(20);
        make.right.equalTo(self.view).offset(-20);
        make.bottom.equalTo(agree_btn.mas_top).offset(-15);
        make.height.equalTo(@54);
    }];
    
    __weak typeof(self)weakself = self;
    [disagree_btn sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
        [weakself dismissViewControllerAnimated:YES completion:^{
                    
        }];
    }];
    [agree_btn sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
        [weakself dismissViewControllerAnimated:YES completion:^{
            if(weakself.callBack){
                weakself.callBack();
            }
        }];
    }];
}


@end
