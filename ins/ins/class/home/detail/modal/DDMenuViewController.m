//
//  DDMenuViewController.m
//  ins
//
//  Created by DaVinci on 2023/8/3.
//

#import "DDMenuViewController.h"
#import "DDMenuTableViewCell.h"
#import "AppDelegate.h"
#import <MessageUI/MessageUI.h>
#import <SafariServices/SafariServices.h>
@interface DDMenuViewController ()<UITableViewDelegate,UITableViewDataSource,UIGestureRecognizerDelegate,MFMailComposeViewControllerDelegate,SFSafariViewControllerDelegate>
@property(nonatomic, strong) NSArray *dataArray;
@property(nonatomic, strong) UITableView *tableView;

@property(nonatomic, strong) UITapGestureRecognizer *tapBehindGesture;

@end

@implementation DDMenuViewController

- (void)viewDidLoad {
    [super viewDidLoad];
   
    self.tapBehindGesture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleTapBehind:)];
    [self.tapBehindGesture setNumberOfTapsRequired:1];
    [self.tapBehindGesture setCancelsTouchesInView:NO]; //So the user can still interact with controls in the modal view
    [self.tapBehindGesture setDelegate:self];
    [[DDKitTool getMainWindow] addGestureRecognizer:self.tapBehindGesture];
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
- (BOOL)gestureRecognizerShouldBegin:(UIGestureRecognizer *)gestureRecognizer {
    return YES;
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(UIGestureRecognizer *)otherGestureRecognizer {
    return YES;
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch {
    return YES;
}
-(void)viewWillLayoutSubviews{
    [super viewWillLayoutSubviews];
    if([[NSUserDefaults standardUserDefaults] boolForKey:USER_INS_login]){
        self.view.frame = CGRectMake(0,SCREENH-590-Navigation_Height-TabBar_Bottom, SCREENW, 590+TabBar_Bottom);
    }else{
        self.view.frame = CGRectMake(0,SCREENH-520-Navigation_Height-TabBar_Bottom, SCREENW, 520+TabBar_Bottom);
    }
   
    self.view.layer.cornerRadius = 25;
    self.view.layer.maskedCorners = kCALayerMaxXMinYCorner |kCALayerMinXMinYCorner ;
    self.view.backgroundColor = [UIColor colorWithHexString:@"#232323"];
    [self initUI];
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
    [self.view addSubview:self.tableView];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.view).offset(30);
        make.left.right.bottom.equalTo(self.view);
    }];
    
}
-(NSArray *)dataArray{
    if(!_dataArray){
        _dataArray = @[
//            @{@"name":@"Try all features for free",@"iv":@"Try_all_features_for_free"},
            @{@"name":STRING(@"Setting_Howtorepost"),@"iv":@"How_to_repost"},
//            @{@"name":@"Accounts",@"iv":@"Accounts"},
            @{@"name":STRING(@"Setting_Rateus"),@"iv":@"Rate_us"},
            @{@"name":STRING(@"Setting_Contact"),@"iv":@"Contact"},
            @{@"name":STRING(@"Setting_Shareapp"),@"iv":@"Share_app"},
            @{@"name":STRING(@"Setting_PrivacyPolicy"),@"iv":@"PrivacyPolicy"},
            @{@"name":STRING(@"Setting_TermsofService"),@"iv":@"Terms"},
            @{@"name":STRING(@"Setting_Language"),@"iv":@"Language"},
            @{@"name":STRING(@"Menu_Accounts"),@"iv":@"Accounts"},
//            @{@"name":@"Restore purchases",@"iv":@"Restore_purchases"},
        ];
    }
    return _dataArray;
}
-(UITableView *)tableView{
    if(!_tableView){
        if([[NSUserDefaults standardUserDefaults] boolForKey:USER_INS_login]){
            _tableView = [[UITableView alloc] initWithFrame:CGRectMake(0, 0, SCREENW, 560) style:UITableViewStylePlain];
        }else{
            _tableView = [[UITableView alloc] initWithFrame:CGRectMake(0, 0, SCREENW, 490) style:UITableViewStylePlain];
        }
        
        _tableView.backgroundColor = [UIColor colorWithHexString:@"#232323"];
        _tableView.showsVerticalScrollIndicator = NO;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.scrollEnabled = NO;
        [_tableView registerClass:[DDMenuTableViewCell class] forCellReuseIdentifier:@"DDMenuTableViewCell"];
    }
    return _tableView;
}
-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    if([[NSUserDefaults standardUserDefaults] boolForKey:USER_INS_login]){
        return self.dataArray.count;
    }else{
        return self.dataArray.count-1;
    }
   
}
-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    DDMenuTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"DDMenuTableViewCell" forIndexPath:indexPath];
    NSDictionary *dict = self.dataArray[indexPath.row];
    cell.title_Label.text = dict[@"name"];
    cell.icon_imageView.image = [UIImage imageNamed:dict[@"iv"]];
    if(indexPath.row == self.dataArray.count-1){
        cell.line.hidden = YES;
    }else{
        cell.line.hidden = NO;
    }
    return cell;
}

-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return 70;
}
-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    __weak typeof(self)weakself = self;
    switch (indexPath.row) {
//        case 0:{
//            [self dismissViewControllerAnimated:YES completion:^{
//                if (weakself.calBack) {
//                    weakself.calBack(indexPath.row);
//                }
//            }];
//        }
//            break;
        case 0:{
            [self dismissViewControllerAnimated:YES completion:^{
                if (weakself.calBack) {
                    weakself.calBack(indexPath.row);
                }
            }];
        }
            break;
        case 1:{
            NSURL *url = [NSURL URLWithString:@"itms-apps://itunes.apple.com/app/6462401460?action=write-review"];
            if([[UIApplication sharedApplication] canOpenURL:url]){
                [[UIApplication sharedApplication] openURL:url options:@{} completionHandler:nil];
            }
        }
            break;
        case 2:{
            if ([MFMailComposeViewController canSendMail]) {
                MFMailComposeViewController *mailComposer = [[MFMailComposeViewController alloc] init];
                mailComposer.mailComposeDelegate = self;
                
                [mailComposer setSubject:@"Suggestion"];
                
                NSString *deviceInfo = [NSString stringWithFormat:@"Model: %@\nSystem Version: %@", [UIDevice currentDevice].model, [UIDevice currentDevice].systemVersion];
                
                NSString *emailBody = [NSString stringWithFormat:@"You can write your suggestion below\n\n\n\n\n\n%@", deviceInfo];
                [mailComposer setMessageBody:emailBody isHTML:NO];
                
                [mailComposer setToRecipients:@[@"seamobi-rel@hotmail.com"]];
                
                [self presentViewController:mailComposer animated:YES completion:nil];
            }
        }
            break;

        case 3:{
            
//            NSString *textToShare = @"Check out this cool app!";
//            UIImage *imageToShare = [UIImage imageNamed:@"sharelogo"];
            NSURL *appURL = [NSURL URLWithString:@"https://itunes.apple.com/app/6462401460"];
            NSArray *activityItems = @[appURL];
            UIActivityViewController *activityVC = [[UIActivityViewController alloc]initWithActivityItems:activityItems applicationActivities:nil];
            [self presentViewController:activityVC animated:YES completion:^{
                
            }];
            // 分享之后的回调
            activityVC.completionWithItemsHandler = ^(UIActivityType  _Nullable activityType, BOOL completed, NSArray * _Nullable returnedItems, NSError * _Nullable activityError) {
                if (completed) {
                    
                } else  {
                    
                }
                
            };
        }
            break;
//        case 5:{
//            [[IAPShare sharedHelper].iap restoreProductsWithCompletion:^(SKPaymentQueue *payment, NSError *error) {
//            }];
//        }
//            break;
        case 4:{
                NSURL *url = [NSURL URLWithString:@"https://www.seamobitech.com/about/repost_privacy.html"]; // 替换为您要打开的网页的URL
                SFSafariViewController *safariViewController = [[SFSafariViewController alloc] initWithURL:url];
                safariViewController.delegate = self;
                [self presentViewController:safariViewController animated:YES completion:nil];
        }
            break;
        case 5:{
            NSURL *url = [NSURL URLWithString:@"https://www.seamobitech.com/about/repost_tos.html"]; // 替换为您要打开的网页的URL
            SFSafariViewController *safariViewController = [[SFSafariViewController alloc] initWithURL:url];
            safariViewController.delegate = self;
            [self presentViewController:safariViewController animated:YES completion:nil];
        }
            break;
        case 6:{
            [self dismissViewControllerAnimated:YES completion:^{
                if (weakself.calBack) {
                    weakself.calBack(indexPath.row);
                }
            }];
        }
            break;
        case 7:{
            [self dismissViewControllerAnimated:YES completion:^{
                if (weakself.calBack) {
                    weakself.calBack(indexPath.row);
                }
            }];
        }
            break;
        default:
            break;
    }
    
    
    
    
}

-(void)requestProduct{
//    __weak typeof(self)weakself = self;
    [MBProgressHUD showHUDAddedTo:self.view animated:YES];
    [[IAPShare sharedHelper].iap requestProductsWithCompletion:^(SKProductsRequest* request,SKProductsResponse* response)
       {
        [MBProgressHUD hideHUDForView:self.view animated:YES];
           if(response.products > 0 && response) {
               for (SKProduct* product in [IAPShare sharedHelper].iap.products) {
                   if ([product.productIdentifier isEqualToString:APP_product_id_week_trial]){
                       [[IAPShare sharedHelper].iap buyProduct:product
                                                  onCompletion:^(SKPaymentTransaction* trans){}];
                   }
               }
           }else{
               [JDStatusBarNotification showWithStatus:STRING(@"Toast_Errortryagain") dismissAfter:2.0 styleName:JDStatusBarStyleError];
           }
    }];
}

- (void)mailComposeController:(MFMailComposeViewController *)controller didFinishWithResult:(MFMailComposeResult)result error:(nullable NSError *)error{
    
    [controller dismissViewControllerAnimated:YES completion:nil];
}

- (void)safariViewControllerDidFinish:(SFSafariViewController *)controller {
    [controller dismissViewControllerAnimated:YES completion:nil];
}

@end
