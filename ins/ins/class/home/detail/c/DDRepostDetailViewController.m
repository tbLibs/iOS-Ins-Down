//
//  DDRepostDetailViewController.m
//  ins
//
//  Created by DaVinci on 2023/7/31.
//

#import "DDRepostDetailViewController.h"
#import "DDRepostDetailTableViewCell_style_0.h"
#import "DDRepostDetailTableViewCell_style_1.h"
#import "DDRepostDetailTableViewCell_style_2.h"
#import "DDRepostDetaiMedialModel.h"

#import "DDRepostDetailHeader.h"


#import "DDRepostDetailMoreSetViewController.h"
#import "DDRepostDetailModal.h"

#import "DDContentRepostingViewController.h"
#import "DDRepostDetailProcessingViewController.h"
#import <Photos/Photos.h>
#import "DDPhotoAuthorizationViewController.h"

#import "DDshceduleTimeViewController.h"
#import "DDEditCaptionViewController.h"


#import <StoreKit/StoreKit.h>
@interface DDRepostDetailViewController ()<UITableViewDelegate,UITableViewDataSource,UIViewControllerTransitioningDelegate>
@property (nonatomic, strong) UIButton *Schedule_Btn;
@property (nonatomic, strong) UIButton *repost_Btn;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataArray;

/// banner广告
@property (nonatomic, strong) GADBannerView *bannerView;


@property (nonatomic, strong)  DDRepostDetailHeader *headView;


//@property (nonatomic, assign) WarterMarkStyle WarterMarkStyle;
//@property (nonatomic, assign) MarkPositionStyle MarkPositionStyle;

@property (nonatomic, assign) BOOL isAutoCopy;
@property (nonatomic, copy) NSString *captions_string;

@property (nonatomic, assign) NSInteger select_idx;

//@property (nonatomic, strong)  DDRepostDetailTableViewCell_style_1 *DetailTableViewCell_style_1;
@end

@implementation DDRepostDetailViewController
-(void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    [[ThinkingAnalyticsSDK sharedInstance] track:@"enter_respot"];
    [[DDBurialPoint shared] pageName:@"insios_repost_postdetail"];
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.navigationItem.title = self.repostModel.owner.username;
    [[JTNavigationLeftView shareManager] initWithTitle:nil andImage:[UIImage imageNamed:@"back_dark"] andNavi:self andSEL:@selector(back)];
    [self initData];
    [self initUI];
    [self configBannerView:DDVipTool.isVip];
    // 订阅成功的通知
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(vipSuccess) name:USER_IAP_Success object:nil];
//    self.navigationController?.interactivePopGestureRecognizer?.isEnabled = false
    [self.navigationController.interactivePopGestureRecognizer setEnabled:NO];
}

/// 订阅成功
- (void)vipSuccess {
    [self configBannerView:YES];
}

- (void)configBannerView:(BOOL)isVip {
    if (isVip) {
        if (self.bannerView != nil) {
            [self.bannerView removeFromSuperview];
            
            [self.Schedule_Btn mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.left.equalTo(self.view).offset(20);
                make.bottom.equalTo(self.view).offset(-TabBar_Bottom);
                make.height.mas_equalTo(54);
                make.width.mas_equalTo((SCREENW-40)*0.4);
            }];
            
            [self.repost_Btn mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.right.equalTo(self.view).offset(-20);
                make.bottom.equalTo(self.view).offset(-TabBar_Bottom);
                make.height.mas_equalTo(54);
                make.width.mas_equalTo((SCREENW-40)*0.6);
            }];
            
            [self.tableView mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.top.equalTo(self.headView.mas_bottom);
                make.left.right.equalTo(self.view);
                make.bottom.equalTo(self.repost_Btn.mas_top);
            }];
            
        }
    } else {
        [self.view addSubview:self.bannerView];
        
        [self.bannerView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.bottom.equalTo(self.view).offset(-TabBar_Bottom);
            make.centerX.equalTo(self.view);
            make.size.mas_equalTo(CGSizeMake(self.bannerView.adSize.size.width, self.bannerView.adSize.size.height));
        }];
        
        [self.Schedule_Btn mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.view).offset(20);
            make.bottom.equalTo(self.bannerView.mas_top);
            make.height.mas_equalTo(54);
            make.width.mas_equalTo((SCREENW-40)*0.4);
        }];
        
        [self.repost_Btn mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.right.equalTo(self.view).offset(-20);
            make.bottom.equalTo(self.bannerView.mas_top);
            make.height.mas_equalTo(54);
            make.width.mas_equalTo((SCREENW-40)*0.6);
        }];
        
        [self.tableView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.headView.mas_bottom);
            make.left.right.equalTo(self.view);
            make.bottom.equalTo(self.repost_Btn.mas_top);
        }];
        
    }
}


-(void)back{
    [super back];
    [[DDTapBackInterstitialManager shared] showAd];
    [self.navigationController popViewControllerAnimated:YES];
}
-(void)initUI{
    __weak typeof(self)weakself = self;
    [self.view addSubview:self.headView];
    self.headView.callBack = ^(NSInteger index) {
        weakself.select_idx = index;
        
    };
    
    self.bannerView = [[GADBannerView alloc] init];
    self.bannerView.backgroundColor = [UIColor colorWithHexString:@"#232323"];
    self.bannerView.adSize = GADCurrentOrientationAnchoredAdaptiveBannerAdSizeWithWidth(kScreenWidth);
    self.bannerView.adUnitID = ADBannerid;
    GADRequest *request = [GADRequest request];
    [self.bannerView loadRequest:request];
    
    [self.view addSubview:self.bannerView];
    [self.bannerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.view).offset(-TabBar_Bottom);
        make.centerX.equalTo(self.view);
        make.size.mas_equalTo(CGSizeMake(self.bannerView.adSize.size.width, DDVipTool.isVip ? 0 : self.bannerView.adSize.size.height));
    }];
    
    
    [self.view addSubview:self.Schedule_Btn];
    [self.Schedule_Btn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(20);
        make.bottom.equalTo(self.bannerView.mas_top);
        make.height.mas_equalTo(54);
        make.width.mas_equalTo((SCREENW-40)*0.4);
    }];
    
    
    [self.view addSubview:self.repost_Btn];
    [self.repost_Btn mas_makeConstraints:^(MASConstraintMaker *make) {
        //        make.left.equalTo(self.view).offset(20);
        make.right.equalTo(self.view).offset(-20);
        make.bottom.equalTo(self.bannerView.mas_top);
        make.height.mas_equalTo(54);
        make.width.mas_equalTo((SCREENW-40)*0.6);
    }];
    
    [self.view addSubview:self.tableView];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.headView.mas_bottom);
        make.left.right.equalTo(self.view);
        make.bottom.equalTo(self.repost_Btn.mas_top);
    }];
    
    [self.Schedule_Btn sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
        DDshceduleTimeViewController *VC = [[DDshceduleTimeViewController alloc] init];
        VC.repostModel = weakself.repostModel;
        VC.shceduleTimeType = add_shceduleTimeType;
        [weakself.navigationController pushViewController:VC animated:YES];
        VC.callBack = ^{
            [weakself.view makeToast:STRING(@"Toast_RepostScheduled") duration:3.0 position:CSToastPositionCenter];
        };
        
        [[ThinkingAnalyticsSDK sharedInstance] track:@"click_scheduie"];
        [[DDBurialPoint shared] coreAction:@"ins_repost_scheduled"];
    }];
    
    
    [self.repost_Btn sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
        DDContentRepostingViewController *Vc = [[DDContentRepostingViewController alloc] init];
        Vc.callBack = ^{
            [weakself photoAuthorization];
            [[ThinkingAnalyticsSDK sharedInstance] track:@"disclaimer_dialog_agree"];
        };
        [weakself presentViewController:Vc animated:YES completion:^{}];
        if(weakself.repostType == 1){
            if( weakself.headView.markPositionStyle == MarkPosition_NoWatermark){
                [[DDAnalyzeTool shareInstance] track:@"repost_success_scheduie" properties:@{@"site":@"no watermark"}];
            }else{
                [[DDAnalyzeTool shareInstance] track:@"repost_success_scheduie" properties:@{@"site":@"watermark"}];
            }
        }else{
            [[ThinkingAnalyticsSDK sharedInstance] track:@"click_respot"];
        }
        
    }];
    
}
-(void)repost{
    //    [[DDDataBaseTool shareInstance] UpdaterepostStuate:@2 repostId:self.repostModel.repostId];
    //    DDRepostDetaiMedialModel *model = self.dataArray[self.select_idx];
    //    if([model.__typename isEqualToString:@"GraphVideo"] || [model.__typename isEqualToString:@"video"]){
    //        NSString *fullPath = [[DDCacheTool shareInstance] fullPath:model.display_url];
    //        NSString *topPath = [[DDCacheTool shareInstance] repostedfullPath:model.display_url];
    //        [[DDCacheTool shareInstance] moveItemAtPath:fullPath toPath:topPath overwrite:YES error:nil];
    //    }
    
    [[DDBurialPoint shared] coreAction:@"ins_repost_post"];
    
    NSString *repostStr = @"";
    if( self.headView.markPositionStyle == MarkPosition_NoWatermark){
        repostStr = @"no watermark";
    }else{
        repostStr = @"watermark";
    }
    
    switch (self.inslinktype) {
        case insLinkType_other:
        {
            [[DDAnalyzeTool shareInstance] track:@"repost_start" properties:@{ @"site": @"reel",@"state": repostStr}];
        }
            break;
        case insLinkType_post:
        {
            [[DDAnalyzeTool shareInstance] track:@"repost_start" properties:@{ @"site": @"reel",@"state": repostStr}];
        }
            break;
        case insLinkType_reel:
        {
            [[DDAnalyzeTool shareInstance] track:@"repost_start" properties:@{ @"site": @"reel",@"state": repostStr}];
        }
            break;
        case insLinkType_story:
        {
            [[DDAnalyzeTool shareInstance] track:@"repost_start" properties:@{ @"site": @"reel",@"state": repostStr}];
        }
            break;
            
        default:
            break;
    }
    
    __weak typeof(self)weakself = self;
    if(self.isAutoCopy){
        UIPasteboard *pasteboard = [UIPasteboard generalPasteboard];
        pasteboard.string = self.captions_string;
    }
    NSURL *instagramURL = [NSURL URLWithString:@"instagram://library?AssetPath=assets-library"];
    if ([[UIApplication sharedApplication] canOpenURL:instagramURL]) {
        [[UIApplication sharedApplication] openURL:instagramURL options:@{}  completionHandler:^(BOOL success) {
            [[DDDataBaseTool shareInstance] UpdaterepostStuate:@2 repostId:weakself.repostModel.repostId];
            NSString *repostStr = @"";
            if( weakself.headView.markPositionStyle == MarkPosition_NoWatermark){
                repostStr = @"no watermark";
            }else{
                repostStr = @"watermark";
            }
            if(success){
                //评价
                if(DDUserDeafultTool.repostSuccessTimes == 0){
                    [SKStoreReviewController requestReview];
                }
                DDUserDeafultTool.repostSuccessTimes ++;
                
                
                switch (weakself.inslinktype) {
                    case insLinkType_other:
                    {
                        [[DDAnalyzeTool shareInstance] track:@"repost_success" properties:@{ @"site": @"reel",@"state": repostStr}];
                    }
                        break;
                    case insLinkType_post:
                    {
                        [[DDAnalyzeTool shareInstance] track:@"repost_success" properties:@{ @"site": @"reel",@"state": repostStr}];
                    }
                        break;
                    case insLinkType_reel:
                    {
                        [[DDAnalyzeTool shareInstance] track:@"repost_success" properties:@{ @"site": @"reel",@"state": repostStr}];
                    }
                        break;
                    case insLinkType_story:
                    {
                        [[DDAnalyzeTool shareInstance] track:@"repost_success" properties:@{ @"site": @"reel",@"state": repostStr}];
                    }
                        break;
                        
                    default:
                        break;
                }
                
            }else{
                switch (weakself.inslinktype) {
                    case insLinkType_other:
                    {
                        [[DDAnalyzeTool shareInstance] track:@"repost_fail" properties:@{ @"site": @"reel",@"state": repostStr}];
                    }
                        break;
                    case insLinkType_post:
                    {
                        [[DDAnalyzeTool shareInstance] track:@"repost_fail" properties:@{ @"site": @"reel",@"state": repostStr}];
                    }
                        break;
                    case insLinkType_reel:
                    {
                        [[DDAnalyzeTool shareInstance] track:@"repost_fail" properties:@{ @"site": @"reel",@"state": repostStr}];
                    }
                        break;
                    case insLinkType_story:
                    {
                        [[DDAnalyzeTool shareInstance] track:@"repost_fail" properties:@{ @"site": @"reel",@"state": repostStr}];
                    }
                        break;
                        
                    default:
                        break;
                }
            }
        }];
    }
}
-(void)initData{
    self.isAutoCopy = YES;
    self.captions_string = self.repostModel.contentText;
    
    if([_repostModel.__typename isEqualToString:@"GraphSidecar"]){
        for (NSDictionary *dict in self.repostModel.media_Array){
            DDRepostDetaiMedialModel *model = [DDRepostDetaiMedialModel mj_objectWithKeyValues:dict[@"node"]];
            if([model.__typename isEqualToString:@"GraphVideo"]){
                model.display_url = model.video_url;
            }else if ([model.__typename isEqualToString:@"GraphImage"]){
                
            }
            [self.dataArray addObject:model];
        }
    }else if ([_repostModel.__typename isEqualToString:@"GraphImage"]){
        NSDictionary *dict = [[NSDictionary alloc] initWithObjectsAndKeys:@"GraphImage",@"__typename",_repostModel.display_url,@"display_url", nil];
        DDRepostDetaiMedialModel *model = [DDRepostDetaiMedialModel mj_objectWithKeyValues:dict];
        [self.dataArray addObject:model];
    }else if ([_repostModel.__typename isEqualToString:@"GraphVideo"]){
        NSDictionary *dict = [[NSDictionary alloc] initWithObjectsAndKeys:@"GraphVideo",@"__typename",_repostModel.video_url,@"display_url", nil];
        DDRepostDetaiMedialModel *model = [DDRepostDetaiMedialModel mj_objectWithKeyValues:dict];
        [self.dataArray addObject:model];
    }else if ([_repostModel.__typename isEqualToString:@"story"]){
        
        for (NSDictionary *dict in _repostModel.media_list) {
            if([dict[@"media_type"] isEqualToString:@"Carousel"]){
                
                if([dict[@"media_url"] isKindOfClass:[NSArray class]]){
                    
                    for (NSString *url_string in dict[@"media_url"]) {
                        if([url_string containsString:@".mp4"]){
                            NSDictionary *dictT = [[NSDictionary alloc] initWithObjectsAndKeys:url_string,@"display_url",@"GraphVideo",@"__typename", nil];
                            DDRepostDetaiMedialModel *model = [DDRepostDetaiMedialModel mj_objectWithKeyValues:dictT];
                            [self.dataArray addObject:model];
                        }else{
                            NSDictionary *dictT = [[NSDictionary alloc] initWithObjectsAndKeys:url_string,@"display_url",@"GraphImage",@"__typename", nil];
                            DDRepostDetaiMedialModel *model = [DDRepostDetaiMedialModel mj_objectWithKeyValues:dictT];
                            [self.dataArray addObject:model];
                        }
                        
                    }
                }
            }else if ([dict[@"media_type"] isEqualToString:@"Post-Video"]){
                NSDictionary *dictT = [[NSDictionary alloc] initWithObjectsAndKeys:dict[@"media_url"],@"display_url",@"GraphVideo",@"__typename", nil];
                DDRepostDetaiMedialModel *model = [DDRepostDetaiMedialModel mj_objectWithKeyValues:dictT];
                [self.dataArray addObject:model];
            }else{
                
                if ([[NSString sui_stringFromObject:dict[@"media_type"]] containsString:@"Image"] ) {
                    NSDictionary *dictT = [[NSDictionary alloc] initWithObjectsAndKeys:dict[@"media_url"],@"display_url",@"GraphImage",@"__typename", nil];
                    DDRepostDetaiMedialModel *model = [DDRepostDetaiMedialModel mj_objectWithKeyValues:dictT];
                    [self.dataArray addObject:model];
                }else if ([[NSString sui_stringFromObject:dict[@"media_type"]] containsString:@"Video"]){
                    NSDictionary *dictT = [[NSDictionary alloc] initWithObjectsAndKeys:dict[@"media_url"],@"display_url",@"GraphVideo",@"__typename", nil];
                    DDRepostDetaiMedialModel *model = [DDRepostDetaiMedialModel mj_objectWithKeyValues:dictT];
                    [self.dataArray addObject:model];
                }else{
                    NSDictionary *dictT = [[NSDictionary alloc] initWithObjectsAndKeys:dict[@"media_url"],@"display_url",dict[@"media_type"],@"__typename", nil];
                    DDRepostDetaiMedialModel *model = [DDRepostDetaiMedialModel mj_objectWithKeyValues:dictT];
                    [self.dataArray addObject:model];
                }
                
            }
            
            
        }
        
    }
}
-(NSMutableArray *)dataArray{
    if(!_dataArray){
        _dataArray = [[NSMutableArray alloc] init];
    }
    return _dataArray;
}

-(UIButton *)Schedule_Btn{
    if(!_Schedule_Btn){
        _Schedule_Btn = [UIButton buttonWithType:UIButtonTypeCustom];
        _Schedule_Btn.titleLabel.font = [UIFont fontWithName:@"Poppins-Medium" size:18];
        _Schedule_Btn.titleLabel.adjustsFontSizeToFitWidth = YES;
        [_Schedule_Btn setImage:[UIImage imageNamed:@"repostDetail_time"] forState:UIControlStateNormal];
        [_Schedule_Btn setTitle:STRING(@"RepostVideo_Detail_Schedule") forState:UIControlStateNormal];
        [_Schedule_Btn setTitleColor:[UIColor colorWithHexString:@"#FFFFFF"] forState:UIControlStateNormal];
        
        [_Schedule_Btn setTitleEdgeInsets:UIEdgeInsetsMake(0, 10, 0, 0)];
        _Schedule_Btn.backgroundColor = [UIColor colorWithHexString:@"#2AF0A5"];
        _Schedule_Btn.layer.cornerRadius = 10;
        _Schedule_Btn.layer.maskedCorners =  kCALayerMinXMinYCorner |kCALayerMinXMaxYCorner;
    }
    return _Schedule_Btn;
}
- (UIButton *)repost_Btn{
    if(!_repost_Btn){
        _repost_Btn = [UIButton buttonWithType:UIButtonTypeCustom];
        _repost_Btn.titleLabel.font = [UIFont fontWithName:@"Poppins-Medium" size:18];
        _repost_Btn.titleLabel.adjustsFontSizeToFitWidth = YES;
        [_repost_Btn setImage:[UIImage imageNamed:@"repostDetail_post"] forState:UIControlStateNormal];
        [_repost_Btn setTitle:STRING(@"RepostVideo_Detail_Repost") forState:UIControlStateNormal];
        [_repost_Btn setTitleColor:[UIColor colorWithHexString:@"#FFFFFF"] forState:UIControlStateNormal];
        
        CGSize imageSize = _repost_Btn.imageView.image.size;
        CGSize titleSize = [_repost_Btn.titleLabel.text sizeWithAttributes:@{NSFontAttributeName: _repost_Btn.titleLabel.font}];
        
        [_repost_Btn setTitleEdgeInsets:UIEdgeInsetsMake(0, -imageSize.width-10, 0, imageSize.width)];
        [_repost_Btn setImageEdgeInsets:UIEdgeInsetsMake(0,titleSize.width, 0, -titleSize.width)];
        _repost_Btn.backgroundColor = [UIColor colorWithHexString:@"#3797EF"];
        //        _repost_Btn.sui_cornerRadius = 10;
        _repost_Btn.layer.cornerRadius = 10;
        _repost_Btn.layer.maskedCorners =  kCALayerMaxXMinYCorner |kCALayerMaxXMaxYCorner;
        
        
    }
    
    return _repost_Btn;
}
-(DDRepostDetailHeader *)headView{
    if(!_headView){
        _headView = [[DDRepostDetailHeader alloc] initWithFrame:CGRectMake(0, 0, SCREENW, SCREENW+30)];
        _headView.WarterMarkStyle = WarterMark_Light;
        if(DDVipTool.isVip){
            _headView.markPositionStyle = MarkPosition_NoWatermark;
        }else{
            _headView.markPositionStyle = MarkPosition_BottomLeft;
        }
        _headView.repostModel = self.repostModel;
        _headView.dataArray = [self.dataArray copy];
    }
    return _headView;
}


-(UITableView *)tableView{
    if(!_tableView){
        //        _tableView = [[UITableView alloc] initWithFrame:CGRectMake(0,SCREENW+30, SCREENW, SCREENH-SCREENW-Navigation_Height-54-TabBar_Bottom-30) style:UITableViewStylePlain];
        _tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
        _tableView.backgroundColor = [UIColor baseViewBackgroundColor];
        _tableView.showsVerticalScrollIndicator = NO;
        _tableView.dataSource = self;
        _tableView.delegate = self;
        [_tableView registerClass:[DDRepostDetailTableViewCell_style_0 class] forCellReuseIdentifier:@"DDRepostDetailTableViewCell_style_0"];
        [_tableView registerClass:[DDRepostDetailTableViewCell_style_1 class] forCellReuseIdentifier:@"DDRepostDetailTableViewCell_style_1"];
        [_tableView registerClass:[DDRepostDetailTableViewCell_style_2 class] forCellReuseIdentifier:@"DDRepostDetailTableViewCell_style_2"];
        
    }
    return _tableView;
}

-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return 3;
}
-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    __weak typeof(self)weakself = self;
    if(indexPath.row == 0){
        DDRepostDetailTableViewCell_style_0 *cell = [tableView dequeueReusableCellWithIdentifier:@"DDRepostDetailTableViewCell_style_0" forIndexPath:indexPath];
        cell.WarterMarkStyle = self.headView.WarterMarkStyle;
        cell.callBack = ^(WarterMarkStyle style) {
            weakself.headView.WarterMarkStyle = style;
            [weakself.headView switchWaterMark];
        };
        return cell;
    }
    if(indexPath.row == 1){
        DDRepostDetailTableViewCell_style_1 *cell = [tableView dequeueReusableCellWithIdentifier:@"DDRepostDetailTableViewCell_style_1" forIndexPath:indexPath];
        cell.callBack = ^(MarkPositionStyle style) {
            if(style == MarkPosition_NoWatermark){
                [[DDAnalyzeTool shareInstance] track:@"cutover_watermark" properties:@{ @"site": @"no"}];
            }else{
                [[DDAnalyzeTool shareInstance] track:@"cutover_watermark" properties:@{ @"site": @"yes"}];
            }
            weakself.headView.markPositionStyle = style;
            [weakself.headView switchWaterMark];
        };
        //        self.DetailTableViewCell_style_1 = cell;
        return cell;
    }
    if(indexPath.row == 2){
        DDRepostDetailTableViewCell_style_2 *cell = [tableView dequeueReusableCellWithIdentifier:@"DDRepostDetailTableViewCell_style_2" forIndexPath:indexPath];
        return cell;
    }
    return [UITableViewCell new];
}

-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    
    if(indexPath.row == 0){
        return 60;
    }
    if(indexPath.row == 1){
        return 150;
    }
    if(indexPath.row == 2){
        return 90;
    }
    return 0;
}

-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    
    if(indexPath.row == 2){
        //        DDRepostDetailMoreSetViewController *VC = [[DDRepostDetailMoreSetViewController alloc] init];
        //        VC.captions_string = self.repostModel.contentText;
        //        VC.isAutoCopy = self.isAutoCopy;
        //        [self presentViewController:VC animated:YES completion:^{}];
        __weak typeof(self)weakself = self;
        DDEditCaptionViewController *Vc = [[DDEditCaptionViewController alloc] init];
        Vc.originCaption_string = self.repostModel.contentText;
        if (self.repostModel.editContentText.length > 0) {
            Vc.caption_string = self.repostModel.editContentText;
        }else{
            Vc.caption_string = self.repostModel.contentText;
        }
        Vc.isAutoCopy = self.isAutoCopy;
        [self.navigationController pushViewController:Vc animated:YES];
        Vc.callBack = ^(NSString * _Nonnull cation_string) {
            weakself.captions_string = cation_string;
            weakself.repostModel.editContentText = cation_string;
            [[DDDataBaseTool shareInstance] UpdatereposteditContentText:cation_string repostId:weakself.repostModel.repostId];
        };
        
        return;
    }
    
}

/*
 检测相册权限
 */

-(void)photoAuthorization{
    __weak typeof(self)weakself = self;
    PHAuthorizationStatus status = [PHPhotoLibrary authorizationStatus];
    
    if (status == PHAuthorizationStatusRestricted ||
        status == PHAuthorizationStatusDenied)
    {
        
        DDPhotoAuthorizationViewController *VC = [[DDPhotoAuthorizationViewController alloc] init];
        [self presentViewController:VC animated:YES completion:^{ }];
        VC.callBack = ^{
            [[UIApplication sharedApplication] openURL:[NSURL URLWithString:UIApplicationOpenSettingsURLString] options:@{} completionHandler:nil];
        };
    }
    //第一次进来还没有选择是否授权
    else if (status == PHAuthorizationStatusNotDetermined)
    {
        DDPhotoAuthorizationViewController *VC = [[DDPhotoAuthorizationViewController alloc] init];
        [self presentViewController:VC animated:YES completion:^{ }];
        VC.callBack = ^{
            [PHPhotoLibrary requestAuthorization:^(PHAuthorizationStatus status) {
                dispatch_async(dispatch_get_main_queue(), ^{
                    if (status == PHAuthorizationStatusRestricted || status == PHAuthorizationStatusDenied)
                    {
                        [[UIApplication sharedApplication] openURL:[NSURL URLWithString:UIApplicationOpenSettingsURLString] options:@{} completionHandler:nil];
                        
                    }
                    else if (status == PHAuthorizationStatusAuthorized)
                    {
                        [weakself persentProcessing];
                        
                    }
                });
            }];
        };
    }
    else{
        [weakself persentProcessing];
    }
}

-(void)persentProcessing{
    
    __weak typeof(self)weakself = self;
    DDRepostDetailProcessingViewController *vc = [[DDRepostDetailProcessingViewController alloc] init];
    vc.dataArray = [weakself.dataArray copy];
    vc.selectIndex  = weakself.select_idx;
    vc.WaterMark_view = weakself.headView.WaterMark_view;
    vc.markPositionStyle = weakself.headView.markPositionStyle;
    vc.callback = ^{
        [weakself repost];
    };
    [weakself presentViewController:vc animated:YES completion:^{
        [vc downAllMedia];
    }];
}




@end
