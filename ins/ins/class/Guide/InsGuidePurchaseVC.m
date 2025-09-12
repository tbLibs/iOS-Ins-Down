//
//  InsGuidePurchaseVC.m
//  ins
//
//  Created by 王哲 on 2024/9/9.
//

#import "InsGuidePurchaseVC.h"
#import "AppDelegate.h"
@interface InsGuidePurchaseVC ()
@property(nonatomic,strong)UILabel *introLab;
@property(nonatomic,strong)UIImageView *introView;
@property(nonatomic,strong)UIButton *introBtn;
@property(nonatomic,strong)UILabel *introTitleLab;
@property (nonatomic, strong) UIButton *cancelButton;
@property(nonatomic, strong) UIButton *restoreBtn;
@property(nonatomic,strong)NSMutableArray *dataArr;
@end

@implementation InsGuidePurchaseVC

- (void)viewDidLoad {
    [super viewDidLoad];
    [[DDAnalyzeTool shareInstance] track:@"pro_plan_show" properties:@{ @"source": @"firstInstall"}];
    [[DDBurialPoint shared] pageName:@"insios_OB1_intro4"];
    UIImageView *imgView=[[UIImageView alloc]initWithImage:[UIImage imageNamed:@"bg_guidepage"]];
    [self.view addSubview:imgView];
    [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.bottom.left.right.equalTo(self.view);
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
    
    [self.view addSubview:self.introLab];
    [self.introLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(34);
        make.right.offset(-34);
        make.top.offset(76*kScaleHeight);
        make.height.mas_equalTo(132*kScaleHeight);
    }];
    
    [self.view addSubview:self.introView];
    [self.introView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(28);
        make.right.offset(-28);
        make.top.equalTo(self.introLab.mas_bottom).offset(16*kScaleHeight);
        make.height.mas_equalTo(315*kScaleHeight);
    }];
    
    [self.view addSubview:self.introTitleLab];
    [self.introTitleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(34);
        make.right.offset(-34);
        make.top.equalTo(self.introView.mas_bottom).offset(45*kScaleHeight);
        make.height.mas_equalTo(68*kScaleHeight);
    }];
    
    [self.view addSubview:self.introBtn];
    [self.introBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(43);
        make.right.offset(-43);
        make.top.equalTo(self.introTitleLab.mas_bottom).offset(48*kScaleHeight);
        make.height.mas_equalTo(54);
    }];
    [self loadData];
    // Do any additional setup after loading the view.
}

- (void)viewDidAppear:(BOOL)animated{
    [super viewDidAppear:animated];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        self.cancelButton.hidden = NO;
    });
}

-(UILabel *)introLab{
    if(!_introLab){
        _introLab=[[UILabel alloc]init];
        _introLab.textColor=[UIColor whiteColor];
        _introLab.numberOfLines=0;
        _introLab.textAlignment=NSTextAlignmentLeft;
        _introLab.font=[UIFont fontWithName:@"OpenSans-ExtraBold" size:32*kScaleHeight];
        _introLab.text=STRING(@"Boost Your\nInfluence\nWithout Limits");
    }
    return _introLab;
}

-(UIImageView *)introView{
    if(!_introView){
        _introView=[[UIImageView alloc]initWithImage:[UIImage imageNamed:@"img_guidepage_04"]];
        _introView.contentMode=UIViewContentModeScaleAspectFit;
    }
    return _introView;
}

-(UILabel *)introTitleLab{
    if(!_introTitleLab){
        _introTitleLab=[[UILabel alloc]init];
        _introTitleLab.textColor=[UIColor whiteColor];
        _introTitleLab.numberOfLines=0;
        _introTitleLab.textAlignment=NSTextAlignmentLeft;
        _introTitleLab.font=[UIFont systemFontOfSize:14*kScaleHeight];
        _introTitleLab.text=STRING(@"By tap “Continue\" to repost without limits.\n\nTry 3 days for free, then $2.99/week.\nAuto-renewable. Cancel anytime.");
    }
    return _introTitleLab;
}

-(UIButton *)introBtn{
    if(!_introBtn){
        _introBtn=[UIButton buttonWithType:0];
        _introBtn.backgroundColor=[UIColor whiteColor];
        _introBtn.layer.cornerRadius=27;
        [_introBtn setTitle:STRING(@"Continue") forState:UIControlStateNormal];
        [_introBtn setTitleColor:gRGB(81, 45, 222) forState:UIControlStateNormal];
        [_introBtn addTarget:self action:@selector(toContinue) forControlEvents:UIControlEventTouchUpInside];
        _introBtn.titleLabel.font=[UIFont boldSystemFontOfSize:18];
    }
    return _introBtn;
}

- (UIButton *)cancelButton{
    if (!_cancelButton) {
        _cancelButton = [UIButton buttonWithType:UIButtonTypeCustom];
        _cancelButton.hidden = YES;
        [_cancelButton setImage:[UIImage imageNamed:@"ic_pay_close"] forState:UIControlStateNormal];
        [_cancelButton addTarget:self action:@selector(toBack) forControlEvents:UIControlEventTouchUpInside];
    }
    
    return  _cancelButton;
}
-(UIButton *)restoreBtn{
    if(!_restoreBtn){
        _restoreBtn = [UIButton buttonWithType:0];
        [_restoreBtn setTitleColor:[[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.7] forState:UIControlStateNormal];
        _restoreBtn.titleLabel.font = [UIFont fontWithName:@"Poppins-Medium" size:14];
        [_restoreBtn setTitle:STRING(@"IAP_Restore") forState:UIControlStateNormal];
        [_restoreBtn addTarget:self action:@selector(toRestore) forControlEvents:UIControlEventTouchUpInside];
    }
    return _restoreBtn;
}

-(void)loadData{
    self.dataArr=[NSMutableArray array];
    if (![DYFStore canMakePayments]) {
        [self showTipsMessage:@"Your device is not able or allowed to make payments!"];
        return;
    }
    [self showLoading:@"Loading..."];
    // 设置超时时间
    NSTimeInterval timeoutInterval = 20.0;

    // 创建一个调度组
    dispatch_group_t group = dispatch_group_create();

    // 进入调度组
    dispatch_group_enter(group);

    // 设置超时处理
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(timeoutInterval * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        // 如果请求还没有完成
        if (dispatch_group_wait(group, DISPATCH_TIME_NOW) != 0) {
            // 超时处理逻辑
            [self hideLoading];
            [self showTipsMessage:@"Request timed out. Please try again later."];
        }
    });

    // 发起请求
    NSArray *productIds = @[APP_product_id_week_trial];
    [DYFStore.defaultStore requestProductWithIdentifiers:productIds success:^(NSArray *products, NSArray *invalidIdentifiers) {
        // 离开调度组
        dispatch_group_leave(group);

        [self hideLoading];
        if (products.count > 0) {
            [self processData:products];
        } else if (products.count == 0 && invalidIdentifiers.count > 0) {
            // 请检查你设置的产品信息
            [self showTipsMessage:@"There are no products for sale!"];
        }
    } failure:^(NSError *error) {
        // 离开调度组
        dispatch_group_leave(group);

        [self hideLoading];
        NSString *value = error.userInfo[NSLocalizedDescriptionKey];
        NSString *msg = value ?: error.localizedDescription;
        // 这表明产品无法获取，因为报告了一个错误
        [self sendNotice:[NSString stringWithFormat:@"An error occurs, %zi, %@", error.code, msg]];
    }];
}

- (void)sendNotice:(NSString *)message
{
    [self showAlertWithTitle:NSLocalizedStringFromTable(@"Notification", nil, @"")
                     message:message
           cancelButtonTitle:nil
                      cancel:NULL
          confirmButtonTitle:NSLocalizedStringFromTable(@"I see!", nil, @"")
                     execute:^(UIAlertAction *action) {
        DYFStoreLog(@"Alert action title: %@", action.title);
    }];
}

- (void)processData:(NSArray *)products
{
    NSMutableArray *modelArray = [NSMutableArray arrayWithCapacity:0];
    for (SKProduct *product in products) {
        DYFStoreProduct *p = [[DYFStoreProduct alloc] init];
        p.identifier = product.productIdentifier;
        p.name = product.localizedTitle;
        p.price = [product.price stringValue];
        p.localePrice = [DYFStore.defaultStore localizedPriceOfProduct:product];
        p.localizedDescription = product.localizedDescription;
        [modelArray addObject:p];
    }

    _dataArr = modelArray;
    [self refreshView];
}

-(void)viewDidDisappear:(BOOL)animated{
        [super viewDidDisappear:animated];
        NSLog(@"%s",__func__);
        [DDIAPTool shareInstance].restoreCompleted = nil;
        [DDIAPTool shareInstance].validateReceipt = nil;
        [DDIAPTool shareInstance].productsRequest = nil;
        [DDIAPTool shareInstance].TransactionFailed = nil;
}

-(void)toContinue{
    if(_dataArr.count>0){
        DYFStoreProduct *product=self.dataArr[0];
        dispatch_async(dispatch_get_main_queue(), ^{
            [self.view makeToastActivity:CSToastPositionCenter];
        });
        [[XYStore defaultStore] addPayment:product.identifier
                                           success:^(SKPaymentTransaction *transaction)
                {
            [[DDIAPTool shareInstance] checkPurchaseStatus];
            [self.view makeToast:@"Purchase Success"];
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)), dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
                    dispatch_async(dispatch_get_main_queue(), ^{
                        //回调或者说是通知主线程刷新，
                        if(DDVipTool.isVip){
                            [[SKPaymentQueue defaultQueue] finishTransaction:transaction];
                            [self.view hideToastActivity];
                            [[DDAnalyzeTool shareInstance] track:@"Pro_plan_subscribe" properties:@{ @"plan": @"weekly trial"}];
                            [self toBack];
                        }else{
                            dispatch_async(dispatch_get_main_queue(), ^{
                                //回调或者说是通知主线程刷新，
                                [self.view hideToastActivity];
                                [self.view makeToast:@"Some Error,Try Again."];
                            });
                        }
                    });
            });
                NSLog(@"购买成功");
                } failure:^(SKPaymentTransaction *transaction, NSError *error) {
                    NSLog(@"购买失败,原因为=====%@",error.localizedDescription);
                    dispatch_async(dispatch_get_main_queue(), ^{
                        //回调或者说是通知主线程刷新，
                        [self.view hideToastActivity];
                        [self.view makeToast:@"Some Error,Try Again."];
                    });
                }];
    }
}

-(void)toBack{
    //DDVipTool.isVip = YES;
    [[ThinkingAnalyticsSDK sharedInstance] track:@"pro_plan_close"];
    AppDelegate *delegate = (AppDelegate *)[UIApplication sharedApplication].delegate;
    [delegate setNormalRootVC];
}

-(void)toRestore{
    
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.view makeToastActivity:CSToastPositionCenter];
    });

    __weak typeof(self) weakSelf = self;
    [[XYStore defaultStore] restoreTransactionsOnSuccess:^(NSArray *transactions) {
        [[DDIAPTool shareInstance] checkPurchaseStatus];

        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)), dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
            __strong typeof(self) strongSelf = weakSelf;
            if (!strongSelf) return;  // 如果self已经被释放，直接返回

            dispatch_async(dispatch_get_main_queue(), ^{
                if (DDVipTool.isVip) {
                    [[DDAnalyzeTool shareInstance] track:@"Pro_plan_subscribe" properties:@{ @"plan": @"Restore"}];
                    [strongSelf.view hideToastActivity];
                    [strongSelf.view makeToast:@"Restore Success"];
                    [strongSelf toBack];
                } else {
                    [strongSelf.view hideToastActivity];
                    [strongSelf.view makeToast:@"Restore Failed"];
                }
            });
        });

    } failure:^(NSError *error) {
        __strong typeof(self) strongSelf = weakSelf;
        if (!strongSelf) return;  // 如果self已经被释放，直接返回

        NSLog(@"restore error === %@", error);
        dispatch_async(dispatch_get_main_queue(), ^{
            [strongSelf.view hideToastActivity];
            [strongSelf.view makeToast:@"Some Error,Try Again."];
        });
    }];
}

-(void)refreshView{
    if(_dataArr.count>0){
        DYFStoreProduct *product=_dataArr[0];
        self.introTitleLab.text =[NSString stringWithFormat:@"By tap “Continue\" to repost without limits.\n\nTry 3 days for free, then %@/week.\nAuto-renewal. Cancel anytime.",product.localePrice];
    }
}

/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

@end
