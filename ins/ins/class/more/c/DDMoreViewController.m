//
//  DDMoreViewController.m
//  ins
//
//  Created by DaVinci on 2023/10/9.
//

#import "DDMoreViewController.h"
#import "DDMoreTableViewCell_Style0.h"
#import "DDMoreTableViewCell_Style1.h"
#import "DDMoreSectionView.h"

#import "DDHashTagsViewController.h"
#import "DDScheduleViewController.h"
#import "DDCaptionViewController.h"
#import <MessageUI/MessageUI.h>
#import <SafariServices/SafariServices.h>
#import "DDHowToRepostViewController.h"
#import "DDLangueViewController.h"
#import "DDMyAccountViewController.h"
@interface DDMoreViewController ()<UITableViewDataSource,UITableViewDelegate,MFMailComposeViewControllerDelegate>
@property(nonatomic, strong) UITableView *tableView;
@property(nonatomic, strong) NSArray *dataArray;
@end

@implementation DDMoreViewController
-(void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    [self.tableView reloadData];
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.navigationItem.title = STRING(@"More_More");
    [self initUI];
    [[DDBurialPoint shared] pageName:@"insios_more"];
}
-(void)initUI{
    [self.view addSubview:self.tableView];
}
-(UITableView *)tableView{
    if(!_tableView){
        _tableView =[[UITableView alloc] initWithFrame:CGRectMake(0,0, SCREENW, SCREENH-TabBar_Height-Navigation_Height) style:UITableViewStylePlain];
        _tableView.backgroundColor = [UIColor baseViewBackgroundColor];
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.delegate = self;
        _tableView.dataSource = self;

        [_tableView registerClass:[DDMoreTableViewCell_Style0 class] forCellReuseIdentifier:@"DDMoreTableViewCell_Style0"];
        [_tableView registerClass:[DDMoreTableViewCell_Style1 class] forCellReuseIdentifier:@"DDMoreTableViewCell_Style1"];
        
        
        if (@available(iOS 15.0, *)){
            _tableView.sectionHeaderTopPadding = 0;
        }
    }
    
    
    return _tableView;
}
-(NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    return 2;
}
-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    if(section == 0){
        return 1;
    }else{
        if([[NSUserDefaults standardUserDefaults] boolForKey:USER_INS_login]){
            return self.dataArray.count;
        }else{
            return self.dataArray.count-1;
        }
    }
   
}
-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    if(indexPath.section == 0){
        DDMoreTableViewCell_Style0 *cell = [tableView dequeueReusableCellWithIdentifier:@"DDMoreTableViewCell_Style0"];
        __weak typeof(self)weakself = self;
        cell.callBack = ^(NSString * _Nonnull title) {
            [weakself JumptopageWithTitle:title];
        };
        return cell;
    }else{
        DDMoreTableViewCell_Style1 *cell = [tableView dequeueReusableCellWithIdentifier:@"DDMoreTableViewCell_Style1"];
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
  
}
-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    if(indexPath.section == 0){
        return 110;
    }else{
        return 70;
    }
  
}

-(UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section{
    DDMoreSectionView *sectionView = [[DDMoreSectionView alloc] init];
    if(section == 0){
        sectionView.title_Label.text = STRING(@"More_More_Tools");
    }else{
        sectionView.title_Label.text = STRING(@"More_Settings");
    }
    return sectionView;
}
-(CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{
    return 40;
}
-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    if(indexPath.section == 1){
        NSDictionary *dict = self.dataArray[indexPath.row];
        NSString *title = dict[@"name"];
        if([title isEqualToString:STRING(@"Setting_Howtorepost")]){
            DDHowToRepostViewController *VC = [[DDHowToRepostViewController alloc] init];
            [self.navigationController pushViewController:VC animated:YES];
            return;
        }
        if([title isEqualToString:STRING(@"Setting_Rateus")]){
            NSURL *url = [NSURL URLWithString:@"itms-apps://itunes.apple.com/app/6462401460?action=write-review"];
            if([[UIApplication sharedApplication] canOpenURL:url]){
                [[UIApplication sharedApplication] openURL:url options:@{} completionHandler:nil];
            }
            return;
        }
        if([title isEqualToString:STRING(@"Setting_Contact")]){
            if ([MFMailComposeViewController canSendMail]) {
                MFMailComposeViewController *mailComposer = [[MFMailComposeViewController alloc] init];
                mailComposer.mailComposeDelegate = self;
                
                [mailComposer setSubject:@"Suggestion"];
                
                NSString *deviceInfo = [NSString stringWithFormat:@"Model: %@\nSystem Version: %@", [UIDevice currentDevice].model, [UIDevice currentDevice].systemVersion];
                
                NSString *emailBody = [NSString stringWithFormat:@"You can write your suggestion below\n\n\n\n\n\n%@", deviceInfo];
                [mailComposer setMessageBody:emailBody isHTML:NO];
                
                [mailComposer setToRecipients:@[@"seamobi-rel@hotmail.com"]];
                
                [self presentViewController:mailComposer animated:YES completion:nil];
            } else {
                NSURL *url = [NSURL URLWithString:@"itms-apps://itunes.apple.com/app/id1108187098"];
                if ([[UIApplication sharedApplication] canOpenURL:url]) {
                    [[UIApplication sharedApplication] openURL:url options:@{} completionHandler:nil];
                }
            }
        }
        if([title isEqualToString:STRING(@"Setting_Shareapp")]){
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
            return;
        }
        if([title isEqualToString:STRING(@"Setting_Language")]){
            DDLangueViewController *VC = [[DDLangueViewController alloc] init];
            [self.navigationController pushViewController:VC animated:YES];
            return;
        }
        if([title isEqualToString:STRING(@"Setting_PrivacyPolicy")]){
            NSURL *url = [NSURL URLWithString:@"https://www.seamobitech.com/about/repost_privacy.html"]; // 替换为您要打开的网页的URL
            SFSafariViewController *safariViewController = [[SFSafariViewController alloc] initWithURL:url];
            [self presentViewController:safariViewController animated:YES completion:nil];
            return;
        }
        if([title isEqualToString:STRING(@"Setting_TermsofService")]){
            NSURL *url = [NSURL URLWithString:@"https://www.seamobitech.com/about/repost_tos.html"]; // 替换为您要打开的网页的URL
            SFSafariViewController *safariViewController = [[SFSafariViewController alloc] initWithURL:url];
            [self presentViewController:safariViewController animated:YES completion:nil];
            return;
        }
        if([title isEqualToString:STRING(@"Menu_Accounts")]){
            DDMyAccountViewController *VC = [[DDMyAccountViewController alloc] init];
            [self.navigationController pushViewController:VC animated:YES];
            return;
        }
    }
}
/*
 data
 */
-(NSArray *)dataArray{
    if(!_dataArray){
        _dataArray = @[
            @{@"name":STRING(@"Setting_Howtorepost"),@"iv":@"How_to_repost"},
            @{@"name":STRING(@"Setting_Rateus"),@"iv":@"Rate_us"},
            @{@"name":STRING(@"Setting_Contact"),@"iv":@"Contact"},
            @{@"name":STRING(@"Setting_Shareapp"),@"iv":@"Share_app"},
            @{@"name":STRING(@"Setting_Language"),@"iv":@"Language"},
            @{@"name":STRING(@"Setting_PrivacyPolicy"),@"iv":@"PrivacyPolicy"},
            @{@"name":STRING(@"Setting_TermsofService"),@"iv":@"Terms"},
            @{@"name":STRING(@"Menu_Accounts"),@"iv":@"Accounts"},
        ];
    }
    return _dataArray;
}

-(void)JumptopageWithTitle:(NSString *)title{
    if([title isEqualToString:@"Hastags"]){
        DDHashTagsViewController *vc = [[DDHashTagsViewController alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if([title isEqualToString:@"Schedule"]){
        DDScheduleViewController *vc = [[DDScheduleViewController alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
     
        return;
    }
    if([title isEqualToString:@"AI caption"]){
        DDCaptionViewController *vc = [[DDCaptionViewController alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
     
        return;
    }
}
@end
