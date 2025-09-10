//
//  DDCaptionViewController.m
//  ins
//
//  Created by DaVinci on 2023/8/11.
//

#import "DDCaptionViewController.h"
#import "DDSearchView.h"
#import "DDCaptionTableViewCell.h"
#import "DDMenuViewController.h"
#import "DDHowToRepostViewController.h"
#import "DDCaptionNodata_view.h"
#import "DDLangueViewController.h"
#import "DDMyAccountViewController.h"

@interface DDCaptionViewController ()<UITextFieldDelegate,UITableViewDataSource,UITableViewDelegate>
@property(nonatomic, strong) DDSearchView *searchView;
@property(nonatomic, strong) UITableView  *tableView;
@property(nonatomic, copy) NSArray *dataArray;
@property(nonatomic, strong) DDCaptionNodata_view *noDataView;
@end

@implementation DDCaptionViewController
-(void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    [[ThinkingAnalyticsSDK sharedInstance] track:@"enter_caption"];
    [[DDBurialPoint shared] pageName:@"insios_aicaption"];
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.navigationItem.title = STRING(@"AICaption_AICaption");
//    [[JTNavigationLeftView shareManager] initWithTitle:nil andImage:[UIImage imageNamed:@"menu"] andNavi:self andSEL:@selector(goMenu)];
    [self initData];
    [self initUI];
    UITapGestureRecognizer *singleTapGesture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(closeKeyboard:)];
    singleTapGesture.numberOfTapsRequired = 1;
    singleTapGesture.cancelsTouchesInView = NO;
    [self.tableView addGestureRecognizer:singleTapGesture];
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
    self.dataArray = [[NSArray alloc] init];
}
-(void)initUI{
    [self.view addSubview:self.searchView];
    [self.searchView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self.view);
        make.height.equalTo(@84);
    }];
    [self.view addSubview:self.tableView];
    
    [self.view addSubview:self.noDataView];
    
}

-(void)reloadMainView{
    if(self.dataArray.count > 0){
        self.noDataView.hidden = YES;
    }else{
        self.noDataView.hidden = NO;
    }
}
-(DDCaptionNodata_view *)noDataView{
    if(!_noDataView){
        _noDataView = [[DDCaptionNodata_view alloc] initWithFrame:CGRectMake(20, 84, SCREENW-40, SCREENH)];
    }
    
    return _noDataView;
}
-(DDSearchView *)searchView{
    if(!_searchView){
        _searchView = [[DDSearchView alloc] init];
        
        [_searchView.search_textfield addTarget:self action:@selector(textDidChange:) forControlEvents:UIControlEventEditingChanged];
        _searchView.search_textfield.delegate = self;
        
        NSAttributedString *str = [[NSAttributedString alloc] initWithString:STRING(@"Schedule_Schedule_search") attributes:@{NSFontAttributeName:[UIFont fontWithName:@"Poppins-Regular" size:14],NSForegroundColorAttributeName:[[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.2]}];
        _searchView.search_textfield.attributedPlaceholder = str;
    }
    return _searchView;
}
- (void)closeKeyboard:(UITapGestureRecognizer *)recognizer {
    [self.view endEditing:YES];
 }
-(void)scrollViewDidScroll:(UIScrollView *)scrollView{
     [self.view endEditing:YES];
}
-(void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event{
    [self.view endEditing:YES];
}
-(BOOL)textFieldShouldReturn:(UITextField *)textField{
    [[DDBurialPoint shared] coreAction:@"ins_caption_search"];
    NSString *str = [textField.text sui_delstrBlankAndWrapInHeadTail];
    if(str.length == 0){
        [self.view makeToast:STRING(@"Toast_pleaseEnter") duration:2.0 position:CSToastPositionCenter];
    }
    [self requestNet:textField.text];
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

//
-(UITableView *)tableView{
    if(!_tableView){
        _tableView =[[UITableView alloc] initWithFrame:CGRectMake(0, 84, SCREENW, SCREENH-TabBar_Bottom-Navigation_Height-84) style:UITableViewStylePlain];
        _tableView.backgroundColor = [UIColor baseViewBackgroundColor];
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.estimatedRowHeight = 50;
        [_tableView registerClass:[DDCaptionTableViewCell class] forCellReuseIdentifier:@"DDCaptionTableViewCell"];
        if (@available(iOS 15.0, *)){
            _tableView.sectionHeaderTopPadding = 0;
        }
    }
    
    
    return _tableView;
}
-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.dataArray.count;
}
-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    DDCaptionTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"DDCaptionTableViewCell"];
    if (indexPath.row < self.dataArray.count) {
        cell.title_label.text = self.dataArray[indexPath.row];
    }
    
    return cell;
}
-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return UITableViewAutomaticDimension;;
}

-(void)requestNet:(NSString *)search_text{
    
    [[DDAnalyzeTool shareInstance] track:@"search_caption" properties:@{ @"site": search_text?:@""}];
    
    __weak typeof(self)weakself =self;
    [MBProgressHUD showHUDAddedTo:self.view animated:YES];
    AFHTTPSessionManager *manager   = [AFHTTPSessionManager manager];
    manager.responseSerializer = [AFHTTPResponseSerializer  serializer];
    manager.responseSerializer.acceptableContentTypes  = [NSSet setWithObjects:@"text/html",@"application/json", @"text/json" ,@"text/javascript", nil];
    NSMutableDictionary *param = [NSMutableDictionary dictionary];
    
    NSString *query_str = [NSString stringWithFormat:@"%@%@in language%@",@"Write 20 captions for me and return them to me in a JSON array  about",search_text,[DDLanguageTool preferredLanguage]];
    
    [param sui_setObj:query_str forKey:@"query"];
   
    [manager POST:@"https://chatai.wecall.info/chat_new" parameters:param headers:@{} progress:^(NSProgress * _Nonnull uploadProgress) {
            
        } success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
            
            [MBProgressHUD hideHUDForView:self.view animated:YES];
            
            [[DDBurialPoint shared] coreAction:@"ins_caption_search_return"];
            
            NSString *des_string = [[NSString alloc] initWithData:responseObject encoding:NSUTF8StringEncoding];
            NSString *json_string= [ASDESTools GPTdecodeDesCBCWithString:des_string];

            NSDictionary *dict_responseObject = [json_string mj_JSONObject];
            
            if([[NSString sui_stringFromObject:dict_responseObject[@"code"]] integerValue] != 0){
                weakself.dataArray  = @[search_text];
                [weakself reloadMainView];
                [weakself.tableView reloadData];
                return;
            }
            
            if(!([dict_responseObject isKindOfClass:[NSDictionary class]] && [((NSDictionary *)dict_responseObject[@"data"]).allKeys containsObject:@"answer"])){
                weakself.dataArray  = @[search_text];
                [weakself reloadMainView];
                [weakself.tableView reloadData];
                return;
            }
            
            
            if([[dict_responseObject[@"data"][@"answer"] mj_JSONObject] isKindOfClass:[NSArray class]]){
                NSArray *array = [dict_responseObject[@"data"][@"answer"] mj_JSONObject];
                weakself.dataArray = [array copy];
                [weakself reloadMainView];
                [weakself.tableView reloadData];
                
            }else if ([[dict_responseObject[@"data"][@"answer"] mj_JSONObject] isKindOfClass:[NSDictionary class]]){
                NSDictionary *dict = [dict_responseObject[@"data"][@"answer"] mj_JSONObject];
                weakself.dataArray  = [dict[@"captions"] copy];
                [weakself reloadMainView];
                [weakself.tableView reloadData];
            }else{
                
                NSString *answerString = dict_responseObject[@"data"][@"answer"];
                NSScanner *wordScanner = [NSScanner scannerWithString:answerString];
                NSString *word;
                [wordScanner scanUpToCharactersFromSet:[NSCharacterSet characterSetWithCharactersInString:@"["] intoString:nil];
                [wordScanner scanUpToCharactersFromSet:[NSCharacterSet characterSetWithCharactersInString:@"]"] intoString:&word];
                NSString *jsonSting = [NSString stringWithFormat:@"%@%@",word,@"]"];
                
                
                NSArray *array = [jsonSting mj_JSONObject];
                if(array.count == 0){
//                    [JDStatusBarNotification showWithStatus:answerString dismissAfter:2.0 styleName:JDStatusBarStyleError];
                    weakself.dataArray  = @[search_text];
                    [weakself reloadMainView];
                    [weakself.tableView reloadData];
                }else{
                    weakself.dataArray = [array copy];
                    [weakself reloadMainView];
                    [weakself.tableView reloadData];
                }

            }
        } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
            [MBProgressHUD hideHUDForView:self.view animated:YES];
//            [JDStatusBarNotification showWithStatus:@"error, please try again" dismissAfter:2.0 styleName:JDStatusBarStyleError];
            weakself.dataArray  = @[search_text];
            [weakself reloadMainView];
            [weakself.tableView reloadData];
        }];
    
    
}

-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    if(indexPath.row < self.dataArray.count){
        [[ThinkingAnalyticsSDK sharedInstance] track:@"copy_caption"];
        UIPasteboard *pasteboard = [UIPasteboard generalPasteboard];
        pasteboard.string = self.dataArray[indexPath.row];
        [self.view makeToast:STRING(@"AICaption_Captioncopied") duration:2.0 position:CSToastPositionCenter];
    }
}
@end
