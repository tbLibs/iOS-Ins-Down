//
//  DDHashTagsViewController.m
//  ins
//
//  Created by DaVinci on 2023/8/11.
//

#import "DDHashTagsViewController.h"
#import "DDSearchView.h"

#import "DDHashTagsDetailViewController.h"
#import "DDHashTagsCollectionViewCell.h"
#import "DDMenuViewController.h"
#import "DDHowToRepostViewController.h"
#import "DDLangueViewController.h"
#import "DDHashtagsFlowlayout.h"
#import "DDMyAccountViewController.h"

@interface DDHashTagsViewController ()<UITextFieldDelegate,UICollectionViewDataSource,UICollectionViewDelegate>
@property(nonatomic, strong) DDSearchView *searchView;
@property(nonatomic, strong) UICollectionView  *collectionView;
@property(nonatomic, copy) NSArray *dataArray;
@end

@implementation DDHashTagsViewController
-(void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    [[ThinkingAnalyticsSDK sharedInstance] track:@"enter_hashtags"];
    [[DDBurialPoint shared] pageName:@"insios_hashtag"];
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.navigationItem.title = STRING(@"Hashtags_Hashtags");
//    [[JTNavigationLeftView shareManager] initWithTitle:nil andImage:[UIImage imageNamed:@"menu"] andNavi:self andSEL:@selector(goMenu)];
    [self initUI];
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
-(void)initUI{
    [self.view addSubview:self.searchView];
    [self.searchView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self.view);
        make.height.equalTo(@84);
    }];
    
    UIImageView *bgImageView = [[UIImageView alloc] init];
    bgImageView.image = [UIImage imageNamed:@"Hastags_big"];
    [self.view addSubview:bgImageView];
    [bgImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.top.equalTo(self.searchView.mas_bottom).offset(0);
        make.size.mas_equalTo(CGSizeMake(175, 175));
    }];
    
    
    UILabel *title_label = [[UILabel alloc] init];
    title_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
    title_label.font = [UIFont fontWithName:@"Poppins-SemiBold" size:27];
    title_label.text = STRING(@"Hashtags_Hashtags_title");
    [self.view addSubview:title_label];
    [title_label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.top.equalTo(bgImageView.mas_bottom);
    }];
    
    
    UILabel *describe_label = [[UILabel alloc] init];
    describe_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
    describe_label.font = [UIFont fontWithName:@"Poppins-Regular" size:13];
    describe_label.numberOfLines = 0;
    describe_label.textAlignment = NSTextAlignmentCenter;
    describe_label.text = STRING(@"Hashtags_Hashtags_content");
    [self.view addSubview:describe_label];
    [describe_label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(title_label.mas_bottom).offset(10);
        make.centerX.equalTo(self.view);
        make.width.equalTo(@(SCREENW-40));
    }];
    
    UILabel *gpt_label = [[UILabel alloc] init];
    gpt_label.textColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.5];
    gpt_label.font = [UIFont fontWithName:@"Poppins-Regular" size:12];
    gpt_label.text = STRING(@"Hashtags_Hashtags_chatgpt");
    [self.view addSubview:gpt_label];
    [gpt_label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.view).offset(-TabBar_Height-20);
        make.centerX.equalTo(self.view).offset(10);

    }];
    
    
    UIImageView *icon_gtp_imageView = [[UIImageView alloc] init];
    icon_gtp_imageView.image = [UIImage imageNamed:@"chatgpt_icon"];
    [self.view addSubview:icon_gtp_imageView];
    [icon_gtp_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(gpt_label.mas_left).offset(-2);
        make.centerY.equalTo(gpt_label);
        make.size.mas_equalTo(CGSizeMake(15, 15));
    }];
    
    [self.view addSubview:self.collectionView];
    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view);
        make.right.equalTo(self.view);
        make.top.equalTo(describe_label.mas_bottom).offset(20);
        make.bottom.equalTo(gpt_label.mas_top).offset(-20);
    }];
}

-(DDSearchView *)searchView{
    if(!_searchView){
        _searchView = [[DDSearchView alloc] init];
        [_searchView.search_textfield addTarget:self action:@selector(textDidChange:) forControlEvents:UIControlEventEditingChanged];
        _searchView.search_textfield.delegate = self;
        
        NSAttributedString *str = [[NSAttributedString alloc] initWithString:STRING(@"Hashtags_Hashtags_search") attributes:@{NSFontAttributeName:[UIFont fontWithName:@"Poppins-Regular" size:14],NSForegroundColorAttributeName:[[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.2]}];
        _searchView.search_textfield.attributedPlaceholder = str;
    }
    return _searchView;
}

-(void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event{
    [self.view endEditing:YES];
}
-(BOOL)textFieldShouldReturn:(UITextField *)textField{
    [[DDBurialPoint shared] coreAction:@"ins_hashtag_search"];
    NSString *str = [textField.text sui_delstrBlankAndWrapInHeadTail];
    if(str.length == 0){
        //       JDStatusBarNotificati
        [self.view makeToast:STRING(@"Hashtags_Hashtags_please_enter") duration:2.0 position:CSToastPositionCenter];
        //        [self.view makeToast:@""];
        
    }
    [self NEThashTags:textField.text];
    [self.view endEditing:YES];
    return YES;
}
-(void)textDidChange:(UITextField *)textfield{
    NSString *str = [textfield.text sui_delstrBlankAndWrapInHeadTail];
    
    if(str.length == 0){
        
        self.searchView.borderline.hidden = YES;
        
        
    }else{
        self.searchView.borderline.hidden = NO;
    }
}


-(void)NEThashTags:(NSString *)tag{
    
    [[DDAnalyzeTool shareInstance] track:@"search_caption" properties:@{ @"site": tag?:@""}];
    
    __weak typeof(self)weakself = self;
    [MBProgressHUD showHUDAddedTo:self.view animated:YES];
    
    AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
    manager.responseSerializer = [AFHTTPResponseSerializer  serializer];
    manager.responseSerializer.acceptableContentTypes  = [NSSet setWithObjects:@"text/html",@"application/json", @"text/json" ,@"text/javascript", nil];
    NSMutableDictionary *paramters = [[NSMutableDictionary alloc] init];
    
    
    [paramters setObject:tag forKey:@"tag"];
    [self addCommentWith:paramters];
    
    NSString *parametersString = [self URLString:paramters];
    NSString *encodeString =  [ASDESTools encodeDesCBCWithString:parametersString];
    NSDictionary *encoodeParameters = [[NSDictionary alloc] initWithObjectsAndKeys:encodeString,@"v",nil];
    [manager GET:@"https://ins.freeapptools.com/ins.php" parameters:encoodeParameters headers:@{} progress:^(NSProgress * _Nonnull downloadProgress) {
        
    } success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
        [MBProgressHUD hideHUDForView:self.view animated:YES];
        NSString *des_string = [[NSString alloc] initWithData:responseObject encoding:NSUTF8StringEncoding];
        NSString *json_string= [ASDESTools decodeDesCBCWithString:des_string];

        NSDictionary *dict = [json_string mj_JSONObject];
//        NSDictionary *dict = responseObject;
        if([NSString sui_stringFromObject:dict[@"err_code"]].integerValue != 0){
//            [JDStatusBarNotification showWithStatus:[NSString stringWithFormat:@"%@",dict[@"err_code"]] dismissAfter:2.0 styleName:JDStatusBarStyleError];
            
            DDHashTagsDetailViewController *Vc = [[DDHashTagsDetailViewController alloc] init];\
            NSMutableArray *tempArray = [[NSMutableArray alloc] init];
            [tempArray addObject:weakself.searchView.search_textfield.text];
            Vc.dataArray = @[@[weakself.searchView.search_textfield.text]];
            Vc.title_string = weakself.searchView.search_textfield.text;
            [weakself.navigationController pushViewController:Vc animated:YES];
            return;
        }
        
        
        NSMutableArray *tempArray = [[NSMutableArray alloc] init];
        [tempArray addObjectsFromArray:dict[@"data"][@"recent"]];
        [tempArray addObjectsFromArray:dict[@"data"][@"trending"]];
        [tempArray addObjectsFromArray:dict[@"data"][@"generated"]];
        DDHashTagsDetailViewController *Vc = [[DDHashTagsDetailViewController alloc] init];
        Vc.dataArray = [tempArray copy];
        Vc.title_string = weakself.searchView.search_textfield.text;
        [weakself.navigationController pushViewController:Vc animated:YES];
        
    } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
        [MBProgressHUD hideHUDForView:self.view animated:YES];
//        [JDStatusBarNotification showWithStatus:@"error" dismissAfter:2.0 styleName:JDStatusBarStyleError];
        DDHashTagsDetailViewController *Vc = [[DDHashTagsDetailViewController alloc] init];
        Vc.dataArray = @[@[weakself.searchView.search_textfield.text]];
        Vc.title_string = weakself.searchView.search_textfield.text;
        [weakself.navigationController pushViewController:Vc animated:YES];
    }];
}
-(NSString *)URLString:(NSDictionary *)dict{
    __block NSString *paramString = @"m=tag";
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

-(UICollectionView *)collectionView{
    if(!_collectionView){
        DDHashtagsFlowlayout *flowLayout = [[DDHashtagsFlowlayout alloc] init];
        flowLayout.scrollDirection = UICollectionViewScrollDirectionVertical;
        
        _collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(0,0, SCREENW, 200) collectionViewLayout:flowLayout];
        _collectionView.backgroundColor = [UIColor clearColor];
        _collectionView.showsHorizontalScrollIndicator = NO;
        _collectionView.showsVerticalScrollIndicator = NO;
        
        [_collectionView registerClass:[DDHashTagsCollectionViewCell class] forCellWithReuseIdentifier:@"DDHashTagsCollectionViewCell"];
        //        [_collectionView registerClass:[DDRepostDetailHeaderCollectionViewCell_vedio class] forCellWithReuseIdentifier:@"DDRepostDetailHeaderCollectionViewCell_vedio"];
        
        _collectionView.dataSource = self;
        _collectionView.delegate = self;
    }
    
    
    return _collectionView;
}

-(NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return self.dataArray.count;
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    DDHashTagsCollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"DDHashTagsCollectionViewCell" forIndexPath:indexPath];
    if(indexPath.row < self.dataArray.count){
        cell.title_label.text = self.dataArray[indexPath.row];
        
    }
    return cell;
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    CGFloat w = 100;
    if(indexPath.row < self.dataArray.count){
        w = [self.dataArray[indexPath.row] sui_GETWidthWithFont:[UIFont fontWithName:@"Poppins-Regular" size:13] constrainedToHeight:33];
        
    }
    return CGSizeMake(w+30, 33);
}
- (UIEdgeInsets)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout insetForSectionAtIndex:(NSInteger)section{
    return UIEdgeInsetsMake(0, 15, 0, 15);
}
- (CGFloat)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout minimumLineSpacingForSectionAtIndex:(NSInteger)section{
    return 15;
}
- (CGFloat)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout minimumInteritemSpacingForSectionAtIndex:(NSInteger)section{
    
    return 6;
    
}

-(void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
    
    if(indexPath.row< self.dataArray.count){
        self.searchView.search_textfield.text = [self.dataArray[indexPath.row] sui_replaceString:@"#" withString:@""];
        [self NEThashTags:self.searchView.search_textfield.text];
        [self.view endEditing:YES];
    }
    
}
#pragma --mark

-(NSArray *)dataArray{
    if(!_dataArray){
        _dataArray = @[
                        STRING(@"Hashtags_Hashtags_title_trending"),
                        STRING(@"Hashtags_Hashtags_title_comedy"),
                        STRING(@"Hashtags_Hashtags_title_like"),
                        STRING(@"Hashtags_Hashtags_title_foryou"),
                        STRING(@"Hashtags_Hashtags_title_funnylove"),
                        STRING(@"Hashtags_Hashtags_title_music"),
                        STRING(@"Hashtags_Hashtags_title_meme"),
                        STRING(@"Hashtags_Hashtags_title_fyp"),
                        STRING(@"Hashtags_Hashtags_title_fashion"),
                        STRING(@"Hashtags_Hashtags_title_musculacao"),
                        STRING(@"Hashtags_Hashtags_title_maromba"),
                        STRING(@"Hashtags_Hashtags_title_fitgirl"),
                        STRING(@"Hashtags_Hashtags_title_waist"),
                        STRING(@"Hashtags_Hashtags_title_bodybuild")
                        ];
    }
    return _dataArray;
}
@end

