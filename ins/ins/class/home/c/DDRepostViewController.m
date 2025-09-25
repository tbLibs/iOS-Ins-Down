//
//  DDRepostViewController.m
//  ins
//
//  Created by DaVinci on 2023/7/27.
//

#import "DDRepostViewController.h"
#import "DDRepostDetailViewController.h"

#import "DDRepostView_noData.h"
#import "DDRepostSectionView.h"
#import "DDRepostRefreshTableViewCell.h"
#import "DDRepostTableViewCell.h"
#import "DDRepostModel.h"

#import "DDNetWrongViewController.h"
#import "DDMenuViewController.h"


#import "DDRepostDetailModal.h"
#import "DDRepostDetaiMedialModel.h"


#import "DDHowToRepostViewController.h"

#import "DDRepostAnalyzeWrong.h"
#import "DDLangueViewController.h"

#import "DDWebViewInsLoginViewController.h"
#import "DDNavigationController.h"

#import <WebKit/WebKit.h>
#import <AVFoundation/AVFoundation.h>


#import <StoreKit/StoreKit.h>

#import "DDMyAccountViewController.h"



#import "DDINSServerAnalyzeTool.h"
#import "DDServerAnlyzeTool.h"
#import "DDWebViewInsLoginViewController.h"
#import "DDINSServerAnalyzeTool_Login.h"



typedef void(^DownloadCompletionBlock)(void);

@interface DDRepostViewController ()<UITableViewDelegate,UITableViewDataSource,WKNavigationDelegate,WKUIDelegate ,WKScriptMessageHandler>

@property(nonatomic, assign) BOOL isLoading;
@property(nonatomic, strong) DDRepostView_noData *noData_View;
@property(nonatomic, strong) UITableView *tableView;

@property(nonatomic, strong) NSMutableArray *activeArray;
@property(nonatomic, strong) NSMutableArray *repostedArray;


@property(nonatomic, copy) NSString *ins_url_string;

@property(nonatomic, strong) CABasicAnimation *refreshing_animation;


@property(nonatomic, strong) DDRepostRefreshTableViewCell *repostRefreshTableViewCell;

@property(nonatomic, strong) DDRepostAnalyzeWrong *wrong_View;

@property (nonatomic, copy) DownloadCompletionBlock completionBlock;

@property (nonatomic, assign) insLinkType inslinkType;



@property(nonatomic, copy) NSString *ins_url_trackType;

@property(nonatomic, strong) WKWebView *webView;


@property(nonatomic, strong) DDRepostModel *login_repostModel;


@property(nonatomic, assign) BOOL is_ins_login;


@property(nonatomic, assign) NSInteger recieveTimes;

/// banner广告
@property (nonatomic, strong) GADBannerView *bannerView;

@end

@implementation DDRepostViewController

-(void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    [[ThinkingAnalyticsSDK sharedInstance] track:@"home_first_show"];
    if(!self.isLoading){
        [self reloadDatamainView];
    }
}
-(void)reloadDatamainView{
    [self.activeArray removeAllObjects];
    [self.repostedArray removeAllObjects];
    NSArray *tempArray = [[DDDataBaseTool shareInstance] getAllActiveRepost];
    if(tempArray.count > 0){
        for (NSDictionary *dict in tempArray) {
            DDRepostModel *model = [DDRepostModel mj_objectWithKeyValues:dict];
            model.media_Array = [dict[@"media_Array"] copy];
            model.__typename = dict[@"typename"];
            [self.activeArray addObject:model];
        }
    }
    NSArray *tempRArray = [[DDDataBaseTool shareInstance] getAllRepostedRepost];
    if(tempRArray.count > 0){
        for (NSDictionary *dict in tempRArray) {
            DDRepostModel *model = [DDRepostModel mj_objectWithKeyValues:dict];
            model.media_Array = [dict[@"media_Array"] copy];
            model.__typename = dict[@"typename"];
            [self.repostedArray addObject:model];
        }
       
    }
    [self.tableView reloadData];
    [self refreshMainUI];
}
- (void)viewDidLoad {
    [super viewDidLoad];
    [[DDBurialPoint shared] pageName:@"insios_repost"];
    
    [self initNav];
    [self initData];
    [self initUI];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(pasteBoardNotifaction:) name:NOTIFACATIION_PASTEBOARD_STRING object:nil];
    // 订阅成功的通知
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(vipSuccess) name:USER_IAP_Success object:nil];
}

-(void)initNav{
    self.navigationItem.title = STRING(@"RepostVideo_RepostVideo");
//    [[JTNavigationLeftView shareManager] initWithTitle:nil andImage:[UIImage imageNamed:@"menu"] andNavi:self andSEL:@selector(goMenu)];
    [[JTNavigationRightView shareManager] initWithTitle:nil andImage:[UIImage imageNamed:@"ins"] andNavi:self andblock:^{
        [[DDBurialPoint shared] coreAction:@"ins_repost_toins"];
        if([[UIApplication sharedApplication] canOpenURL:[NSURL URLWithString:@"https://www.instagram.com"]]){
            [[UIApplication sharedApplication] openURL:[NSURL URLWithString:@"https://www.instagram.com"] options:@{} completionHandler:nil];
        }
    }];
}
-(void)goMenu{
    __weak typeof(self)weakself = self;
    DDMenuViewController *VC = [[DDMenuViewController alloc] init];
    VC.calBack = ^(NSInteger select_idx) {
        [weakself Didmenu:select_idx];
    };
    [self presentViewController:VC animated:YES completion:^{}];
    
}
-(void)Didmenu:(NSInteger)selectIdx{
    
   
    
    
    switch (selectIdx) {
       
      
        case 0:
        {
            DDHowToRepostViewController *VC = [[DDHowToRepostViewController alloc] init];
            [self.navigationController pushViewController:VC animated:YES];
        }
            break;
        case 6:
        {
            DDLangueViewController *VC = [[DDLangueViewController alloc] init];
            [self.navigationController pushViewController:VC animated:YES];
        }
            break;
        case 7:
        {
            DDMyAccountViewController *VC = [[DDMyAccountViewController alloc] init];
            [self.navigationController pushViewController:VC animated:YES];
        }
            break;
            
        default:
            break;
    }
}

-(void)initData{
    self.ins_url_trackType = @"other";
    self.login_repostModel = [[DDRepostModel alloc] init];
    self.is_ins_login = NO;
    self.recieveTimes = 0;
}

-(void)initUI{
    self.noData_View = [[DDRepostView_noData alloc] initWithFrame:CGRectMake(0, 0, SCREENW, SCREENH-Navigation_Height)];
    [self.view addSubview:self.noData_View];
    [self.view addSubview:self.tableView];
    [[DDKitTool getMainWindow] addSubview:self.wrong_View];
    [[DDKitTool getMainWindow] bringSubviewToFront:self.wrong_View];
    [self configBannerView:DDVipTool.isVip];
}

/// 订阅成功
- (void)vipSuccess {
    [self configBannerView:YES];
}

/// 添加广告
/// - Parameter isVip: 是否是vip
- (void)configBannerView: (BOOL)isVip {
    if (isVip) {
        if (self.bannerView != nil) {
            [self.bannerView removeFromSuperview];
            self.tableView.frame = CGRectMake(0, 0,SCREENW, SCREENH-Navigation_Height-TabBar_Height);
        }
    } else {
        self.bannerView = [[GADBannerView alloc] init];
        self.bannerView.backgroundColor = [UIColor colorWithHexString:@"#232323"];
        self.bannerView.adSize = GADCurrentOrientationAnchoredAdaptiveBannerAdSizeWithWidth(kScreenWidth);
        self.bannerView.adUnitID = ADBannerid;
        GADRequest *request = [GADRequest request];
        [self.bannerView loadRequest:request];
        
        [self.view addSubview:self.bannerView];
        [self.bannerView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.equalTo(self.view).offset(-TabBar_Height);
            make.centerX.equalTo(self.view);
            make.size.mas_equalTo(CGSizeMake(self.bannerView.adSize.size.width, self.bannerView.adSize.size.height));
        }];
        self.tableView.frame = CGRectMake(0, 0,SCREENW, SCREENH-Navigation_Height-TabBar_Height-(self.bannerView.adSize.size.height));
    }
}


-(void)refreshMainUI{
    if(self.activeArray.count > 0 || self.repostedArray.count >0){
        self.tableView.hidden = NO;
        self.noData_View.hidden = YES;
    }else{
        self.tableView.hidden = YES;
        self.noData_View.hidden = NO;
    }
}
#pragma --mark -- 解析
-(void)pasteBoardNotifaction:(NSNotification *)notifaction{
    NSString *string = notifaction.object;
    [[ThinkingAnalyticsSDK sharedInstance] track:@"ins_detect" properties:@{@"site": @"ins"}];
    __weak typeof(self)weakself = self;
    NSArray *insArray = [[DDDataBaseTool shareInstance] getAllRepostLink];
    if([insArray containsObject:string]){
        UIAlertController *AlertVC = [UIAlertController alertControllerWithTitle:STRING(@"Copy_insLink_pop_title") message:STRING(@"Copy_insLink_pop_content") preferredStyle:UIAlertControllerStyleAlert];
        [[ThinkingAnalyticsSDK sharedInstance] track:@"add_post_dialog"];
        UIAlertAction *sure = [UIAlertAction actionWithTitle:STRING(@"Copy_insLink_pop_YES") style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
            [weakself insUrlstarResolve:string];
            [[ThinkingAnalyticsSDK sharedInstance] track:@"add_post_dialog_yes"];
        }];
        UIAlertAction *cancel = [UIAlertAction actionWithTitle:STRING(@"Copy_insLink_pop_NO") style:UIAlertActionStyleDestructive handler:^(UIAlertAction * _Nonnull action) {
            [[ThinkingAnalyticsSDK sharedInstance] track:@"add_post_dialog_no"];
        }];
        [AlertVC addAction:sure];
        [AlertVC addAction:cancel];
        [self presentViewController:AlertVC animated:YES completion:^{

        }];
        return;
    }else{
        [self insUrlstarResolve:string];
    }
   
}
-(void)insUrlstarResolve:(NSString *)string{
    if(([[NSURL URLWithString:string].path containsString:@"/s/"] || [[NSURL URLWithString:string].path containsString:@"/stories/"])){
        self.inslinkType = insLinkType_story;
        self.ins_url_trackType = @"story";
    }else if(([[NSURL URLWithString:string].path containsString:@"/p/"] || [[NSURL URLWithString:string].path containsString:@"/post/"])){
        self.inslinkType = insLinkType_post;
        self.ins_url_trackType = @"post";
    }else if (([[NSURL URLWithString:string].path containsString:@"/r/"] || [[NSURL URLWithString:string].path containsString:@"/reel/"])){
        self.inslinkType = insLinkType_reel;
        self.ins_url_trackType = @"reel";
    }else{
        self.inslinkType = insLinkType_other;
        self.ins_url_trackType = @"other";
    }
    self.ins_url_string = string;
    if(self.activeArray.count > 0){
        DDRepostModel *model = self.activeArray.firstObject;
        if(model.isloading){
            [self.activeArray removeObject:model];
        }
    }
    DDRepostModel *model = [[DDRepostModel alloc] init];
    model.isloading = YES;
    model.tip = @"Processing";
    [self.activeArray insertObject:model atIndex:0];
    [self refreshMainUI];
    [self.tableView reloadData];
    self.isLoading  = YES;
    
    
    [[ThinkingAnalyticsSDK sharedInstance] track:@"ins_start_resolve" properties:@{ @"site": self.ins_url_trackType?:@"other"}];
    
    
    
    if([[NSURL URLWithString:string].path containsString:@"/s/"] || [[NSURL URLWithString:string].path containsString:@"/stories/"]){
        [self new_requestServer:string];
    }else{
        [self analyzePorReelURL:string];
    }
    
    
//    __weak typeof(self)weakself = self;
//    if([[NSUserDefaults standardUserDefaults] boolForKey:USER_INS_login]){
//        NSDate *startTime = [NSDate date];
//        [[DDAnalyzeTool shareInstance] track:@"ins_start_resolve_loginapi" properties:@{@"site": self.ins_url_trackType}];
//        [[DDINSServerAnalyzeTool_Login shareInstance] analyzeUrl:string loginNetAnalyzeRequest:^(BOOL success, DDRepostModel * _Nullable model) {
//            [[DDAnalyzeTool shareInstance] track:@"ins_resolve_time_loginapi" properties:@{@"timing": [NSString stringWithFormat:@"%ld",(long)(-[startTime timeIntervalSinceNow])]}];
//           if(success){
//               [[DDAnalyzeTool shareInstance] track:@"ins_resolve_success_loginapi" properties:@{@"site": self.ins_url_trackType}];
//               [weakself handleCommentModel:model url:string];
//           }else{
//               [[DDAnalyzeTool shareInstance] track:@"ins_resolve_fail_loginapi" properties:@{@"site": self.ins_url_trackType}];
//               [[DDAnalyzeTool shareInstance] track:@"ins_resolve_fail_loginapi" properties:@{@"islink": self.ins_url_string}];
//               [weakself loginAnalyzelinkUrl:string];
//           }
//        }];
//    } else {
//       
//    }
    
    
    
    
   
}

-(DDRepostAnalyzeWrong *)wrong_View{
    if(!_wrong_View){
        _wrong_View = [[DDRepostAnalyzeWrong alloc] initWithFrame:CGRectMake(20, -100, SCREENW-40, 100)];
    }
    
    return _wrong_View;
}
-(CABasicAnimation *)refreshing_animation{
    if(!_refreshing_animation){
        _refreshing_animation = [CABasicAnimation animationWithKeyPath:@"transform.rotation.z"];
        _refreshing_animation.fromValue = [NSNumber numberWithFloat:0.f];
        _refreshing_animation.toValue = [NSNumber numberWithFloat: M_PI *2];
        _refreshing_animation.duration = 2;
        _refreshing_animation.autoreverses = NO;
        _refreshing_animation.removedOnCompletion = NO;
        _refreshing_animation.fillMode = kCAFillModeForwards;
        _refreshing_animation.repeatCount = MAXFLOAT;
    }
    return _refreshing_animation;
}
-(NSMutableArray *)repostedArray{
    if(!_repostedArray){
        _repostedArray = [[NSMutableArray alloc] init];
    }
    return _repostedArray;
}

-(NSMutableArray *)activeArray{
    if(!_activeArray){
        _activeArray = [[NSMutableArray alloc] init];
    }
    return _activeArray;
}
-(UITableView *)tableView{
    if(!_tableView){
        _tableView = [[UITableView alloc] initWithFrame:CGRectMake(0, 0,SCREENW, SCREENH-Navigation_Height-TabBar_Height) style:UITableViewStylePlain];
        _tableView.backgroundColor = [UIColor baseViewBackgroundColor];
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.delegate = self;
        _tableView.dataSource = self;
        if (@available(iOS 15.0, *)){
            _tableView.sectionHeaderTopPadding = 0;
        } // Fallback on earlier versions
        [_tableView registerClass:[DDRepostTableViewCell class] forCellReuseIdentifier:@"DDRepostTableViewCell"];
        [_tableView registerClass:[DDRepostRefreshTableViewCell class] forCellReuseIdentifier:@"DDRepostRefreshTableViewCell"];
    }
    return _tableView;
}
-(NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{

    NSInteger i = 0;

    if(self.activeArray.count > 0){
            i++;
        }
    if(self.repostedArray.count > 0){
        i++;
    }
    return i;

}
-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    if(section == 0){
        if(self.activeArray.count > 0){
            return self.activeArray.count;
        }else{
            return self.repostedArray.count;
        }
    }else if (section == 1){
        return self.repostedArray.count;
    }
    return 0;
}
-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    if(indexPath.section == 0){
        if(self.activeArray.count > 0){
            if(indexPath.row < self.activeArray.count){
                DDRepostModel *model = self.activeArray[indexPath.row];
                if(model.isloading){
                    DDRepostRefreshTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"DDRepostRefreshTableViewCell" forIndexPath:indexPath];
                    cell.refresh_Label.text  = model.tip;
                    
                    if(self.isLoading){
                        [cell.refresh_imageView.layer addAnimation:self.refreshing_animation forKey:@"ProcessingAnimatiom"];
                        cell.refresh_imageView.hidden = NO;
                        cell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_refresh"];
                        cell.refresh_Label.text =  STRING(@"Processing");
                        cell.refresh_Label.textColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.4];
                    }else{
                        [cell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
                        cell.refresh_imageView.hidden = NO;
                        cell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
                        cell.refresh_Label.text = @"---";
                        cell.refresh_Label.textColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.4];
                    }
//                    if([model.tip isEqual:@"Processing"]){
////                        CABasicAnimation *animation = [CABasicAnimation animationWithKeyPath:@"transform.rotation.z"];
////                        //默认是顺时针效果，若将fromValue和toValue的值互换，则为逆时针效果
////                        animation.fromValue = [NSNumber numberWithFloat:0.f];
////                        animation.toValue = [NSNumber numberWithFloat: M_PI *2];
////                        animation.duration = 2;
////                        animation.autoreverses = NO;
////                        animation.removedOnCompletion = NO;
////                        animation.fillMode = kCAFillModeForwards;
////                        animation.repeatCount = MAXFLOAT;
//
//                    }
                    self.repostRefreshTableViewCell = cell;
                    __weak typeof(self)weakself = self;
                    [self.repostRefreshTableViewCell.refresh_Label sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
                        if([weakself.repostRefreshTableViewCell.refresh_Label.text isEqualToString:@"Error. Tap to retry"]){
                            [weakself retryRepostIns];
                        }
                    }];
                    [self.repostRefreshTableViewCell.refresh_imageView sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
                        if(!weakself.isLoading){
                            [weakself retryRepostIns];
                        }
                    }];
                    return cell;
                }else{
                    DDRepostTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"DDRepostTableViewCell" forIndexPath:indexPath];
                    [cell fillCell:model];
                    return cell;
                }
            }
        }else{
            if(self.repostedArray.count > 0){
                if(indexPath.row < self.repostedArray.count){
                    DDRepostModel *model = self.repostedArray[indexPath.row];
                    DDRepostTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"DDRepostTableViewCell" forIndexPath:indexPath];
                    [cell fillCell:model];
                    return cell;
                }
            }
        }
           
    }else if (indexPath.section == 1){
        if(indexPath.row < self.repostedArray.count){
            DDRepostModel *model = self.repostedArray[indexPath.row];
            DDRepostTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"DDRepostTableViewCell" forIndexPath:indexPath];
            [cell fillCell:model];
            return cell;
        }
    }
    DDRepostTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"DDRepostTableViewCell" forIndexPath:indexPath];
    return cell;
}
-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return 128;
}

-(UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section{
    DDRepostSectionView *sectionView = [[DDRepostSectionView alloc] initWithFrame:CGRectMake(0, 0, SCREENW, 50)];
    __weak typeof(self)weakself = self;
    [sectionView.clear_btn sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
        [[DDDataBaseTool shareInstance] clearAllRepostedRepost];
//        NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
//        NSString *documentsDirectory = [NSString stringWithFormat:@"%@",[paths objectAtIndex:0]];
//        NSString * documentsDirectoryRepostedFilePath = [documentsDirectory stringByAppendingPathComponent:@"repostedVideo"];//
//        [[DDCacheTool shareInstance] removeItemAtPath:documentsDirectoryRepostedFilePath error:nil];
        [MBProgressHUD showHUDAddedTo:weakself.view animated:YES];
        for (DDRepostModel *model in weakself.repostedArray) {
            [weakself removeFile:model];
        }
        [weakself.repostedArray removeAllObjects];
        [MBProgressHUD hideHUDForView:weakself.view animated:YES];
        [weakself.tableView reloadData];
        [weakself refreshMainUI];
    }];
    if(section  == 0){
        if(self.activeArray.count > 0){
            sectionView.title_label.text = STRING(@"RepostVideo_Active");
            sectionView.clear_btn.hidden = YES;
        }else{
            sectionView.title_label.text = STRING(@"RepostVideo_Reposted");
            sectionView.clear_btn.hidden = NO;
        }
        
    }else if (section == 1){
        sectionView.title_label.text = STRING(@"RepostVideo_Reposted");
        sectionView.clear_btn.hidden = NO;
    }
    
    return sectionView;
}
    
-(CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{
    return 50;
}

//insNET
#pragma mark --ins链接解析
-(void)analyzePorReelURL:(NSString *)url{
    [[DDAnalyzeTool shareInstance] track:@"ins_start_resolve_port" properties:@{@"site":self.ins_url_trackType}];
    __weak typeof(self)weakself = self;
    NSString *shortcode_String = @"";
    NSString *path = [NSURL URLWithString:url].path;
    NSArray *tempArray = [path componentsSeparatedByString:@"/"];
    
    if(tempArray.count > 2){
        shortcode_String = [NSString stringWithFormat:@"{\"shortcode\":\"%@\"}",tempArray[2]];
    }
    NSMutableDictionary *query  = [[NSMutableDictionary alloc] init];
    [query setObject:shortcode_String forKey:@"variables"];
    NSDictionary *dict = [[NSUserDefaults standardUserDefaults] objectForKey:UserDefaultNetParameter];
    if([dict.allKeys containsObject:@"query_hash"]){
        [query setObject:dict[@"query_hash"]?:@"" forKey:@"query_hash"];
    }

    NSDate *startTime = [NSDate date];
    AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
    if([dict.allKeys containsObject:@"req_timeout"]){
        manager.requestSerializer.timeoutInterval = [[NSString sui_stringFromObject:dict[@"req_timeout"]] integerValue]?:60;
    }
    // 创建谓词格式
       NSString *predicateFormat = @"SELF MATCHES %@";
       
       // 定义正则表达式模式
       NSString *tvPattern = @".*\\/tv\\/.*";
       NSString *reelPattern = @".*\\/reel\\/.*";
       
       // 创建谓词对象
       NSPredicate *tvPredicate = [NSPredicate predicateWithFormat:predicateFormat, tvPattern];
       NSPredicate *reelPredicate = [NSPredicate predicateWithFormat:predicateFormat, reelPattern];
       
    
    NSString *queryUrl = @"https://www.instagram.com/graphql/query";
       // 判断链接类型
       if ([tvPredicate evaluateWithObject:url] || [reelPredicate evaluateWithObject:url]) {
           queryUrl = @"https://www.instagram.com/graphql/query";
       }  else {
           queryUrl = @"https://www.instagram.com/graphql/query/embed/captioned";
       }
    
    
    [manager GET:queryUrl parameters:query headers:nil progress:^(NSProgress * _Nonnull downloadProgress) {
            
        } success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
            
            weakself.isLoading = NO;
            NSError *error;
            NSData *jsonData = [NSJSONSerialization dataWithJSONObject:responseObject options:kNilOptions error:&error];
              NSString *jsonString;
              if (!jsonData) {
                  [weakself.view makeToast:[NSString stringWithFormat:@"%@",error]];
              }else{
                  jsonString = [[NSString alloc]initWithData:jsonData encoding:NSUTF8StringEncoding];
              }
            
            NSDictionary *response_dict;
            NSDictionary *dict;
            if([responseObject isKindOfClass:[NSDictionary class]]){
                if([((NSDictionary *)responseObject).allKeys containsObject:@"data"]){
                    response_dict = responseObject[@"data"];
                }
            }
            if([response_dict isKindOfClass:[NSDictionary class]] && [response_dict.allKeys containsObject:@"shortcode_media"]){
                dict = responseObject[@"data"][@"shortcode_media"];
            }
  
            if(!dict || (dict == nil) || [dict isEqual:[NSNull null]]){
                
                [[DDAnalyzeTool shareInstance] track:@"ins_resolve_fail_port" properties:@{ @"site": self.ins_url_trackType}];
                [[DDAnalyzeTool shareInstance] server_track:@{ @"ins_url": url,@"type":self.ins_url_trackType,@"parse_client":@"ins",@"parse_result":@"0",@"consume_time":[NSString stringWithFormat:@"%ld",(long)(-[startTime timeIntervalSinceNow])],@"error_msg":[NSString stringWithFormat:@"%@",error.localizedDescription]?:@""}];
                
                
                weakself.isLoading = NO;
                DDNetWrongViewController *VC = [[DDNetWrongViewController alloc] init];
                DDRepostDetailModal *modal = [[DDRepostDetailModal alloc] initWithPresentedViewController:VC presentingViewController:weakself];
                VC.transitioningDelegate = modal;
                [weakself presentViewController:VC animated:YES completion:^{
                    if(weakself.repostRefreshTableViewCell){
                       [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
                        weakself.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
                        weakself.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
                        weakself.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
                        weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
                    }
                }];
                VC.callBack = ^{
                    [weakself retryRepostIns];
                };
                return;
            }
            [[DDAnalyzeTool shareInstance] track:@"ins_resolve_success" properties:@{ @"site": self.ins_url_trackType}];
            [[DDAnalyzeTool shareInstance] track:@"ins_resolve_success_port" properties:@{ @"site": self.ins_url_trackType}];
            [[DDAnalyzeTool shareInstance] server_track:@{ @"ins_url": url,@"type":self.ins_url_trackType,@"parse_client":@"ins",@"parse_result":@"1",@"consume_time":[NSString stringWithFormat:@"%ld",(long)(-[startTime timeIntervalSinceNow])],@"error_msg":[NSString stringWithFormat:@"%@",error.localizedDescription]?:@""}];

            NSString *tempText = @"";
            DDRepostModel *model = [DDRepostModel mj_objectWithKeyValues:dict];
            model.repostId = [NSString stringWithFormat:@"%@%ld",model.id,(long)[[NSDate date] timeIntervalSince1970]];
            NSArray *tempedges = dict[@"edge_media_to_caption"][@"edges"];
            if(tempedges.count > 0){
                NSDictionary *tempDict = tempedges.firstObject;
                tempText = [NSString stringWithFormat:@"%@",tempDict[@"node"][@"text"]];
            }
            model.contentText = tempText;
            if([tempText containsString:@"#"]){
                NSRange range = [tempText rangeOfString:@"#"];
                if(range.location > 0){
                    model.hasTags = [tempText substringFromIndex:range.location];
                }
                
            }else{
                model.hasTags = @"";
            }
            NSDictionary *edge_sidecar_to_children = dict[@"edge_sidecar_to_children"][@"edges"];
            model.media_Array = [edge_sidecar_to_children copy];
            
            [[DDAnalyzeTool shareInstance] track:@"ins_download_star" properties:@{ @"site": self.ins_url_trackType}];
            
            weakself.isLoading = NO;
            [weakself.activeArray removeObjectAtIndex:0];
            [weakself ReviewPopup];
            if([model.__typename isEqualToString:@"GraphSidecar"]){
                NSMutableArray *tempImages_array = [[NSMutableArray alloc] init];
                NSMutableArray *tempVideo_array = [[NSMutableArray alloc] init];
                for (NSDictionary *dict in  model.media_Array){
                    DDRepostDetaiMedialModel *model = [DDRepostDetaiMedialModel mj_objectWithKeyValues:dict[@"node"]];
                    if([model.__typename isEqualToString:@"GraphImage"]){
                        [tempImages_array addObject:[NSURL URLWithString:model.display_url]];
                    }else if ([model.__typename isEqualToString:@"GraphVideo"]){
                        [tempVideo_array addObject:model.video_url];
                    }
                }
                
                if(tempVideo_array.count > 0){
                    [self downloadVideos:tempVideo_array WithURL:url completion:^{
                        [[SDWebImagePrefetcher sharedImagePrefetcher] prefetchURLs:tempImages_array progress:^(NSUInteger noOfFinishedUrls, NSUInteger noOfTotalUrls) {
                          
                            } completed:^(NSUInteger noOfFinishedUrls, NSUInteger noOfSkippedUrls) {
                                dispatch_async(dispatch_get_main_queue(), ^{
                                    if(noOfSkippedUrls == 0){
                                        [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:dict[@"owner"] contentText:model.contentText editContentText:model.contentText display_resources:dict[@"display_resources"] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId             display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                                        [weakself.activeArray insertObject:model atIndex:0];
                                        [weakself.tableView reloadData];
                                        [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": self.ins_url_trackType}];
                                        DDUserDeafultTool.analyzeSuccessTimes++;
                                    }else{
                                        [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": self.ins_url_trackType}];
                                        [weakself anylazeError];
                                    }
                                });
                              }];
                    }];
                }else{
                    [[SDWebImagePrefetcher sharedImagePrefetcher] prefetchURLs:tempImages_array progress:^(NSUInteger noOfFinishedUrls, NSUInteger noOfTotalUrls) {
                      
                        } completed:^(NSUInteger noOfFinishedUrls, NSUInteger noOfSkippedUrls) {
                            dispatch_async(dispatch_get_main_queue(), ^{
                              
                                if(noOfSkippedUrls == 0){
                                    [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:dict[@"owner"] contentText:model.contentText editContentText:model.contentText display_resources:dict[@"display_resources"] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                                    [weakself.activeArray insertObject:model atIndex:0];
                                    [weakself.tableView reloadData];
                                    [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": self.ins_url_trackType}];
                                    DDUserDeafultTool.analyzeSuccessTimes++;
                                }else{
                                    [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": self.ins_url_trackType}];
                                    [weakself anylazeError];
                                }
                            });
                                          
                          }];
                }
            }else if ([model.__typename isEqualToString:@"GraphImage"]){
                        [[SDWebImageDownloader sharedDownloader] downloadImageWithURL:[NSURL URLWithString:model.display_url] options:0 progress:^(NSInteger receivedSize, NSInteger expectedSize, NSURL * _Nullable targetURL) {
    
                        } completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error, BOOL finished) {

                           
                                if(error){
                                    [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": self.ins_url_trackType}];
                                    [weakself anylazeError];
                                }else{
                                    dispatch_async(dispatch_get_main_queue(), ^{
                                        [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:dict[@"owner"] contentText:model.contentText editContentText:model.contentText display_resources:dict[@"display_resources"] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                                        [weakself.activeArray insertObject:model atIndex:0];
                                        [weakself.tableView reloadData];
                                    });
                                    [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": self.ins_url_trackType}];
                                    DDUserDeafultTool.analyzeSuccessTimes++;
                                    [[SDImageCache sharedImageCache]  storeImage:image forKey:model.display_url toDisk:YES completion:^{
                                        
                                      }];
                                    
                                }
                        }];
                
            }else if ([model.__typename isEqualToString:@"GraphVideo"]){
                NSString *fullPath = [[DDCacheTool shareInstance] fullPath:model.video_url];
                
                NSFileManager *fileManager = [NSFileManager defaultManager];
                BOOL isDir = NO;
                // fileExistsAtPath 判断一个文件或目录是否有效，isDirectory判断是否一个目录
                BOOL existed = [fileManager fileExistsAtPath:fullPath isDirectory:&isDir];
                
                if(existed){
                    [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": self.ins_url_trackType}];
                    DDUserDeafultTool.analyzeSuccessTimes++;
                    [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:dict[@"owner"] contentText:model.contentText editContentText:model.contentText display_resources:dict[@"display_resources"] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                    [weakself.activeArray insertObject:model atIndex:0];
                    [weakself.tableView reloadData];
                    return;
                }else{
                    AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
                    NSURL *urlNew = [NSURL URLWithString:model.video_url];
                    NSURLRequest *request = [NSURLRequest requestWithURL:urlNew];
                    NSURLSessionDownloadTask *task =[manager downloadTaskWithRequest:request progress:^(NSProgress * _Nonnull downloadProgress) {
                        
                     } destination:^NSURL * _Nonnull(NSURL * _Nonnull targetPath, NSURLResponse * _Nonnull response) {
                      
                         return [NSURL fileURLWithPath:fullPath];
                  } completionHandler:^(NSURLResponse * _Nonnull response, NSURL * _Nullable filePath, NSError * _Nullable error) {
                    
                      if(!error){
                          dispatch_async(dispatch_get_main_queue(), ^{
                              [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:dict[@"owner"] contentText:model.contentText editContentText:model.contentText display_resources:dict[@"display_resources"] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                              [weakself.activeArray insertObject:model atIndex:0];
                              [weakself.tableView reloadData];
                          });
                          [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": self.ins_url_trackType}];
                          DDUserDeafultTool.analyzeSuccessTimes++;
                      }else{
                          [weakself anylazeError];
                          [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": @"other"}];
                         
                      }
                  }];
                    [task resume];
                }
            }

            
        } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
            [[DDAnalyzeTool shareInstance] track:@"ins_resolve_fail_port" properties:@{ @"site": self.ins_url_trackType}];
            [[DDAnalyzeTool shareInstance] server_track:@{ @"ins_url": url,@"type":self.ins_url_trackType,@"parse_client":@"ins",@"parse_result":@"0",@"consume_time":[NSString stringWithFormat:@"%ld",(long)(-[startTime timeIntervalSinceNow])],@"error_msg":[NSString stringWithFormat:@"%@",error.localizedDescription]?:@""}];
            [weakself new_requestServer:url];
        }];
}



//request story
//-(void)requestStoryServer:(NSString *)URL{
//    __weak typeof(self)weakself = self;
//
//    AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
//    manager.responseSerializer = [AFHTTPResponseSerializer  serializer];
//    NSDictionary *dict = [[NSUserDefaults standardUserDefaults] objectForKey:UserDefaultNetParameter];
//    if([dict.allKeys containsObject:@"req_timeout"]){
//        manager.requestSerializer.timeoutInterval = [[NSString sui_stringFromObject:dict[@"req_timeout"]] integerValue]?:60;
//    }
//    manager.responseSerializer.acceptableContentTypes  = [NSSet setWithObjects:@"text/html",@"application/json", @"text/json" ,@"text/javascript", nil];
//    NSMutableDictionary *paramters = [[NSMutableDictionary alloc] init];
//    [paramters setObject:URL forKey:@"url"];
//    [self addCommentWith:paramters];
//
//    NSString *parametersString = [self URLString:paramters];
//    NSString *encodeString =  [ASDESTools encodeDesCBCWithString:parametersString];
//    NSDictionary *encoodeParameters = [[NSDictionary alloc] initWithObjectsAndKeys:encodeString,@"v",nil];
//        [manager GET:@"https://ins.freeapptools.com/ins.php" parameters:encoodeParameters headers:nil progress:^(NSProgress * _Nonnull downloadProgress) {
//
//        } success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
//                    dispatch_async(dispatch_get_main_queue(), ^{
//
//                        NSString *des_string = [[NSString alloc] initWithData:responseObject encoding:NSUTF8StringEncoding];
//                        NSString *json_string= [ASDESTools decodeDesCBCWithString:des_string];
//                        NSDictionary *tempDict = [json_string mj_JSONObject];
//
//
//
//                        if([tempDict.allKeys containsObject:@"err_code"]){
//                            if([[NSString sui_stringFromObject:tempDict[@"err_code"]] integerValue] != 0){
//                                weakself.isLoading = NO;
//                                [UIView animateWithDuration:1.0 animations:^{
//                                    weakself.wrong_View.frame = CGRectMake(20, StatusBar_Height, SCREENW-40, 100);
//                                } completion:^(BOOL finished) {
//                                    dispatch_async(dispatch_get_main_queue(), ^{
//                                        if(weakself.repostRefreshTableViewCell){
//                                            [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
//                                            weakself.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
//                                            weakself.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
//                                            weakself.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
//                                            weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
//
//                                        }
//                                    });
//                                  dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
//                                        [UIView animateWithDuration:1.0 animations:^{
//                                            weakself.wrong_View.frame = CGRectMake(20, -100, SCREENW-40, 100);
//                                                        } completion:^(BOOL finished) {}];
//                                                });
//
//                                }];
//
////                                weakself.isLoading = NO;
////                                DDNetWrongViewController *VC = [[DDNetWrongViewController alloc] init];
////                                DDRepostDetailModal *modal = [[DDRepostDetailModal alloc] initWithPresentedViewController:VC presentingViewController:weakself];
////                                VC.transitioningDelegate = modal;
////                                [weakself presentViewController:VC animated:YES completion:^{
////                                    if(weakself.repostRefreshTableViewCell){
////                                        [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
////                                        weakself.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
////                                        weakself.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
////                                        weakself.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
////                                        weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
////                                    }
////                                }];
////                                VC.callBack = ^{
////                                    [weakself retryRepostIns];
////                                };
//
//                                return;
//                            }
//                        }
//
//                        if(!tempDict[@"data"]){
//                            weakself.isLoading = NO;
//                            [UIView animateWithDuration:1.0 animations:^{
//                                weakself.wrong_View.frame = CGRectMake(20, StatusBar_Height, SCREENW-40, 100);
//                            } completion:^(BOOL finished) {
//                                dispatch_async(dispatch_get_main_queue(), ^{
//                                    if(weakself.repostRefreshTableViewCell){
//                                        [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
//                                        weakself.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
//                                        weakself.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
//                                        weakself.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
//                                        weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
//
//                                    }
//                                });
//                              dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
//                                    [UIView animateWithDuration:1.0 animations:^{
//                                        weakself.wrong_View.frame = CGRectMake(20, -100, SCREENW-40, 100);
//                                                    } completion:^(BOOL finished) {}];
//                                            });
//
//                            }];
////                            DDNetWrongViewController *VC = [[DDNetWrongViewController alloc] init];
////                            DDRepostDetailModal *modal = [[DDRepostDetailModal alloc] initWithPresentedViewController:VC presentingViewController:weakself];
////                            VC.transitioningDelegate = modal;
////                            [weakself presentViewController:VC animated:YES completion:^{
////                                if(weakself.repostRefreshTableViewCell){
////                                   [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
////                                    weakself.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
////                                    weakself.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
////                                    weakself.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
////                                    weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
////                                }
////                            }];
////                            VC.callBack = ^{
////                                [weakself retryRepostIns];
////                            };
//                            return;
//                        }
//                        weakself.isLoading = NO;
//                        [weakself.activeArray removeObjectAtIndex:0];
//                        NSDictionary *dict = tempDict[@"data"];
//                        DDRepostModel *model = [DDRepostModel mj_objectWithKeyValues:dict];
//                        model.repostId = [NSString stringWithFormat:@"%@%ld",model.author,(long)[[NSDate date] timeIntervalSince1970]];
//                        model.__typename = model.type;
//                        model.contentText = model.title;
//                        NSDictionary *ower = @{@"username":model.author,@"profile_pic_url":model.author_imageurl};
//                        model.owner = [DDRepostownerModel mj_objectWithKeyValues:ower];
//                        model.repostStuate = 1;
//                        NSArray *dispaly_resources = [[NSArray alloc] init];
//                        NSArray *tempArray = [[NSArray alloc] init];
//                        for (int i = 0; i< model.media_list.count;i++) {
//
//                            NSDictionary *dict = model.media_list[i];
//                            dispaly_resources = @[[DDRepostdisplayRecourceModel mj_objectWithKeyValues:@{@"src":dict[@"thumbnail_url"]}]];
//                            model.display_resources = dispaly_resources;
//                            tempArray = [[NSArray alloc] initWithObjects:[NSDictionary dictionaryWithObjectsAndKeys:dict[@"thumbnail_url"],@"src", nil], nil];
//
//
//                            if([dict[@"media_type"] isEqualToString:@"video"]){
//                                NSString *fullPath = [[DDCacheTool shareInstance] fullPath:dict[@"media_url"]];
//
//                                NSFileManager *fileManager = [NSFileManager defaultManager];
//                                BOOL isDir = NO;
//                                // fileExistsAtPath 判断一个文件或目录是否有效，isDirectory判断是否一个目录
//                                BOOL existed = [fileManager fileExistsAtPath:fullPath isDirectory:&isDir];
//
//                                if(existed){
//                                    [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list];
//                                    [weakself.activeArray insertObject:model atIndex:0];
//                                    [weakself.tableView reloadData];
//                                    return;
//                                }else{
//                                    AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
//                                    NSURL *urlNew = [NSURL URLWithString:dict[@"media_url"]];
//                                    NSURLRequest *request = [NSURLRequest requestWithURL:urlNew];
//                                    NSURLSessionDownloadTask *task =[manager downloadTaskWithRequest:request progress:^(NSProgress * _Nonnull downloadProgress) {
//
//                                     } destination:^NSURL * _Nonnull(NSURL * _Nonnull targetPath, NSURLResponse * _Nonnull response) {
//
//                                         return [NSURL fileURLWithPath:fullPath];
//                                  } completionHandler:^(NSURLResponse * _Nonnull response, NSURL * _Nullable filePath, NSError * _Nullable error) {
//                                      if(!error){
//
//                                          if(i == model.media_list.count - 1){
//                                              dispatch_async(dispatch_get_main_queue(), ^{
//                                                  [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list];
//                                                  [weakself.activeArray insertObject:model atIndex:0];
//                                                  [weakself.tableView reloadData];
//                                              });
//                                          }
//
//                                      }
//                                  }];
//                                    [task resume];
//                                }
//                            }else if ([dict[@"media_type"] isEqualToString:@"photo"]){
//                                [[SDWebImageDownloader sharedDownloader] downloadImageWithURL:[NSURL URLWithString:dict[@"media_url"]] options:0 progress:^(NSInteger receivedSize, NSInteger expectedSize, NSURL * _Nullable targetURL) {
//
//                                } completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error, BOOL finished) {
//                                    if(finished){
//                                        [[SDImageCache sharedImageCache] storeImage:image forKey:dict[@"media_url"] toDisk:YES completion:^{
//
//                                            if(i == model.media_list.count - 1){
//                                                dispatch_async(dispatch_get_main_queue(), ^{
//                                                    [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list];
//                                                    [weakself.activeArray insertObject:model atIndex:0];
//                                                    [weakself.tableView reloadData];
//                                                });
//                                            }
//                                        }];
//                                    }
//                                  }];
//                               }
//                        }
////                        [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list];
////                        [weakself.activeArray insertObject:model atIndex:0];
////                        [weakself.tableView reloadData];
//                    });
//                } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
//                    dispatch_async(dispatch_get_main_queue(), ^{
//                        weakself.isLoading = NO;
//
//                        DDNetWrongViewController *VC = [[DDNetWrongViewController alloc] init];
//                        DDRepostDetailModal *modal = [[DDRepostDetailModal alloc] initWithPresentedViewController:VC presentingViewController:weakself];
//
//                        VC.transitioningDelegate = modal;
//                        [weakself presentViewController:VC animated:YES completion:^{
//                            if(weakself.repostRefreshTableViewCell){
//                                [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
//                                weakself.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
//                                weakself.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
//                                weakself.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
//                                weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
//                            }
//                        }];
//                        VC.callBack = ^{
//                            [weakself retryRepostIns];
//                        };
//                    });
//                }];
//
//
//}
//post reel
//-(void)requestServer:(NSString *)URL{
//
//
//    __weak typeof(self)weakself = self;
//    AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
//    manager.responseSerializer = [AFHTTPResponseSerializer  serializer];
//    NSDictionary *dict = [[NSUserDefaults standardUserDefaults] objectForKey:UserDefaultNetParameter];
//    if([dict.allKeys containsObject:@"req_timeout"]){
//        manager.requestSerializer.timeoutInterval = [[NSString sui_stringFromObject:dict[@"req_timeout"]] integerValue]?:60;
//    }
//    manager.responseSerializer.acceptableContentTypes  = [NSSet setWithObjects:@"text/html",@"application/json", @"text/json" ,@"text/javascript", nil];
//    NSMutableDictionary *paramters = [[NSMutableDictionary alloc] init];
//    [paramters setObject:URL forKey:@"url"];
//    [self addCommentWith:paramters];
//
//    NSString *parametersString = [self URLString:paramters];
//    NSString *encodeString =  [ASDESTools encodeDesCBCWithString:parametersString];
//    NSDictionary *encoodeParameters = [[NSDictionary alloc] initWithObjectsAndKeys:encodeString,@"v",nil];
//
//    [manager GET:@"https://ins.freeapptools.com/ins.php" parameters:encoodeParameters headers:nil progress:^(NSProgress * _Nonnull downloadProgress) {
//
//        } success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
//            dispatch_async(dispatch_get_main_queue(), ^{
//
//                NSString *des_string = [[NSString alloc] initWithData:responseObject encoding:NSUTF8StringEncoding];
//                NSString *json_string= [ASDESTools decodeDesCBCWithString:des_string];
//
//                NSDictionary *tempDict = [json_string mj_JSONObject];
//
//                if([tempDict.allKeys containsObject:@"err_code"]){
//                    if([[NSString sui_stringFromObject:tempDict[@"err_code"]] integerValue] != 0){
//                        weakself.isLoading = NO;
//                        [UIView animateWithDuration:1.0 animations:^{
//                            weakself.wrong_View.frame = CGRectMake(20, StatusBar_Height, SCREENW-40, 100);
//                        } completion:^(BOOL finished) {
//                            dispatch_async(dispatch_get_main_queue(), ^{
//                                if(weakself.repostRefreshTableViewCell){
//                                    [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
//                                    weakself.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
//                                    weakself.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
//                                    weakself.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
//                                    weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
//
//                                }
//                            });
//                          dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
//                                [UIView animateWithDuration:1.0 animations:^{
//                                    weakself.wrong_View.frame = CGRectMake(20, -100, SCREENW-40, 100);
//                                                } completion:^(BOOL finished) {}];
//                                        });
//
//                        }];
////                        DDNetWrongViewController *VC = [[DDNetWrongViewController alloc] init];
////                        DDRepostDetailModal *modal = [[DDRepostDetailModal alloc] initWithPresentedViewController:VC presentingViewController:weakself];
////                        VC.transitioningDelegate = modal;
////                        [weakself presentViewController:VC animated:YES completion:^{
////                            if(weakself.repostRefreshTableViewCell){
////                               [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
////                                weakself.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
////                                weakself.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
////                                weakself.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
////                                weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
////                            }
////                        }];
////                        VC.callBack = ^{
////                            [weakself retryRepostIns];
////                        };
//                        return;
//                    }
//                }
//                if((!tempDict[@"data"]) || (!tempDict[@"data"][@"shortcode_media"])){
//                    weakself.isLoading = NO;
//                    [UIView animateWithDuration:1.0 animations:^{
//                        weakself.wrong_View.frame = CGRectMake(20, StatusBar_Height, SCREENW-40, 100);
//                    } completion:^(BOOL finished) {
//                        dispatch_async(dispatch_get_main_queue(), ^{
//                            if(weakself.repostRefreshTableViewCell){
//                                [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
//                                weakself.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
//                                weakself.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
//                                weakself.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
//                                weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
//
//                            }
//                        });
//                      dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
//                            [UIView animateWithDuration:1.0 animations:^{
//                                weakself.wrong_View.frame = CGRectMake(20, -100, SCREENW-40, 100);
//                                            } completion:^(BOOL finished) {}];
//                                    });
//
//                    }];
////                    DDNetWrongViewController *VC = [[DDNetWrongViewController alloc] init];
////                    DDRepostDetailModal *modal = [[DDRepostDetailModal alloc] initWithPresentedViewController:VC presentingViewController:weakself];
////                    VC.transitioningDelegate = modal;
////                    [weakself presentViewController:VC animated:YES completion:^{
////                        if(weakself.repostRefreshTableViewCell){
////                           [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
////                            weakself.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
////                            weakself.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
////                            weakself.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
////                            weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
////                        }
////                    }];
////                    VC.callBack = ^{
////                        [weakself retryRepostIns];
////                    };
//                    return;
//                }
//                weakself.isLoading = NO;
//                [weakself.activeArray removeObjectAtIndex:0];
//                NSString *tempText = @"";
//                NSDictionary *dict = tempDict[@"data"][@"shortcode_media"];
//                DDRepostModel *model = [DDRepostModel mj_objectWithKeyValues:dict];
//                model.repostId = [NSString stringWithFormat:@"%@%ld",model.id,(long)[[NSDate date] timeIntervalSince1970]];
//                NSArray *tempedges = dict[@"edge_media_to_caption"][@"edges"];
//                if(tempedges.count > 0){
//                    NSDictionary *tempDict = tempedges.firstObject;
//                    tempText = [NSString stringWithFormat:@"%@",tempDict[@"node"][@"text"]];
//                }
//                model.contentText = tempText;
//                if([tempText containsString:@"#"]){
//                    NSRange range = [tempText rangeOfString:@"#"];
//                    if(range.location > 0){
////                        model.contentText = [tempText substringToIndex:range.location-1];
//                        model.hasTags = [tempText substringFromIndex:range.location];
//                    }
//
//                }else{
//                    model.hasTags = @"";
//                }
//                NSDictionary *edge_sidecar_to_children = dict[@"edge_sidecar_to_children"][@"edges"];
//                model.media_Array = [edge_sidecar_to_children copy];
//
//                if([model.__typename isEqualToString:@"GraphSidecar"]){
////                    weakself.repostRefreshTableViewCell.refresh_imageView.hidden = YES;
////                    [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
////                    weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#3797EF"];
////                    weakself.repostRefreshTableViewCell.refresh_Label.text = @"0%";
//                    NSMutableArray *tempImages_array = [[NSMutableArray alloc] init];
//
//                    for (NSDictionary *dict in  model.media_Array){
//                        DDRepostDetaiMedialModel *model = [DDRepostDetaiMedialModel mj_objectWithKeyValues:dict[@"node"]];
//                        [tempImages_array addObject:[NSURL URLWithString:model.display_url]];
//                    }
//
//
//                    [[SDWebImagePrefetcher sharedImagePrefetcher] prefetchURLs:tempImages_array progress:^(NSUInteger noOfFinishedUrls, NSUInteger noOfTotalUrls) {
////                        dispatch_async(dispatch_get_main_queue(), ^{
////                            weakself.repostRefreshTableViewCell.refresh_Label.text = [NSString stringWithFormat:@"%ld%%",(noOfFinishedUrls/noOfTotalUrls)*100];
////                        });
//
//                        } completed:^(NSUInteger noOfFinishedUrls, NSUInteger noOfSkippedUrls) {
//                            dispatch_async(dispatch_get_main_queue(), ^{
//                                [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:dict[@"owner"] contentText:model.contentText editContentText:model.contentText display_resources:dict[@"display_resources"] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list];
//
//                                [weakself.activeArray insertObject:model atIndex:0];
//                                [weakself.tableView reloadData];
//                            });
//
//                          }];
//                }else if ([model.__typename isEqualToString:@"GraphImage"]){
////                    weakself.repostRefreshTableViewCell.refresh_imageView.hidden = YES;
////                    [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
////                    weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#3797EF"];
////                    weakself.repostRefreshTableViewCell.refresh_Label.text = @"0%";
//                            [[SDWebImageDownloader sharedDownloader] downloadImageWithURL:[NSURL URLWithString:model.display_url] options:0 progress:^(NSInteger receivedSize, NSInteger expectedSize, NSURL * _Nullable targetURL) {
//
////                                dispatch_async(dispatch_get_main_queue(), ^{
////                                    weakself.repostRefreshTableViewCell.refresh_Label.text = [NSString stringWithFormat:@"%ld%%",(receivedSize/expectedSize)*100];
////                                });
//
//
//                            } completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error, BOOL finished) {
//                                if(finished){
//              //存储
//                                  [[SDImageCache sharedImageCache]  storeImage:image forKey:model.display_url toDisk:YES completion:^{
//                                      dispatch_async(dispatch_get_main_queue(), ^{
//                                          [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:dict[@"owner"] contentText:model.contentText editContentText:model.contentText display_resources:dict[@"display_resources"] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list];
//                                          [weakself.activeArray insertObject:model atIndex:0];
//                                          [weakself.tableView reloadData];
//                                      });
//
//
//                                    }];
//
//                                }
//                            }];
//
//                }else if ([model.__typename isEqualToString:@"GraphVideo"]){
//                    NSString *fullPath = [[DDCacheTool shareInstance] fullPath:model.video_url];
//
//                    NSFileManager *fileManager = [NSFileManager defaultManager];
//                    BOOL isDir = NO;
//                    // fileExistsAtPath 判断一个文件或目录是否有效，isDirectory判断是否一个目录
//                    BOOL existed = [fileManager fileExistsAtPath:fullPath isDirectory:&isDir];
//
//                    if(existed){
//                        [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:dict[@"owner"] contentText:model.contentText editContentText:model.contentText display_resources:dict[@"display_resources"] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list];
//                        [weakself.activeArray insertObject:model atIndex:0];
//                        [weakself.tableView reloadData];
//                        return;
//                    }else{
//                        AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
//                        NSURL *urlNew = [NSURL URLWithString:model.video_url];
//                        NSURLRequest *request = [NSURLRequest requestWithURL:urlNew];
//                        NSURLSessionDownloadTask *task =[manager downloadTaskWithRequest:request progress:^(NSProgress * _Nonnull downloadProgress) {
//
//                         } destination:^NSURL * _Nonnull(NSURL * _Nonnull targetPath, NSURLResponse * _Nonnull response) {
//
//                             return [NSURL fileURLWithPath:fullPath];
//                      } completionHandler:^(NSURLResponse * _Nonnull response, NSURL * _Nullable filePath, NSError * _Nullable error) {
//                          if(!error){
//                              dispatch_async(dispatch_get_main_queue(), ^{
//                                  [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:dict[@"owner"] contentText:model.contentText editContentText:model.contentText display_resources:dict[@"display_resources"] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list];
//                                  [weakself.activeArray insertObject:model atIndex:0];
//                                  [weakself.tableView reloadData];
//                              });
//                          }
//                      }];
//                        [task resume];
//                    }
//                }
//
//
//            });
//
//        } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error){
//            dispatch_async(dispatch_get_main_queue(), ^{
//                weakself.isLoading = NO;
//                DDNetWrongViewController *VC = [[DDNetWrongViewController alloc] init];
//                DDRepostDetailModal *modal = [[DDRepostDetailModal alloc] initWithPresentedViewController:VC presentingViewController:weakself];
//                VC.transitioningDelegate = modal;
//                [weakself presentViewController:VC animated:YES completion:^{
//                    if(weakself.repostRefreshTableViewCell){
//                        [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
//                        weakself.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
//                        weakself.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
//                        weakself.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
//                        weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
//                    }
//                }];
//                VC.callBack = ^{
//                    [weakself retryRepostIns];
//                };
//            });
//
//
//        }];
//}
-(void)retryRepostIns{
    self.isLoading = YES;
    if(self.repostRefreshTableViewCell){
        [self.repostRefreshTableViewCell.refresh_imageView.layer addAnimation:self.refreshing_animation forKey:@"ProcessingAnimatiom"];
        self.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
        self.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_refresh"];
        self.repostRefreshTableViewCell.refresh_Label.text = @"Processing";
        self.repostRefreshTableViewCell.refresh_Label.textColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.4];
    }
    if(!self.ins_url_string){
        self.isLoading = NO;
        [self.activeArray removeObjectAtIndex:0];
        [self.tableView reloadData];
        return;
    }
    if([[NSURL URLWithString:self.ins_url_string].path containsString:@"/s/"] || [[NSURL URLWithString:self.ins_url_string].path containsString:@"/stories/"]){
        [self new_requestServer:self.ins_url_string];
    }else{
        [self analyzePorReelURL:self.ins_url_string];
        
        
        
    }
}

#pragma mark --

-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    if(indexPath.section == 0){
        if (self.activeArray.count > 0) {
            if(indexPath.row < self.activeArray.count){
                DDRepostModel *model = self.activeArray[indexPath.row];
                if(model.isloading){
                    return;
                }
                DDRepostDetailViewController *VC = [[DDRepostDetailViewController alloc] init];
                VC.repostModel = model;
                VC.inslinktype = self.inslinkType;
                [self.navigationController pushViewController:VC animated:YES];
            }
        }else{
            if(indexPath.row < self.repostedArray.count){
                DDRepostModel *model = self.repostedArray[indexPath.row];
                DDRepostDetailViewController *VC = [[DDRepostDetailViewController alloc] init];
                VC.repostModel = model;
                VC.inslinktype = self.inslinkType;
                [self.navigationController pushViewController:VC animated:YES];
            }
        }
     
    }else{
        if(indexPath.row < self.repostedArray.count){
            DDRepostModel *model = self.repostedArray[indexPath.row];
            DDRepostDetailViewController *VC = [[DDRepostDetailViewController alloc] init];
            VC.repostModel = model;
            VC.inslinktype = self.inslinkType;
            [self.navigationController pushViewController:VC animated:YES];
        }
    }
    

    
}


#pragma mark -- net
-(NSString *)URLString:(NSDictionary *)dict{
    __block NSString *paramString = @"m=url";
    [dict enumerateKeysAndObjectsUsingBlock:^(NSString *  _Nonnull key, NSString *   _Nonnull obj, BOOL * _Nonnull stop) {
       paramString = [paramString stringByAppendingString:[NSString stringWithFormat:@"&%@=%@",key,obj]];
    }];
    return [paramString copy];
}
-(void)addCommentWith:(NSMutableDictionary *)paramters{
    
    NSDictionary *dict = [[NSUserDefaults standardUserDefaults] objectForKey:UserDefaultIpinfo];
    if(dict){
        [paramters sui_setObj:dict[@"country"] forKey:@"country"];
        [paramters sui_setObj:dict[@"org"] forKey:@"isp"];
    }
    [paramters sui_setObj:[[NSBundle mainBundle] objectForInfoDictionaryKey:@"CFBundleIdentifier"] forKey:@"pk"];
    [paramters sui_setObj:[DDLanguageTool preferredLanguage] forKey:@"lang"];
    [paramters sui_setObj:[[[[NSBundle mainBundle] infoDictionary] objectForKey:@"CFBundleShortVersionString"] sui_replaceString:@"." withString:@""] forKey:@"ver"];
    [paramters sui_setObj:[[UIDevice currentDevice] uuid] forKey:@"uuid"];
    [paramters sui_setObj:[DDDeviceInfoTool networkType] forKey:@"network_type"];
    [paramters sui_setObj:[[NSUserDefaults standardUserDefaults] objectForKey:UserDefaultfirstInstallTime]?:@"" forKey:@"firstInstallTime"];
    [paramters sui_setObj:[DDDeviceInfoTool phoneSystemVersion] forKey:@"sdk"];
    [paramters sui_setObj:[DDDeviceInfoTool getOperatorInfomation] forKey:@"operator"];
    
}



-(void)handleDataStory:(NSDictionary *)dict{
    

}
- (UISwipeActionsConfiguration *)tableView:(UITableView *)tableView trailingSwipeActionsConfigurationForRowAtIndexPath:(NSIndexPath *)indexPath{
    
    __weak typeof(self)weakself = self;
    
    if(indexPath.section == 0){
        if (self.activeArray.count > 0) {
            if(indexPath.row < self.activeArray.count){
                DDRepostModel *model = self.activeArray[indexPath.row];
                UIContextualAction *deleteRowAction = [UIContextualAction contextualActionWithStyle:UIContextualActionStyleDestructive title:STRING(@"home_Delete") handler:^(UIContextualAction * _Nonnull action, __kindof UIView * _Nonnull sourceView, void (^ _Nonnull completionHandler)(BOOL)) {
                    
                    [[DDDataBaseTool shareInstance] removelRepost:model.repostId];
                    [weakself reloadDatamainView];
                    [weakself removeFile:model];

                       }];
                deleteRowAction.backgroundColor = [UIColor colorWithHexString:@"#EF3748"];
                deleteRowAction.image = [UIImage imageNamed:@"delete"];
                
                UIContextualAction *markRowAction = [UIContextualAction contextualActionWithStyle:UIContextualActionStyleNormal title:STRING(@"home_mark_as_reposted") handler:^(UIContextualAction * _Nonnull action, __kindof UIView * _Nonnull sourceView, void (^ _Nonnull completionHandler)(BOOL)) {
                    
                    [[DDDataBaseTool shareInstance] UpdaterepostStuate:@2 repostId:model.repostId];
                    [weakself reloadDatamainView];
                       }];
                markRowAction.backgroundColor = [UIColor colorWithHexString:@"#3797EF"];
                markRowAction.image = [UIImage imageNamed:@"repost"];
                
                       UISwipeActionsConfiguration *config = [UISwipeActionsConfiguration configurationWithActions:@[deleteRowAction,markRowAction]];
                       config.performsFirstActionWithFullSwipe = false;
                       return config;
                
            }
        }else{
            if(indexPath.row < self.repostedArray.count){
                DDRepostModel *model = self.repostedArray[indexPath.row];
                UIContextualAction *deleteRowAction = [UIContextualAction contextualActionWithStyle:UIContextualActionStyleDestructive title:STRING(@"home_Delete") handler:^(UIContextualAction * _Nonnull action, __kindof UIView * _Nonnull sourceView, void (^ _Nonnull completionHandler)(BOOL)) {
                    [[DDDataBaseTool shareInstance] removelRepost:model.repostId];
                    [weakself reloadDatamainView];
                    [weakself removeFile:model];
                       }];
                deleteRowAction.backgroundColor = [UIColor colorWithHexString:@"#EF3748"];
                deleteRowAction.image = [UIImage imageNamed:@"delete"];
                UIContextualAction *markRowAction = [UIContextualAction contextualActionWithStyle:UIContextualActionStyleNormal title:STRING(@"home_mark_as_active") handler:^(UIContextualAction * _Nonnull action, __kindof UIView * _Nonnull sourceView, void (^ _Nonnull completionHandler)(BOOL)) {
                            [[DDDataBaseTool shareInstance] UpdaterepostStuate:@1 repostId:model.repostId];
                    [weakself reloadDatamainView];
                       }];
                markRowAction.backgroundColor = [UIColor colorWithHexString:@"#3797EF"];
                markRowAction.image = [UIImage imageNamed:@"mark"];
                       UISwipeActionsConfiguration *config = [UISwipeActionsConfiguration configurationWithActions:@[deleteRowAction,markRowAction]];
                       config.performsFirstActionWithFullSwipe = false;
                       return config;
            }
        }
     
    }else{
        if(indexPath.row < self.repostedArray.count){
            DDRepostModel *model = self.repostedArray[indexPath.row];
            UIContextualAction *deleteRowAction = [UIContextualAction contextualActionWithStyle:UIContextualActionStyleDestructive title:STRING(@"home_Delete") handler:^(UIContextualAction * _Nonnull action, __kindof UIView * _Nonnull sourceView, void (^ _Nonnull completionHandler)(BOOL)) {
                [[DDDataBaseTool shareInstance] removelRepost:model.repostId];
                [weakself reloadDatamainView];
                [weakself removeFile:model];
                   }];
            deleteRowAction.backgroundColor = [UIColor colorWithHexString:@"#EF3748"];
            deleteRowAction.image = [UIImage imageNamed:@"delete"];
            UIContextualAction *markRowAction = [UIContextualAction contextualActionWithStyle:UIContextualActionStyleNormal title:STRING(@"home_mark_as_active") handler:^(UIContextualAction * _Nonnull action, __kindof UIView * _Nonnull sourceView, void (^ _Nonnull completionHandler)(BOOL)) {
                          [[DDDataBaseTool shareInstance] UpdaterepostStuate:@1 repostId:model.repostId];
                          [weakself reloadDatamainView];
                   }];
            markRowAction.backgroundColor = [UIColor colorWithHexString:@"#3797EF"];
            markRowAction.image = [UIImage imageNamed:@"mark"];
                   UISwipeActionsConfiguration *config = [UISwipeActionsConfiguration configurationWithActions:@[deleteRowAction,markRowAction]];
                   config.performsFirstActionWithFullSwipe = false;
                   return config;
        }
    }
    
    UIContextualAction *deleteRowAction = [UIContextualAction contextualActionWithStyle:UIContextualActionStyleDestructive title:STRING(@"home_Delete") handler:^(UIContextualAction * _Nonnull action, __kindof UIView * _Nonnull sourceView, void (^ _Nonnull completionHandler)(BOOL)) {
           }];
    deleteRowAction.image = [UIImage imageNamed:@"delete"];
           UISwipeActionsConfiguration *config = [UISwipeActionsConfiguration configurationWithActions:@[deleteRowAction]];
           config.performsFirstActionWithFullSwipe = false;
           return config;
  
}


#pragma --mark clear缓存
-(void)removeFile:(DDRepostModel *)model{
    
    if([model.__typename isEqualToString:@"GraphVideo"]){
        [[DDCacheTool shareInstance] removeItemAtPath:[[DDCacheTool shareInstance] fullPath:model.video_url] error:nil];
    }else if ([model.__typename isEqualToString:@"story"]){
        for (int i = 0; i< model.media_list.count;i++) {
            NSDictionary *dict = model.media_list[i];
            if([dict[@"media_type"] isEqualToString:@"video"]){
                [[DDCacheTool shareInstance] removeItemAtPath:[[DDCacheTool shareInstance] fullPath:dict[@"media_url"]] error:nil];
            }else if([dict[@"media_type"] isEqualToString:@"photo"]){
                [[SDImageCache sharedImageCache] removeImageFromDiskForKey:[dict objectForKey:@"media_url"]];
            }
        }
    }else if ([model.__typename isEqualToString:@"GraphImage"]){
        [[SDImageCache sharedImageCache] removeImageFromDiskForKey:model.display_url];
    }
}


-(void)pushWrongmessage{
    [self.webView stopLoading];
    self.isLoading = NO;
    dispatch_async(dispatch_get_main_queue(), ^{
        if(self.repostRefreshTableViewCell){
            [self.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
            self.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
            self.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
            self.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
            self.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
        }
    });

}

#pragma mark -- downLoadVideo

- (void)downloadVideos:(NSArray *)videoURLs WithURL:(NSString *)URL completion:(DownloadCompletionBlock)completionBlock {
    __block NSInteger downloadCount = videoURLs.count;
    for (NSString *videoURL in videoURLs) {
        
        NSString *fullPath = [[DDCacheTool shareInstance] fullPath:videoURL];
        
        AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
        NSURL *urlNew = [NSURL URLWithString:videoURL];
        NSURLRequest *request = [NSURLRequest requestWithURL:urlNew];
        NSURLSessionDownloadTask *task =[manager downloadTaskWithRequest:request progress:^(NSProgress * _Nonnull downloadProgress) {
            
         } destination:^NSURL * _Nonnull(NSURL * _Nonnull targetPath, NSURLResponse * _Nonnull response) {
          
             return [NSURL fileURLWithPath:fullPath];
      } completionHandler:^(NSURLResponse * _Nonnull response, NSURL * _Nullable filePath, NSError * _Nullable error) {
          if(error){
              if(([[NSURL URLWithString:URL].path containsString:@"/s/"] || [[NSURL URLWithString:URL].path containsString:@"/stories/"])){
                  [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": @"story"}];
              }else if(([[NSURL URLWithString:URL].path containsString:@"/p/"] || [[NSURL URLWithString:URL].path containsString:@"/post/"])){
                  [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": @"post"}];
              }else if (([[NSURL URLWithString:URL].path containsString:@"/r/"] || [[NSURL URLWithString:URL].path containsString:@"/reel/"])){
                  [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": @"reel"}];
                  
              }else{
                  [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": @"other"}];
              }
          }
          downloadCount--;
            if (downloadCount == 0) {
                if (completionBlock) {
                    completionBlock();
                }
            }
      }];
      [task resume];
    }
}
#pragma mark -- 修改后的网络

//post reel
-(void)new_requestServer:(NSString *)URL{
    [[DDAnalyzeTool shareInstance] track:@"ins_start_resolve_server" properties:@{ @"site": self.ins_url_trackType}];

    __weak typeof(self)weakself = self;
    AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
    manager.responseSerializer = [AFHTTPResponseSerializer  serializer];
    NSDictionary *dict = [[NSUserDefaults standardUserDefaults] objectForKey:UserDefaultNetParameter];
    if([dict.allKeys containsObject:@"req_timeout"]){
        manager.requestSerializer.timeoutInterval = [[NSString sui_stringFromObject:dict[@"req_timeout"]] integerValue]?:60;
    }
    manager.responseSerializer.acceptableContentTypes  = [NSSet setWithObjects:@"text/html",@"application/json", @"text/json" ,@"text/javascript", nil];
    NSMutableDictionary *paramters = [[NSMutableDictionary alloc] init];
    [paramters setObject:URL forKey:@"url"];
    [self addCommentWith:paramters];
    
    NSString *parametersString = [self URLString:paramters];
    NSString *encodeString =  [ASDESTools encodeDesCBCWithString:parametersString];
    NSDictionary *encoodeParameters = [[NSDictionary alloc] initWithObjectsAndKeys:encodeString,@"v",nil];
    NSDate *startTime = [NSDate date];
    [manager GET:@"https://ins.freeapptools.com/ins.php" parameters:encoodeParameters headers:nil progress:^(NSProgress * _Nonnull downloadProgress) {
            
        } success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
            dispatch_async(dispatch_get_main_queue(), ^{
                
                NSString *des_string = [[NSString alloc] initWithData:responseObject encoding:NSUTF8StringEncoding];
                NSString *json_string= [ASDESTools decodeDesCBCWithString:des_string];

                NSDictionary *tempDict = [json_string mj_JSONObject];
                
                if([tempDict.allKeys containsObject:@"err_code"]){
                    if([[NSString sui_stringFromObject:tempDict[@"err_code"]] integerValue] != 0){
                        [[DDAnalyzeTool shareInstance] track:@"ins_resolve_fail_server" properties:@{ @"site": weakself.ins_url_trackType}];
                        NSString *error = @"";
                        if([tempDict.allKeys containsObject:@"err_msg"]){
                            error = tempDict[@"err_msg"];
                        }
                        [[DDAnalyzeTool shareInstance] server_track:@{ @"ins_url": URL,@"type":@"story",@"parse_client":@"client",@"parse_result":@"0",@"consume_time":[NSString stringWithFormat:@"%ld",(long)(-[startTime timeIntervalSinceNow])],@"error_msg":error?:@""}];
                        [weakself loginInsRequest:URL];
                        return;
                    }
                }
                if((!tempDict[@"data"])){
                    [[DDAnalyzeTool shareInstance] track:@"ins_resolve_fail_server" properties:@{ @"site": weakself.ins_url_trackType}];
                    NSString *error = @"";
                    if([tempDict.allKeys containsObject:@"err_msg"]){
                        error = tempDict[@"err_msg"];
                    }
                    [[DDAnalyzeTool shareInstance] server_track:@{ @"ins_url": URL,@"type":weakself.ins_url_trackType,@"parse_client":@"client",@"parse_result":@"0",@"consume_time":[NSString stringWithFormat:@"%ld",(long)(-[startTime timeIntervalSinceNow])],@"error_msg":error?:@""}];
//                    weakself.isLoading = NO;
//                    [UIView animateWithDuration:1.0 animations:^{
//                        weakself.wrong_View.frame = CGRectMake(20, StatusBar_Height, SCREENW-40, 100);
//                    } completion:^(BOOL finished) {
//                        dispatch_async(dispatch_get_main_queue(), ^{
//                            if(weakself.repostRefreshTableViewCell){
//                                [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
//                                weakself.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
//                                weakself.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
//                                weakself.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
//                                weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
//
//                            }
//                        });
//                      dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
//                            [UIView animateWithDuration:1.0 animations:^{
//                                weakself.wrong_View.frame = CGRectMake(20, -100, SCREENW-40, 100);
//                                            } completion:^(BOOL finished) {}];
//                                    });
//
//                    }];
                    [weakself loginInsRequest:URL];
                    return;
                }
                
                //解析成功
                [[DDAnalyzeTool shareInstance] track:@"ins_resolve_success" properties:@{ @"site": weakself.ins_url_trackType}];
                [[DDAnalyzeTool shareInstance] track:@"ins_resolve_success_server" properties:@{ @"site": weakself.ins_url_trackType}];
               
             //ins相同格式处理
               
                
                if([tempDict[@"data"] isKindOfClass:[NSDictionary class]] && [((NSDictionary *)tempDict[@"data"]).allKeys containsObject:@"shortcode_media"]){
                    [weakself handleData_Post_oneImage:tempDict url:URL];
                    return;
                }
                NSString *tempText = @"";
                NSDictionary *dict = tempDict[@"data"];
                DDRepostModel *model = [DDRepostModel mj_objectWithKeyValues:dict];
                
                model.repostId = [NSString stringWithFormat:@"%@%ld",model.author,(long)[[NSDate date] timeIntervalSince1970]];
                model.__typename = @"story";
                model.contentText = model.title;
                NSDictionary *ower = @{@"username":model.author?:@"",@"profile_pic_url":model.author_imageurl?:@""};
                model.owner = [DDRepostownerModel mj_objectWithKeyValues:ower];
                model.repostStuate = 1;
                NSArray *dispaly_resources = [[NSArray alloc] init];
                NSArray *tempArray = [[NSArray alloc] init];
                
                if(model.media_list.count  == 0){
                    
                    weakself.isLoading = NO;
                    [UIView animateWithDuration:1.0 animations:^{
                        weakself.wrong_View.frame = CGRectMake(20, StatusBar_Height, SCREENW-40, 100);
                    } completion:^(BOOL finished) {
                        dispatch_async(dispatch_get_main_queue(), ^{
                            if(weakself.repostRefreshTableViewCell){
                              [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
                                weakself.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
                                weakself.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
                                weakself.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
                                weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
                                                  
                            }
                        });
                      dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                            [UIView animateWithDuration:1.0 animations:^{
                                weakself.wrong_View.frame = CGRectMake(20, -100, SCREENW-40, 100);
                                            } completion:^(BOOL finished) {}];
                                    });
                                                        
                    }];
                    return;
                }
                
                weakself.isLoading = NO;
                [weakself.activeArray removeObjectAtIndex:0];
                [[DDAnalyzeTool shareInstance] track:@"ins_download_star" properties:@{ @"site": weakself.ins_url_trackType}];
                
                for (int i = 0; i< model.media_list.count; i++) {
                    
                    NSDictionary *dict = model.media_list[i];
                    if([dict[@"media_type"] isEqualToString:@"Post-Video"]){
                        
                        if([NSString sui_stringFromObject:dict[@"thumbnail_url"]].length > 0){
                            dispaly_resources = @[[DDRepostdisplayRecourceModel mj_objectWithKeyValues:@{@"src":dict[@"thumbnail_url"]}]];
                            model.display_resources = dispaly_resources;
                            tempArray = [[NSArray alloc] initWithObjects:[NSDictionary dictionaryWithObjectsAndKeys:dict[@"thumbnail_url"],@"src", nil], nil];
                        }
                        
                        NSString *fullPath = [[DDCacheTool shareInstance] fullPath:dict[@"media_url"]];
                        NSFileManager *fileManager = [NSFileManager defaultManager];
                        BOOL isDir = NO;
                        // fileExistsAtPath 判断一个文件或目录是否有效，isDirectory判断是否一个目录
                        BOOL existed = [fileManager fileExistsAtPath:fullPath isDirectory:&isDir];

                        if(existed){
                            [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                            [weakself.activeArray insertObject:model atIndex:0];
                            [weakself.tableView reloadData];
                            [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
                            DDUserDeafultTool.analyzeSuccessTimes++;
                            return;
                        }else{
                            AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
                            NSURL *urlNew = [NSURL URLWithString:dict[@"media_url"]];
                            NSURLRequest *request = [NSURLRequest requestWithURL:urlNew];
                            NSURLSessionDownloadTask *task =[manager downloadTaskWithRequest:request progress:^(NSProgress * _Nonnull downloadProgress) {

                             } destination:^NSURL * _Nonnull(NSURL * _Nonnull targetPath, NSURLResponse * _Nonnull response) {

                                 return [NSURL fileURLWithPath:[NSString stringWithFormat:@"%@.mp4",fullPath]];
                          } completionHandler:^(NSURLResponse * _Nonnull response, NSURL * _Nullable filePath, NSError * _Nullable error) {
                              if(i == model.media_list.count - 1){
                                  dispatch_async(dispatch_get_main_queue(), ^{
                                      [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                                      [weakself.activeArray insertObject:model atIndex:0];
                                      [weakself.tableView reloadData];
                                  });
                              }
                              if(!error){
                                  [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
                                  DDUserDeafultTool.analyzeSuccessTimes++;

                              }else{
                                  [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": weakself.ins_url_trackType}];
                              }
                          }];
                            [task resume];
                        }
                    }else if ([dict[@"media_type"] isEqualToString:@"Carousel"]){
                      
                        NSString *image_urlString;
                        NSMutableArray *url_image_tempArray = [[NSMutableArray alloc] init];
                        NSMutableArray *url_video_tempArray = [[NSMutableArray alloc] init];
                        if([dict[@"media_url"] isKindOfClass:[NSArray class]]){
                            
                            for (NSString *url_s in dict[@"media_url"]) {
                                if([url_s containsString:@".mp4"]){
                                    [url_video_tempArray addObject:[NSURL URLWithString:url_s]];
                                }else{
                                    [url_image_tempArray addObject:[NSURL URLWithString:url_s]];
                                    image_urlString = url_s;
                                }
                                
                            }
                        }
                        if([NSString sui_stringFromObject:dict[@"thumbnail_url"]].length > 0){
                            dispaly_resources = @[[DDRepostdisplayRecourceModel mj_objectWithKeyValues:@{@"src":dict[@"thumbnail_url"]}]];
                            model.display_resources = dispaly_resources;
                            tempArray = [[NSArray alloc] initWithObjects:[NSDictionary dictionaryWithObjectsAndKeys:dict[@"thumbnail_url"],@"src", nil], nil];
                        }else{
                            if(image_urlString.length > 0){
                                dispaly_resources = @[[DDRepostdisplayRecourceModel mj_objectWithKeyValues:@{@"src":image_urlString}]];
                                model.display_resources = dispaly_resources;
                                tempArray = [[NSArray alloc] initWithObjects:[NSDictionary dictionaryWithObjectsAndKeys:image_urlString,@"src", nil], nil];
                            }
                        }
                        if(url_video_tempArray.count > 0){
                            [weakself downloadVideos:url_video_tempArray WithURL:URL completion:^{
                                if(url_image_tempArray.count > 0){
                                    [[SDWebImagePrefetcher sharedImagePrefetcher] prefetchURLs:url_image_tempArray progress:^(NSUInteger noOfFinishedUrls, NSUInteger noOfTotalUrls) {
                                        
                                    } completed:^(NSUInteger noOfFinishedUrls, NSUInteger noOfSkippedUrls) {
                                        if(i == model.media_list.count - 1){
                                            dispatch_async(dispatch_get_main_queue(), ^{
                                                [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                                                [weakself.activeArray insertObject:model atIndex:0];
                                                [weakself.tableView reloadData];
                                                
                                                if(noOfSkippedUrls == 0){
                                                    [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
                                                    DDUserDeafultTool.analyzeSuccessTimes++;
                                                }else{
                                                    [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": weakself.ins_url_trackType}];
                                                }
                                               
                                            });
                                        }
                                    }];
                                }else{
                                    if(i == model.media_list.count - 1){
                                        dispatch_async(dispatch_get_main_queue(), ^{
                                            [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                                            [weakself.activeArray insertObject:model atIndex:0];
                                            [weakself.tableView reloadData];
                                            [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
                                            DDUserDeafultTool.analyzeSuccessTimes++;
                                        });
                                    }
                                }

                            }];
                        }else{
                            [[SDWebImagePrefetcher sharedImagePrefetcher] prefetchURLs:url_image_tempArray progress:^(NSUInteger noOfFinishedUrls, NSUInteger noOfTotalUrls) {
                                
                            } completed:^(NSUInteger noOfFinishedUrls, NSUInteger noOfSkippedUrls) {
                                if(i == model.media_list.count - 1){
                                    dispatch_async(dispatch_get_main_queue(), ^{
                                        [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                                        [weakself.activeArray insertObject:model atIndex:0];
                                        [weakself.tableView reloadData];
                                        if(noOfSkippedUrls == 0){
                                            [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
                                            DDUserDeafultTool.analyzeSuccessTimes++;
                                        }else{
                                            [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": weakself.ins_url_trackType}];
                                        }
                                       
                                    });
                                }
                            }];
                        }
                    }else if ([dict[@"media_type"] isEqualToString:@"Story-Image"]){
                        if([NSString sui_stringFromObject:dict[@"thumbnail_url"]].length > 0){
                            dispaly_resources = @[[DDRepostdisplayRecourceModel mj_objectWithKeyValues:@{@"src":dict[@"thumbnail_url"]}]];
                            model.display_resources = dispaly_resources;
                            tempArray = [[NSArray alloc] initWithObjects:[NSDictionary dictionaryWithObjectsAndKeys:dict[@"thumbnail_url"],@"src", nil], nil];
                        }else{
                            dispaly_resources = @[[DDRepostdisplayRecourceModel mj_objectWithKeyValues:@{@"src":dict[@"media_url"]}]];
                            model.display_resources = dispaly_resources;
                            tempArray = [[NSArray alloc] initWithObjects:[NSDictionary dictionaryWithObjectsAndKeys:dict[@"media_url"],@"src", nil], nil];
                        }
                        [[SDWebImageDownloader sharedDownloader] downloadImageWithURL:[NSURL URLWithString:dict[@"media_url"]] options:0 progress:^(NSInteger receivedSize, NSInteger expectedSize, NSURL * _Nullable targetURL) {

                        } completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error, BOOL finished) {
                            
                            [[SDImageCache sharedImageCache]  storeImage:image forKey:model.display_url toDisk:YES completion:^{
                                if(i == model.media_list.count - 1){
                                    dispatch_async(dispatch_get_main_queue(), ^{
                                        [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                                        [weakself.activeArray insertObject:model atIndex:0];
                                        [weakself.tableView reloadData];
                                    });
                                }
                              }];
                            if(error){
                                [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": weakself.ins_url_trackType}];
                            }else{
                                [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
                                DDUserDeafultTool.analyzeSuccessTimes++;
                            }
                        }];
                        
                        

                    }else if ([dict[@"media_type"] isEqualToString:@"Story-Video"]){
                        if([NSString sui_stringFromObject:dict[@"thumbnail_url"]].length > 0){
                            dispaly_resources = @[[DDRepostdisplayRecourceModel mj_objectWithKeyValues:@{@"src":dict[@"thumbnail_url"]}]];
                            model.display_resources = dispaly_resources;
                            tempArray = [[NSArray alloc] initWithObjects:[NSDictionary dictionaryWithObjectsAndKeys:dict[@"thumbnail_url"],@"src", nil], nil];
                        }
                        NSString *fullPath = [[DDCacheTool shareInstance] fullPath:dict[@"media_url"]];
                        NSFileManager *fileManager = [NSFileManager defaultManager];
                        BOOL isDir = NO;
                        // fileExistsAtPath 判断一个文件或目录是否有效，isDirectory判断是否一个目录
                        BOOL existed = [fileManager fileExistsAtPath:fullPath isDirectory:&isDir];

                        if(existed){
                            if(i == model.media_list.count - 1){
                                [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                                [weakself.activeArray insertObject:model atIndex:0];
                                [weakself.tableView reloadData];
                                [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
                                DDUserDeafultTool.analyzeSuccessTimes++;
                            }
                           
                            return;
                        }else{
                            AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
                            NSURL *urlNew = [NSURL URLWithString:dict[@"media_url"]];
                            NSURLRequest *request = [NSURLRequest requestWithURL:urlNew];
                            NSURLSessionDownloadTask *task =[manager downloadTaskWithRequest:request progress:^(NSProgress * _Nonnull downloadProgress) {

                             } destination:^NSURL * _Nonnull(NSURL * _Nonnull targetPath, NSURLResponse * _Nonnull response) {

                                 return [NSURL fileURLWithPath:[NSString stringWithFormat:@"%@.mp4",fullPath]];
                          } completionHandler:^(NSURLResponse * _Nonnull response, NSURL * _Nullable filePath, NSError * _Nullable error) {
                              if(i == model.media_list.count - 1){
                                  dispatch_async(dispatch_get_main_queue(), ^{
                                      [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                                      [weakself.activeArray insertObject:model atIndex:0];
                                      [weakself.tableView reloadData];
                                  });
                              }
                              
                              if(!error){
                                  [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
                                  DDUserDeafultTool.analyzeSuccessTimes++;
                              }else{
                                  [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": weakself.ins_url_trackType}];
                              }
                          }];
                            [task resume];
                        }
                    }else if([dict[@"media_type"] isEqualToString:@"Post-Image"]){
                        if([NSString sui_stringFromObject:dict[@"thumbnail_url"]].length > 0){
                            dispaly_resources = @[[DDRepostdisplayRecourceModel mj_objectWithKeyValues:@{@"src":dict[@"thumbnail_url"]}]];
                            model.display_resources = dispaly_resources;
                            tempArray = [[NSArray alloc] initWithObjects:[NSDictionary dictionaryWithObjectsAndKeys:dict[@"thumbnail_url"],@"src", nil], nil];
                        }else{
                            dispaly_resources = @[[DDRepostdisplayRecourceModel mj_objectWithKeyValues:@{@"src":dict[@"media_url"]}]];
                            model.display_resources = dispaly_resources;
                            tempArray = [[NSArray alloc] initWithObjects:[NSDictionary dictionaryWithObjectsAndKeys:dict[@"media_url"],@"src", nil], nil];
                        }
                        [[SDWebImageDownloader sharedDownloader] downloadImageWithURL:[NSURL URLWithString:dict[@"media_url"]] options:0 progress:^(NSInteger receivedSize, NSInteger expectedSize, NSURL * _Nullable targetURL) {

                        } completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error, BOOL finished) {
                            [[SDImageCache sharedImageCache]  storeImage:image forKey:model.display_url toDisk:YES completion:^{
                                if(i == model.media_list.count - 1){
                                    dispatch_async(dispatch_get_main_queue(), ^{
                                        [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                                        [weakself.activeArray insertObject:model atIndex:0];
                                        [weakself.tableView reloadData];
                                    });
                                }
                              }];
                            if(!error){
          //存储
                                [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
                                DDUserDeafultTool.analyzeSuccessTimes++;

                            }else{
                                [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": weakself.ins_url_trackType}];
                            }
                        }];
                        
                        
                    }else if ([dict[@"media_type"] isEqualToString:@"video"]){
                        if([NSString sui_stringFromObject:dict[@"thumbnail_url"]].length > 0){
                            dispaly_resources = @[[DDRepostdisplayRecourceModel mj_objectWithKeyValues:@{@"src":dict[@"thumbnail_url"]}]];
                            model.display_resources = dispaly_resources;
                            tempArray = [[NSArray alloc] initWithObjects:[NSDictionary dictionaryWithObjectsAndKeys:dict[@"thumbnail_url"],@"src", nil], nil];
                        }
                        NSString *fullPath = [[DDCacheTool shareInstance] fullPath:dict[@"media_url"]];
                        NSFileManager *fileManager = [NSFileManager defaultManager];
                        BOOL isDir = NO;
                        // fileExistsAtPath 判断一个文件或目录是否有效，isDirectory判断是否一个目录
                        BOOL existed = [fileManager fileExistsAtPath:fullPath isDirectory:&isDir];

                        if(existed){
                            if(i == model.media_list.count - 1){
                                [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                                [weakself.activeArray insertObject:model atIndex:0];
                                [weakself.tableView reloadData];
                                [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
                                DDUserDeafultTool.analyzeSuccessTimes++;
                            }
                           
                            return;
                        }else{
                            AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
                            NSURL *urlNew = [NSURL URLWithString:dict[@"media_url"]];
                            NSURLRequest *request = [NSURLRequest requestWithURL:urlNew];
                            NSURLSessionDownloadTask *task =[manager downloadTaskWithRequest:request progress:^(NSProgress * _Nonnull downloadProgress) {

                             } destination:^NSURL * _Nonnull(NSURL * _Nonnull targetPath, NSURLResponse * _Nonnull response) {

                                 return [NSURL fileURLWithPath:[NSString stringWithFormat:@"%@.mp4",fullPath]];
                          } completionHandler:^(NSURLResponse * _Nonnull response, NSURL * _Nullable filePath, NSError * _Nullable error) {
                              if(i == model.media_list.count - 1){
                                  dispatch_async(dispatch_get_main_queue(), ^{
                                      [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                                      [weakself.activeArray insertObject:model atIndex:0];
                                      [weakself.tableView reloadData];
                                  });
                              }
                              
                              if(!error){
                                  [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
                                  DDUserDeafultTool.analyzeSuccessTimes++;
                              }else{
                                  [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": weakself.ins_url_trackType}];
                              }
                          }];
                            [task resume];
                        }
                    }else if ([dict[@"media_type"] isEqualToString:@"Image"]){
                        if([NSString sui_stringFromObject:dict[@"thumbnail_url"]].length > 0){
                            dispaly_resources = @[[DDRepostdisplayRecourceModel mj_objectWithKeyValues:@{@"src":dict[@"thumbnail_url"]}]];
                            model.display_resources = dispaly_resources;
                            tempArray = [[NSArray alloc] initWithObjects:[NSDictionary dictionaryWithObjectsAndKeys:dict[@"thumbnail_url"],@"src", nil], nil];
                        }else{
                            dispaly_resources = @[[DDRepostdisplayRecourceModel mj_objectWithKeyValues:@{@"src":dict[@"media_url"]}]];
                            model.display_resources = dispaly_resources;
                            tempArray = [[NSArray alloc] initWithObjects:[NSDictionary dictionaryWithObjectsAndKeys:dict[@"media_url"],@"src", nil], nil];
                        }
                        [[SDWebImageDownloader sharedDownloader] downloadImageWithURL:[NSURL URLWithString:dict[@"media_url"]] options:0 progress:^(NSInteger receivedSize, NSInteger expectedSize, NSURL * _Nullable targetURL) {

                        } completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error, BOOL finished) {
                            
                            [[SDImageCache sharedImageCache]  storeImage:image forKey:model.display_url toDisk:YES completion:^{
                                if(i == model.media_list.count - 1){
                                    dispatch_async(dispatch_get_main_queue(), ^{
                                        [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                                        [weakself.activeArray insertObject:model atIndex:0];
                                        [weakself.tableView reloadData];
                                    });
                                }
                              }];
                            if(error){
                                [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": weakself.ins_url_trackType}];
                            }else{
                                [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
                                DDUserDeafultTool.analyzeSuccessTimes++;
                            }
                        }];
                    } else{
                        weakself.isLoading = NO;
                        [UIView animateWithDuration:1.0 animations:^{
                            weakself.wrong_View.frame = CGRectMake(20, StatusBar_Height, SCREENW-40, 100);
                        } completion:^(BOOL finished) {
                            dispatch_async(dispatch_get_main_queue(), ^{
                                if(weakself.repostRefreshTableViewCell){
                                  [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
                                    weakself.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
                                    weakself.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
                                    weakself.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
                                    weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
                                                      
                                }
                            });
                          dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                                [UIView animateWithDuration:1.0 animations:^{
                                    weakself.wrong_View.frame = CGRectMake(20, -100, SCREENW-40, 100);
                                                } completion:^(BOOL finished) {}];
                                        });
                                                            
                        }];
                        return;
                    }
                }

                
             
            });

        } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error){
            dispatch_async(dispatch_get_main_queue(), ^{
                [[DDAnalyzeTool shareInstance] track:@"ins_resolve_fail_server" properties:@{ @"site": weakself.ins_url_trackType}];
                [[DDAnalyzeTool shareInstance] server_track:@{ @"ins_url": URL,@"type":weakself.ins_url_trackType,@"parse_client":@"client",@"parse_result":@"0",@"consume_time":[NSString stringWithFormat:@"%ld",(long)(-[startTime timeIntervalSinceNow])],@"error":[NSString stringWithFormat:@"%@",error.localizedDescription]?:@""}];
                [weakself loginInsRequest:URL];
            });
            
            
        }];
}

-(void)handleData_Post_oneImage:(NSDictionary *)tempDict url:(NSString *)URL{

   
    NSString *tempText = @"";
    NSDictionary *dict = tempDict[@"data"][@"shortcode_media"];
    DDRepostModel *model = [DDRepostModel mj_objectWithKeyValues:dict];
    model.repostId = [NSString stringWithFormat:@"%@%ld",model.id,(long)[[NSDate date] timeIntervalSince1970]];
    NSArray *tempedges = dict[@"edge_media_to_caption"][@"edges"];
    if(tempedges.count > 0){
        NSDictionary *tempDict = tempedges.firstObject;
        tempText = [NSString stringWithFormat:@"%@",tempDict[@"node"][@"text"]];
    }
    model.contentText = tempText;
    if([tempText containsString:@"#"]){
        NSRange range = [tempText rangeOfString:@"#"];
        if(range.location > 0){
            model.hasTags = [tempText substringFromIndex:range.location];
        }
    }else{
        model.hasTags = @"";
    }
    NSDictionary *edge_sidecar_to_children = dict[@"edge_sidecar_to_children"][@"edges"];
    model.media_Array = [edge_sidecar_to_children copy];
    __weak typeof(self)weakself = self;
    [[DDAnalyzeTool shareInstance] track:@"ins_download_star" properties:@{ @"site": self.ins_url_trackType}];
    self.isLoading = NO;
    [self.activeArray removeObjectAtIndex:0];
    
    
    if([model.__typename isEqualToString:@"GraphSidecar"]){
        NSMutableArray *tempImages_array = [[NSMutableArray alloc] init];
        for (NSDictionary *dict in  model.media_Array){
            DDRepostDetaiMedialModel *model = [DDRepostDetaiMedialModel mj_objectWithKeyValues:dict[@"node"]];
            [tempImages_array addObject:[NSURL URLWithString:model.display_url]];
        }
        [[SDWebImagePrefetcher sharedImagePrefetcher] prefetchURLs:tempImages_array progress:^(NSUInteger noOfFinishedUrls, NSUInteger noOfTotalUrls) {
          
            } completed:^(NSUInteger noOfFinishedUrls, NSUInteger noOfSkippedUrls) {
                dispatch_async(dispatch_get_main_queue(), ^{
                    [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:dict[@"owner"] contentText:model.contentText editContentText:model.contentText display_resources:dict[@"display_resources"] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                  
                    [weakself.activeArray insertObject:model atIndex:0];
                    [weakself.tableView reloadData];
                    [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
                    DDUserDeafultTool.analyzeSuccessTimes++;
                });
                              
              }];
    }else if ([model.__typename isEqualToString:@"GraphImage"]){
                [[SDWebImageDownloader sharedDownloader] downloadImageWithURL:[NSURL URLWithString:model.display_url] options:0 progress:^(NSInteger receivedSize, NSInteger expectedSize, NSURL * _Nullable targetURL) {

                } completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error, BOOL finished) {
                    if(finished){
  //存储
                      [[SDImageCache sharedImageCache]  storeImage:image forKey:model.display_url toDisk:YES completion:^{
                          dispatch_async(dispatch_get_main_queue(), ^{
                              [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:dict[@"owner"] contentText:model.contentText editContentText:model.contentText display_resources:dict[@"display_resources"] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                              [weakself.activeArray insertObject:model atIndex:0];
                              [weakself.tableView reloadData];
                              [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": self.ins_url_trackType}];
                              DDUserDeafultTool.analyzeSuccessTimes++;
                          });
                          
                          
                        }];

                    }
                }];
        
    }else if ([model.__typename isEqualToString:@"GraphVideo"]){
        NSString *fullPath = [[DDCacheTool shareInstance] fullPath:model.video_url];
        
        NSFileManager *fileManager = [NSFileManager defaultManager];
        BOOL isDir = NO;
        // fileExistsAtPath 判断一个文件或目录是否有效，isDirectory判断是否一个目录
        BOOL existed = [fileManager fileExistsAtPath:fullPath isDirectory:&isDir];
        
        if(existed){
            [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:dict[@"owner"] contentText:model.contentText editContentText:model.contentText display_resources:dict[@"display_resources"] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
            [weakself.activeArray insertObject:model atIndex:0];
            [weakself.tableView reloadData];
            [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": self.ins_url_trackType}];
            DDUserDeafultTool.analyzeSuccessTimes++;
            return;
        }else{
            AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
            NSURL *urlNew = [NSURL URLWithString:model.video_url];
            NSURLRequest *request = [NSURLRequest requestWithURL:urlNew];
            NSURLSessionDownloadTask *task =[manager downloadTaskWithRequest:request progress:^(NSProgress * _Nonnull downloadProgress) {
                
             } destination:^NSURL * _Nonnull(NSURL * _Nonnull targetPath, NSURLResponse * _Nonnull response) {
              
                 return [NSURL fileURLWithPath:fullPath];
          } completionHandler:^(NSURLResponse * _Nonnull response, NSURL * _Nullable filePath, NSError * _Nullable error) {
              dispatch_async(dispatch_get_main_queue(), ^{
                  [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:dict[@"owner"] contentText:model.contentText editContentText:model.contentText display_resources:dict[@"display_resources"] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                  [weakself.activeArray insertObject:model atIndex:0];
                  [weakself.tableView reloadData];
                  
              });
              if(!error){
                  [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": self.ins_url_trackType}];
                  DDUserDeafultTool.analyzeSuccessTimes++;
              }else{
                  [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": self.ins_url_trackType}];
              }
          }];
            [task resume];
        }
    }
    
}




#pragma mark -- 本地解析
-(void)localAnalyzeInsStr:(NSString *)url{
    
    [[DDAnalyzeTool shareInstance] track:@"ins_start_resolve_exempt" properties:@{@"site": self.ins_url_trackType}];
    __weak typeof(self)weakself = self;
    [self scanUrl:url withCompletionBlock:^(NSString * jsonStr, NSError *error) {
        if(error){
            [[DDAnalyzeTool shareInstance] track:@"ins_resolve_success_exempt" properties:@{ @"site": self.ins_url_trackType}];
            [weakself localAnalyza_error:error linkUrl:url];
        }else{
            [[DDAnalyzeTool shareInstance] track:@"ins_resolve_fail_exempt" properties:@{@"site": self.ins_url_trackType}];
            [weakself localAnalyza_success:[jsonStr mj_JSONObject] linkUrl:url];
        }
    }];
}

-(void)scanUrl:(NSString *)url withCompletionBlock:(void(^)(NSString *, NSError *))completionBlock{

    NSURLRequest *request = [NSURLRequest requestWithURL:[NSURL URLWithString:url]];
    [[[NSURLSession sharedSession] dataTaskWithRequest:request completionHandler:^(NSData * _Nullable data, NSURLResponse * _Nullable response, NSError * _Nullable error) {
            
            if (error || !data)
            {
                // something went wrong
                NSError *error = [NSError errorWithDomain:@"DownloadFailed"
                                                     code:-1
                                                 userInfo:@{ NSLocalizedFailureReasonErrorKey : NSLocalizedString(@"Invalid url",nil)}];
                completionBlock(nil,error);
                return;
            }
            NSString *html = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
            NSScanner *scanner = [NSScanner scannerWithString:html];
            NSString *jsonString = nil;
            NSString *targetString = @"<script type=\"application/ld+json\"";
            [scanner scanUpToString:targetString intoString:nil];
            NSCharacterSet *charset = [NSCharacterSet characterSetWithCharactersInString:@">"];
            NSCharacterSet *charset1 = [NSCharacterSet characterSetWithCharactersInString:@"["];
            [scanner scanUpToCharactersFromSet:charset intoString:nil];
            [scanner scanUpToCharactersFromSet:charset1 intoString:nil];
            [scanner scanUpToString:@"</script><" intoString:&jsonString];
            
            if(jsonString.length > 0){
                
                completionBlock(jsonString,nil);
            }else{
                NSError *error = [NSError errorWithDomain:@"ParsingFailed"
                                                     code:-2
                                                 userInfo:@{ NSLocalizedFailureReasonErrorKey : NSLocalizedString(@"parsing failed",nil)}];
                completionBlock(nil,error);
            }
            
        }] resume];
}
-(void)localAnalyza_success:(id )reposeObject linkUrl:(NSString *)url{
    __weak typeof(self) weakself = self;
    if([reposeObject isKindOfClass:[NSArray class]]){
        DDRepostModel *model = [[DDRepostModel alloc] init];
        NSArray *array = reposeObject;
        NSDictionary *dict = array.firstObject;
        for (NSDictionary *dict in array) {
            if([[dict objectForKey:@"@type"] isEqualToString:@"SocialMediaPosting"]){
                NSArray * tempArrayImage = [dict objectForKey:@"image"];
                NSArray * tempArrayvideo = [dict objectForKey:@"video"];
                model.repostId = [NSString stringWithFormat:@"%ld",(long)[[NSDate date] timeIntervalSince1970]];
                model.contentText = [dict objectForKey:@"articleBody"];
                NSDictionary *authorDict = [dict objectForKey:@"author"];
                NSDictionary *ower = @{@"profile_pic_url":[authorDict objectForKey:@"image"],@"username":[authorDict objectForKey:@"name"]};
                model.owner = [DDRepostownerModel mj_objectWithKeyValues:ower];
                model.owerDict = ower;
                if(tempArrayvideo.count == 0){
                    if(tempArrayImage.count == 1){
                        model.__typename = @"GraphImage";
                        NSDictionary *dict = tempArrayImage.lastObject;
                        model.display_url = [dict objectForKey:@"url"];
                        DDRepostdisplayRecourceModel *dispalyModel = [[DDRepostdisplayRecourceModel alloc] init];
                        dispalyModel.src = [dict objectForKey:@"url"]?:@"";
                        model.display_resources = @[dispalyModel];

                        [[DDAnalyzeTool shareInstance] track:@"ins_download_star" properties:@{@"site": self.ins_url_trackType}];
                        [[SDWebImageDownloader sharedDownloader] downloadImageWithURL:[NSURL URLWithString:model.display_url] options:0 progress:^(NSInteger receivedSize, NSInteger expectedSize, NSURL * _Nullable targetURL) {

                        } completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error, BOOL finished) {
                            if(finished){

                                if(error){
                                    [weakself analyzePorReelURL:url];
                                    [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{@"site": self.ins_url_trackType}];
                                }else{
                                    [[SDImageCache sharedImageCache]  storeImage:image forKey:model.display_url toDisk:YES completion:^{
                                        dispatch_async(dispatch_get_main_queue(), ^{
                                            [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:model.owerDict contentText:model.contentText editContentText:model.contentText display_resources:@[@{@"src":model.display_url}] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                                            [weakself.activeArray removeObjectAtIndex:0];
                                            [weakself.activeArray insertObject:model atIndex:0];
                                            [weakself.tableView reloadData];
                                            [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{@"site": self.ins_url_trackType}];
                                        });
                                      }];
                                }
                            }
                        }];


                    }else{
                        [weakself analyzePorReelURL:url];
                    }
                    
                    
//                    if(tempArrayImage.count == 1){
//                        model.__typename = @"GraphImage";
//                        NSDictionary *dict = tempArrayImage.lastObject;
//                        model.display_url = [dict objectForKey:@"url"];
//                        DDRepostdisplayRecourceModel *dispalyModel = [[DDRepostdisplayRecourceModel alloc] init];
//                        dispalyModel.src = [dict objectForKey:@"url"]?:@"";
//                        model.display_resources = @[dispalyModel];
//
//
//                        [[SDWebImageDownloader sharedDownloader] downloadImageWithURL:[NSURL URLWithString:model.display_url] options:0 progress:^(NSInteger receivedSize, NSInteger expectedSize, NSURL * _Nullable targetURL) {
//
//                        } completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error, BOOL finished) {
//                            if(finished){
//                              [[SDImageCache sharedImageCache]  storeImage:image forKey:model.display_url toDisk:YES completion:^{
//                                  dispatch_async(dispatch_get_main_queue(), ^{
//                                      [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:model.owerDict contentText:model.contentText editContentText:model.contentText display_resources:@[@{@"src":model.display_url}] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list];
//                                      [self.activeArray removeObjectAtIndex:0];
//                                      [weakself.activeArray insertObject:model atIndex:0];
//                                      [weakself.tableView reloadData];
//                                  });
//                                }];
//                                if(error){
//                                    [weakself analyzePorReelURL:url];
//                                }
//                            }
//                        }];
//
//
//                    }else if (tempArrayImage.count > 1){
//                        model.__typename = @"GraphSidecar";
//
//                        NSDictionary *dict = tempArrayImage.lastObject;
//                        model.display_url = [dict objectForKey:@"url"];
//                        DDRepostdisplayRecourceModel *dispalyModel = [[DDRepostdisplayRecourceModel alloc] init];
//                        dispalyModel.src = [dict objectForKey:@"url"]?:@"";
//                        model.display_resources = @[dispalyModel];
//
//                        [[SDWebImagePrefetcher sharedImagePrefetcher] prefetchURLs:tempArrayImage progress:^(NSUInteger noOfFinishedUrls, NSUInteger noOfTotalUrls) {
//
//                            } completed:^(NSUInteger noOfFinishedUrls, NSUInteger noOfSkippedUrls) {
//                                dispatch_async(dispatch_get_main_queue(), ^{
//                                    [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:dict[@"owner"] contentText:model.contentText editContentText:model.contentText display_resources:dict[@"display_resources"] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list];
//                                    [weakself.activeArray insertObject:model atIndex:0];
//                                    [weakself.tableView reloadData];
//                                });
//                            }];
//
//                    }else{
//
//                    }
                }else{
                    if(tempArrayImage.count == 0){
                        if(tempArrayvideo.count == 1){
                            model.__typename = @"GraphVideo";
                            NSDictionary *dict = tempArrayvideo.lastObject;
                            model.video_url = [dict objectForKey:@"contentUrl"];
                            DDRepostdisplayRecourceModel *dispalyModel = [[DDRepostdisplayRecourceModel alloc] init];
                            dispalyModel.src = [dict objectForKey:@"thumbnailUrl"]?:@"";
                            model.display_resources = @[dispalyModel];
                            
                            [[DDAnalyzeTool shareInstance] track:@"ins_download_star" properties:@{@"site": self.ins_url_trackType}];
                            
                                NSString *fullPath = [[DDCacheTool shareInstance] fullPath:model.video_url];
                                
                                NSFileManager *fileManager = [NSFileManager defaultManager];
                                BOOL isDir = NO;
                                // fileExistsAtPath 判断一个文件或目录是否有效，isDirectory判断是否一个目录
                                BOOL existed = [fileManager fileExistsAtPath:fullPath isDirectory:&isDir];
                                
                                if(existed){
                                    [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:model.owerDict contentText:model.contentText editContentText:model.contentText display_resources:@[@{@"src":dispalyModel.src}] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                                    [weakself.activeArray insertObject:model atIndex:0];
                                    [weakself.tableView reloadData];
                                    [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{@"site": self.ins_url_trackType}];
                                    return;
                                }else{
                                    AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
                                    NSURL *urlNew = [NSURL URLWithString:model.video_url];
                                    NSURLRequest *request = [NSURLRequest requestWithURL:urlNew];
                                    NSURLSessionDownloadTask *task =[manager downloadTaskWithRequest:request progress:^(NSProgress * _Nonnull downloadProgress) {
                                        
                                     } destination:^NSURL * _Nonnull(NSURL * _Nonnull targetPath, NSURLResponse * _Nonnull response) {
                                      
                                         return [NSURL fileURLWithPath:fullPath];
                                  } completionHandler:^(NSURLResponse * _Nonnull response, NSURL * _Nullable filePath, NSError * _Nullable error) {
                                      if(!error){
                                          dispatch_async(dispatch_get_main_queue(), ^{
                                              [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:model.owerDict contentText:model.contentText editContentText:model.contentText display_resources:@[@{@"src":dispalyModel.src}] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                                              [weakself.activeArray insertObject:model atIndex:0];
                                              [weakself.tableView reloadData];
                                              [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{@"site": self.ins_url_trackType}];
                                          });
                                      }else{
                                          [weakself analyzePorReelURL:url];
                                          [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{@"site": self.ins_url_trackType}];
                                      }
                                  }];
                                    [task resume];
                                }
                        }else{
                            [self analyzePorReelURL:url];
                        }
                    }else{
                        [self analyzePorReelURL:url];
                    }
                }
            }
        }
            if(!model.__typename){
                [self analyzePorReelURL:url];
            }
        }else{
            [self analyzePorReelURL:url];
        }
}
-(void)localAnalyza_error:(NSError *)error linkUrl:(NSString *)url{
    __weak typeof(self)weakself = self;
    dispatch_async(dispatch_get_main_queue(), ^{
        [weakself analyzePorReelURL:url];
    });
    
}
#pragma mark -- 登陆后ins接口解析

-(void)loginInsRequest:(NSString *)url{
    __weak typeof(self)weakself = self;
    if([[NSUserDefaults standardUserDefaults] boolForKey:USER_INS_login]){
        NSDate *startTime = [NSDate date];
        [[DDAnalyzeTool shareInstance] track:@"ins_start_resolve_loginapi" properties:@{@"site": self.ins_url_trackType}];
        [[DDINSServerAnalyzeTool_Login shareInstance] analyzeUrl:url loginNetAnalyzeRequest:^(BOOL success, DDRepostModel * _Nullable model) {
            [[DDAnalyzeTool shareInstance] track:@"ins_resolve_time_loginapi" properties:@{@"timing": [NSString stringWithFormat:@"%ld",(long)(-[startTime timeIntervalSinceNow])]}];
            if(success){
                [[DDAnalyzeTool shareInstance] track:@"ins_resolve_success_loginapi" properties:@{@"site": self.ins_url_trackType}];
                [weakself handleCommentModel:model url:url];
            }else{
                [[DDAnalyzeTool shareInstance] track:@"ins_resolve_fail_loginapi" properties:@{@"site": self.ins_url_trackType}];
                [[DDAnalyzeTool shareInstance] track:@"ins_resolve_fail_loginapi" properties:@{@"islink": self.ins_url_string}];
                [weakself loginAnalyzelinkUrl:url];
            }
        }];
    }else{
        [self LoginWebView:url];
    }
}

#pragma mark -- 登陆解析
-(void)loginAnalyzelinkUrl:(NSString *)url{
    [[DDAnalyzeTool shareInstance] track:@"ins_start_resolve_login" properties:@{@"site": self.ins_url_trackType}];
    self.login_repostModel = [[DDRepostModel alloc] init];
    self.recieveTimes = 0;
    NSURL *load_url = [NSURL URLWithString:url];
    NSURLRequest *request = [NSURLRequest requestWithURL:load_url];
    [self.webView loadRequest:request];

}

- (void)webView:(WKWebView *)webView didFinishNavigation:(WKNavigation *)navigation {
    if(self.is_ins_login && [[NSUserDefaults standardUserDefaults] boolForKey:USER_INS_login]){
        NSString *jsFilePath = [[NSBundle mainBundle] pathForResource:@"ins" ofType:@"js"];
        NSString *jsContent = [NSString stringWithContentsOfFile:jsFilePath encoding:NSUTF8StringEncoding error:nil];
        [webView evaluateJavaScript:jsContent completionHandler:^(id result, NSError *error) { }];
        [self performSelector:@selector(loginAnalyzeTimeout) withObject:nil afterDelay:60.00];
    }
}
-(void)loginAnalyzeTimeout{
    [self.webView stopLoading];
    [self anylazeError];
}
-(void)webView:(WKWebView *)webView didFailNavigation:(WKNavigation *)navigation withError:(NSError *)error{
    [[DDAnalyzeTool shareInstance] track:@"ins_resolve_fail_login" properties:@{@"site": self.ins_url_trackType}];
    __weak typeof(self)weakself =self;
    self.isLoading = NO;
    [UIView animateWithDuration:1.0 animations:^{
        weakself.wrong_View.frame = CGRectMake(20, StatusBar_Height, SCREENW-40, 100);
    } completion:^(BOOL finished) {
        dispatch_async(dispatch_get_main_queue(), ^{
            if(weakself.repostRefreshTableViewCell){
              [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
                weakself.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
                weakself.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
                weakself.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
                weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
                                  
            }
        });
      dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [UIView animateWithDuration:1.0 animations:^{
                weakself.wrong_View.frame = CGRectMake(20, -100, SCREENW-40, 100);
                            } completion:^(BOOL finished) {}];
                    });
        
    }];
    
}
- (void)webView:(WKWebView *)webView didFailProvisionalNavigation:(null_unspecified WKNavigation *)navigation withError:(NSError *)error{
    [[DDAnalyzeTool shareInstance] track:@"ins_resolve_fail_login" properties:@{@"site": self.ins_url_trackType}];
    __weak typeof(self)weakself =self;
    self.isLoading = NO;
    [UIView animateWithDuration:1.0 animations:^{
        weakself.wrong_View.frame = CGRectMake(20, StatusBar_Height, SCREENW-40, 100);
    } completion:^(BOOL finished) {
        dispatch_async(dispatch_get_main_queue(), ^{
            if(weakself.repostRefreshTableViewCell){
              [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
                weakself.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
                weakself.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
                weakself.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
                weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
                                  
            }
        });
      dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [UIView animateWithDuration:1.0 animations:^{
                weakself.wrong_View.frame = CGRectMake(20, -100, SCREENW-40, 100);
                            } completion:^(BOOL finished) {}];
                    });
        
    }];
}

-(void)webView:(WKWebView *)webView decidePolicyForNavigationResponse:(nonnull WKNavigationResponse *)navigationResponse decisionHandler:(nonnull void (^)(WKNavigationResponsePolicy))decisionHandler{
    __weak typeof(self)weakself =self;
    NSHTTPURLResponse *response = (NSHTTPURLResponse *)navigationResponse.response;
    WKHTTPCookieStore *cookirStore = webView.configuration.websiteDataStore.httpCookieStore;
    [cookirStore getAllCookies:^(NSArray<NSHTTPCookie *> * _Nonnull cookies) {
        [cookies enumerateObjectsUsingBlock:^(NSHTTPCookie * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            if([obj.name isEqualToString:@"sessionid"]){
                weakself.is_ins_login = YES;
                *stop = YES;
            };
        }];
        
        if(!weakself.is_ins_login || ![[NSUserDefaults standardUserDefaults] boolForKey:USER_INS_login]){
             WKHTTPCookieStore *cookieStore = webView.configuration.websiteDataStore.httpCookieStore;
             [cookieStore getAllCookies:^(NSArray* cookies) {
                 for (NSHTTPCookie *cookie in cookies) {
                     if ([cookie.name isEqualToString:@"sessionid"]) {
                         [cookieStore deleteCookie:cookie completionHandler:^{}];
                            break;
                        }
                 }
             }];
            __weak typeof(self)weakself = self;
            DDWebViewInsLoginViewController *VC = [[DDWebViewInsLoginViewController alloc] init];
            DDNavigationController *nav = [[DDNavigationController alloc] initWithRootViewController:VC];
            nav.modalPresentationStyle = UIModalPresentationFullScreen;
            [self presentViewController:nav animated:YES completion:^{}];
            VC.callBack = ^{
                [weakself.webView reload];
            };
            VC.closeCallBack = ^{
                [weakself pushWrongmessage];
            };
        }
    }];
    decisionHandler(WKNavigationResponsePolicyAllow);
}

#pragma mark - WKScriptMessageHandler
- (void)userContentController:(WKUserContentController *)userContentController didReceiveScriptMessage:(WKScriptMessage *)message {
    if ([message.name isEqualToString:@"consoleLogHandler"]) {
    }
    if([message.name isEqualToString:@"startReceiveData"]){
        NSDictionary *dict = [message.body mj_JSONObject];
        NSDictionary *owerDict = [[NSDictionary alloc] initWithObjects:@[dict[@"headUrl"],dict[@"userName"]] forKeys:@[@"profile_pic_url",@"username"]];
        self.login_repostModel.owerDict = owerDict;
        self.login_repostModel.owner = [DDRepostownerModel mj_objectWithKeyValues:owerDict];
        self.login_repostModel.contentText = [dict objectForKey:@"describe"];
    }
    if([message.name isEqualToString:@"sendDataJson"]){
        [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(loginAnalyzeTimeout) object:nil];
        
        NSDictionary *dict = [message.body mj_JSONObject];
        self.login_repostModel.display_url = dict[@"displayUrl"];
        self.login_repostModel.video_url = dict[@"videoUrl"];
        if(self.recieveTimes == 0){
            [self handleDataLogin:self.login_repostModel];
            self.recieveTimes++;
        }
    }
}
-(WKWebView *)webView{
    if(!_webView){
        WKUserContentController *userContentController = [[WKUserContentController alloc] init];
        WKWebViewConfiguration *configuration = [[WKWebViewConfiguration alloc] init];
        configuration.userContentController = userContentController;
        [configuration.userContentController addScriptMessageHandler:self name:@"warn"];
        [configuration.userContentController addScriptMessageHandler:self name:@"receiveJsParseResult"];
        [configuration.userContentController addScriptMessageHandler:self name:@"startReceiveData"];
        [configuration.userContentController addScriptMessageHandler:self name:@"sendBlobData"];
        [configuration.userContentController addScriptMessageHandler:self name:@"sendDataJson"];
        [configuration.userContentController addScriptMessageHandler:self name:@"reportError"];
        [configuration.userContentController addScriptMessageHandler:self name:@"endReceiveData"];
        [configuration.userContentController addScriptMessageHandler:self name:@"checkClipboard"];
        [configuration.userContentController addScriptMessageHandler:self name:@"myHandler"];
        [configuration.userContentController addScriptMessageHandler:self name:@"consoleLogHandler"];
        _webView = [[WKWebView alloc] initWithFrame:CGRectMake(0, 0, SCREENW, SCREENH) configuration:configuration];
        _webView.navigationDelegate = self;
        _webView.UIDelegate = self;
        _webView.hidden = YES;
        [self.view addSubview:_webView];
    }
    return _webView;
}

-(void)handleDataLogin:(DDRepostModel *)model{
    
    
    __weak typeof(self)weakself = self;
    if(model.display_url == 0 && model.video_url.length == 0){
        [self anylazeError];
    }else{
        [[DDAnalyzeTool shareInstance] track:@"ins_start_success_login" properties:@{@"site": self.ins_url_trackType}];
        self.login_repostModel.repostId = [NSString stringWithFormat:@"%ld",(long)[[NSDate date] timeIntervalSince1970]];
        if(model.video_url.length > 0){
            self.login_repostModel.__typename = @"GraphVideo";
            self.login_repostModel.display_resources = @[];
            self.isLoading = NO;
            NSString *fullPath = [[DDCacheTool shareInstance] fullPath:model.video_url];
            
            NSFileManager *fileManager = [NSFileManager defaultManager];
            BOOL isDir = NO;
            // fileExistsAtPath 判断一个文件或目录是否有效，isDirectory判断是否一个目录
            BOOL existed = [fileManager fileExistsAtPath:fullPath isDirectory:&isDir];
            
            if(existed){
                [self getThumbnailForDownloadedVideo:fullPath completion:^(UIImage *thumbnail) {
                    [[SDImageCache sharedImageCache] storeImage:thumbnail forKey:model.video_url toDisk:YES completion:^{}];
                }];
                [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:model.owerDict contentText:model.contentText editContentText:model.contentText display_resources:@[] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                [weakself.activeArray removeObjectAtIndex:0];
                [weakself.activeArray insertObject:model atIndex:0];
                [weakself.tableView reloadData];
                [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
                return;
            }else{
                AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
                NSURL *urlNew = [NSURL URLWithString:model.video_url];
                NSURLRequest *request = [NSURLRequest requestWithURL:urlNew];
                NSURLSessionDownloadTask *task =[manager downloadTaskWithRequest:request progress:^(NSProgress * _Nonnull downloadProgress) {
                    
                 } destination:^NSURL * _Nonnull(NSURL * _Nonnull targetPath, NSURLResponse * _Nonnull response) {
                  
                     return [NSURL fileURLWithPath:fullPath];
              } completionHandler:^(NSURLResponse * _Nonnull response, NSURL * _Nullable filePath, NSError * _Nullable error) {
                  if(!error){
                      dispatch_async(dispatch_get_main_queue(), ^{
                          [self getThumbnailForDownloadedVideo:fullPath completion:^(UIImage *thumbnail) {
                              [[SDImageCache sharedImageCache] storeImage:thumbnail forKey:model.video_url toDisk:YES completion:^{}];
                          }];
                          [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:model.owerDict contentText:model.contentText editContentText:model.contentText display_resources:@[] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                          [weakself.activeArray removeObjectAtIndex:0];
                          [weakself.activeArray insertObject:model atIndex:0];
                          [weakself.tableView reloadData];
                          [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
                      });
                  }else{
                      [weakself anylazeError];
                      [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": weakself.ins_url_trackType}];
                  }
              }];
                [task resume];
            }
        }else{
            self.login_repostModel.__typename = @"GraphImage";
            DDRepostdisplayRecourceModel *RecourceModel = [DDRepostdisplayRecourceModel mj_objectWithKeyValues:@{@"src":model.display_url}];
            self.login_repostModel.display_resources = @[RecourceModel];
            self.isLoading = NO;
            [[SDWebImageDownloader sharedDownloader] downloadImageWithURL:[NSURL URLWithString:model.display_url] options:0 progress:^(NSInteger receivedSize, NSInteger expectedSize, NSURL * _Nullable targetURL) {

            } completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error, BOOL finished) {
                if(!error){
                  [[SDImageCache sharedImageCache]  storeImage:image forKey:model.display_url toDisk:YES completion:^{
                      if(error){
                          [weakself anylazeError];
                          [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": weakself.ins_url_trackType}];
                      }else{
                          dispatch_async(dispatch_get_main_queue(), ^{
                              [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:model.owerDict contentText:model.contentText editContentText:model.contentText display_resources:@[@{@"src":model.display_url}] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                              [weakself.activeArray removeObjectAtIndex:0];
                              [weakself.activeArray insertObject:model atIndex:0];
                              [weakself.tableView reloadData];
                          });
                          [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
                      }
                    }];
                }else{
                    [weakself anylazeError];
                }
            }];
        }
    }
}

-(void)anylazeError{
    [[DDAnalyzeTool shareInstance] track:@"ins_resolve_fail_login" properties:@{@"site": self.ins_url_trackType}];
    __weak typeof(self)weakself = self;
    self.isLoading = NO;
    [UIView animateWithDuration:1.0 animations:^{
        weakself.wrong_View.frame = CGRectMake(20, StatusBar_Height, SCREENW-40, 100);
    } completion:^(BOOL finished) {
        dispatch_async(dispatch_get_main_queue(), ^{
            if(weakself.repostRefreshTableViewCell){
              [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
                weakself.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
                weakself.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
                weakself.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
                weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
            }
        });
      dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [UIView animateWithDuration:1.0 animations:^{
                weakself.wrong_View.frame = CGRectMake(20, -100, SCREENW-40, 100);
                            } completion:^(BOOL finished) {}];
                    });
        
    }];
}

- (void)getThumbnailForDownloadedVideo:(NSString *)videoFilePath completion:(void (^)(UIImage *thumbnail))completion {
    NSURL *videoURL = [NSURL fileURLWithPath:videoFilePath];
    AVURLAsset *asset = [[AVURLAsset alloc] initWithURL:videoURL options:nil];
    AVAssetImageGenerator *imageGenerator = [[AVAssetImageGenerator alloc] initWithAsset:asset];
    imageGenerator.appliesPreferredTrackTransform = YES;
    CMTime time = CMTimeMakeWithSeconds(5.0, 600); // 获取第5秒的帧
    [imageGenerator generateCGImagesAsynchronouslyForTimes:@[[NSValue valueWithCMTime:time]] completionHandler:^(CMTime requestedTime, CGImageRef image, CMTime actualTime, AVAssetImageGeneratorResult result, NSError *error) {
        if (result == AVAssetImageGeneratorSucceeded) {
            UIImage *thumbnail = [UIImage imageWithCGImage:image];
            completion(thumbnail);
        } else {
            completion(nil);
        }
    }];
}


#pragma mark --  刷新界面
-(void)completeReloadTableView:(DDRepostModel *)model{
    [[DDBurialPoint shared] coreAction:@"ins_repost_getnew_success"];
    self.isLoading = NO;
    [self.activeArray removeObjectAtIndex:0];
    [self.activeArray insertObject:model atIndex:0];
    [self.tableView reloadData];
 
}

//Review popup
-(void)ReviewPopup{
    NSLog(@"analyzeSuccessTimes%ld",(long)DDUserDeafultTool.analyzeSuccessTimes);
    if(DDUserDeafultTool.analyzeSuccessTimes%3 == 1){
        dispatch_async(dispatch_get_main_queue(), ^{
            [SKStoreReviewController requestReview];
        });
    }
}

//


-(void)LoginWebView:(NSString *)urlString{
    
    __weak typeof(self)weakself = self;
    DDWebViewInsLoginViewController *VC = [[DDWebViewInsLoginViewController alloc] init];
    DDNavigationController *nav = [[DDNavigationController alloc] initWithRootViewController:VC];
    nav.modalPresentationStyle = UIModalPresentationFullScreen;
    [[DDKitTool getMainWindow].rootViewController  presentViewController:nav animated:YES completion:^{}];
    VC.callBack = ^{
        NSDate *startTime = [NSDate date];
        [[DDAnalyzeTool shareInstance] track:@"ins_start_resolve_loginapi" properties:@{@"site": self.ins_url_trackType}];
        [[DDINSServerAnalyzeTool_Login shareInstance] analyzeUrl:urlString loginNetAnalyzeRequest:^(BOOL success, DDRepostModel * _Nullable model) {
            [[DDAnalyzeTool shareInstance] track:@"ins_resolve_time_loginapi" properties:@{@"timing": [NSString stringWithFormat:@"%ld",(long)(-[startTime timeIntervalSinceNow])]}];
            if(success){
                [[DDAnalyzeTool shareInstance] track:@"ins_resolve_success_loginapi" properties:@{@"site": self.ins_url_trackType}];
                [weakself handleCommentModel:model url:urlString];
            }else{
                [[DDAnalyzeTool shareInstance] track:@"ins_resolve_fail_loginapi" properties:@{@"site": self.ins_url_trackType}];
                [[DDAnalyzeTool shareInstance] track:@"ins_resolve_fail_loginapi" properties:@{@"islink": self.ins_url_string}];
                [weakself loginAnalyzelinkUrl:urlString];
            }
        }];
    };
    VC.closeCallBack = ^{
        [weakself pushWrongmessage];
    };
}

-(void)handleCommentModel:(DDRepostModel *)model url:(NSString *)url{
    __weak typeof(self)weakself = self;
    self.isLoading = NO;
    [self.activeArray removeObjectAtIndex:0];
    if([model.__typename isEqualToString:@"GraphSidecar"]){
        NSMutableArray *tempImages_array = [[NSMutableArray alloc] init];
        NSMutableArray *tempVideo_array = [[NSMutableArray alloc] init];
        for (NSDictionary *dict in  model.media_Array){
            DDRepostDetaiMedialModel *model = [DDRepostDetaiMedialModel mj_objectWithKeyValues:dict];
            if([model.__typename isEqualToString:@"GraphImage"]){
                [tempImages_array addObject:[NSURL URLWithString:model.display_url]];
            }else if ([model.__typename isEqualToString:@"GraphVideo"]){
                [tempVideo_array addObject:model.video_url];
            }
        }
        
        if(tempVideo_array.count > 0){
            [self downloadVideos:tempVideo_array WithURL:url completion:^{
                [[SDWebImagePrefetcher sharedImagePrefetcher] prefetchURLs:tempImages_array progress:^(NSUInteger noOfFinishedUrls, NSUInteger noOfTotalUrls) {
                  
                    } completed:^(NSUInteger noOfFinishedUrls, NSUInteger noOfSkippedUrls) {
                        dispatch_async(dispatch_get_main_queue(), ^{
                            if(noOfSkippedUrls == 0){
                                [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:[model.owner mj_keyValues] contentText:model.contentText editContentText:model.contentText display_resources:model.display_resources_array updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId             display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                                [weakself.activeArray insertObject:model atIndex:0];
                                [weakself.tableView reloadData];
                                [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": self.ins_url_trackType}];
                                DDUserDeafultTool.analyzeSuccessTimes++;
                            }else{
                                [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": self.ins_url_trackType}];
                                [weakself anylazeError];
                            }
                        });
                      }];
            }];
        }else{
            [[SDWebImagePrefetcher sharedImagePrefetcher] prefetchURLs:tempImages_array progress:^(NSUInteger noOfFinishedUrls, NSUInteger noOfTotalUrls) {
              
                } completed:^(NSUInteger noOfFinishedUrls, NSUInteger noOfSkippedUrls) {
                    dispatch_async(dispatch_get_main_queue(), ^{
                      
                        if(noOfSkippedUrls == 0){
                            [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:[model.owner mj_keyValues] contentText:model.contentText editContentText:model.contentText display_resources:model.display_resources_array updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                            [weakself.activeArray insertObject:model atIndex:0];
                            [weakself.tableView reloadData];
                            [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": self.ins_url_trackType}];
                            DDUserDeafultTool.analyzeSuccessTimes++;
                        }else{
                            [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": self.ins_url_trackType}];
                            [weakself anylazeError];
                        }
                    });
                                  
                  }];
        }
    }else if ([model.__typename isEqualToString:@"GraphImage"]){
                [[SDWebImageDownloader sharedDownloader] downloadImageWithURL:[NSURL URLWithString:model.display_url] options:0 progress:^(NSInteger receivedSize, NSInteger expectedSize, NSURL * _Nullable targetURL) {

                } completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error, BOOL finished) {

                   
                        if(error){
                            [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": self.ins_url_trackType}];
                            [weakself anylazeError];
                        }else{
                            dispatch_async(dispatch_get_main_queue(), ^{
                                [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:[model.owner mj_keyValues] contentText:model.contentText editContentText:model.contentText display_resources:model.display_resources_array updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                                [weakself.activeArray insertObject:model atIndex:0];
                                [weakself.tableView reloadData];
                            });
                            [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": self.ins_url_trackType}];
                            DDUserDeafultTool.analyzeSuccessTimes++;
                            [[SDImageCache sharedImageCache]  storeImage:image forKey:model.display_url toDisk:YES completion:^{
                                
                              }];
                            
                        }
                }];
        
    }else if ([model.__typename isEqualToString:@"GraphVideo"]){
        NSString *fullPath = [[DDCacheTool shareInstance] fullPath:model.video_url];
        
        NSFileManager *fileManager = [NSFileManager defaultManager];
        BOOL isDir = NO;
        // fileExistsAtPath 判断一个文件或目录是否有效，isDirectory判断是否一个目录
        BOOL existed = [fileManager fileExistsAtPath:fullPath isDirectory:&isDir];
        
        if(existed){
            [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": self.ins_url_trackType}];
            DDUserDeafultTool.analyzeSuccessTimes++;
            [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:[model.owner mj_keyValues] contentText:model.contentText editContentText:model.contentText display_resources:model.display_resources_array updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:self.ins_url_string];
            [self.activeArray insertObject:model atIndex:0];
            [self.tableView reloadData];
            return;
        }else{
            AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
            NSURL *urlNew = [NSURL URLWithString:model.video_url];
            NSURLRequest *request = [NSURLRequest requestWithURL:urlNew];
            NSURLSessionDownloadTask *task =[manager downloadTaskWithRequest:request progress:^(NSProgress * _Nonnull downloadProgress) {
                
             } destination:^NSURL * _Nonnull(NSURL * _Nonnull targetPath, NSURLResponse * _Nonnull response) {
              
                 return [NSURL fileURLWithPath:fullPath];
          } completionHandler:^(NSURLResponse * _Nonnull response, NSURL * _Nullable filePath, NSError * _Nullable error) {
            
              if(!error){
                  dispatch_async(dispatch_get_main_queue(), ^{
                      [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:[model.owner mj_keyValues] contentText:model.contentText editContentText:model.contentText display_resources:model.display_resources_array updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
                      [weakself.activeArray insertObject:model atIndex:0];
                      [weakself.tableView reloadData];
                  });
                  [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": self.ins_url_trackType}];
                  DDUserDeafultTool.analyzeSuccessTimes++;
              }else{
                  [weakself anylazeError];
                  [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": @"other"}];
                 
              }
          }];
            [task resume];
        }
    }
}
@end
