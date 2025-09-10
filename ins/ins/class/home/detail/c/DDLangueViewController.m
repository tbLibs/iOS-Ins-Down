//
//  DDLangueViewController.m
//  ins
//
//  Created by DaVinci on 2023/8/22.
//

#import "DDLangueViewController.h"
#import "DDlanguageTableViewCell.h"
#import <CYLTabBarController.h>
#import "AppDelegate.h"

@interface DDLangueViewController ()<UITableViewDataSource,UITableViewDelegate>
@property(nonatomic, assign) NSInteger select_index;
@property(nonatomic, strong) UITableView *tableView;
@property(nonatomic, strong) NSArray *dataArray;
@end

@implementation DDLangueViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.navigationItem.title = STRING(@"LanguageSetting_LanguageOptions");
    [[JTNavigationLeftView shareManager] initWithTitle:nil andImage:[UIImage imageNamed:@"back_dark"] andNavi:self andSEL:@selector(back)];
    [self initData];
    [self initUI];
    NSIndexPath *indexPath = [NSIndexPath indexPathForRow:self.select_index inSection:0];
    [self.tableView scrollToRowAtIndexPath:indexPath
                                atScrollPosition:UITableViewScrollPositionMiddle
                                        animated:YES];
    [[DDBurialPoint shared] pageName:@"insios_language"];
}
-(void)initData{
    __weak typeof(self)weakself = self;
    self.select_index = 0;
    [self.dataArray enumerateObjectsUsingBlock:^(NSDictionary  *_Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if([[DDLanguageTool preferredLanguage] containsString:obj[@"languageCode"]]){
            weakself.select_index = idx;
            *stop = YES;
        }
    }];
}
-(void)initUI{
    [self.view addSubview:self.tableView];
}
-(void)back{
    [super back];
    [self.navigationController popViewControllerAnimated:YES];
}
-(UITableView *)tableView{
    if(!_tableView){
        _tableView =[[UITableView alloc] initWithFrame:CGRectMake(0, 0, SCREENW, SCREENH-Navigation_Height-TabBar_Bottom) style:UITableViewStylePlain];
        _tableView.backgroundColor = [UIColor baseViewBackgroundColor];
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.delegate = self;
        _tableView.dataSource = self;
        [_tableView registerClass:[DDlanguageTableViewCell class] forCellReuseIdentifier:@"DDlanguageTableViewCell"];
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
    DDlanguageTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"DDlanguageTableViewCell"];
    if (indexPath.row < self.dataArray.count) {
        NSDictionary *dict = self.dataArray[indexPath.row];
        cell.title_label.text = dict[@"name"];
        cell.icon_imageView.image =[UIImage imageNamed:dict[@"iv"]];
    }
    if(self.select_index == indexPath.row){
        cell.content_view.backgroundColor = [UIColor colorWithHexString:@"#3797EF"];
        cell.arrow_imageView.hidden = NO;
    }else{
        cell.content_view.backgroundColor = [UIColor colorWithHexString:@"#131313"];
        cell.arrow_imageView.hidden = YES;
    }
    return cell;
}
-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return 74;
}
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    self.select_index = indexPath.row;
    if(self.select_index < self.dataArray.count){
        NSDictionary *dict = self.dataArray[self.select_index];
        [DDLanguageTool setLanguage:dict[@"languageCode"]];
    }
    NSInteger index = ((CYLTabBarController *)[UIApplication sharedApplication].windows[0].rootViewController).selectedIndex;
    NSMutableArray *vcs = [self checkCurrentNavigationControllers];
    AppDelegate *appDelegate = (AppDelegate *)[[UIApplication sharedApplication] delegate];
    [appDelegate updateTabbarByLogin:index controllers:vcs];
}
/*
 英语
 简体中文
 西班牙语
 法语
 德语
 日语
 意大利语
 韩语
 俄语
 葡萄牙语
 印地语
 印度尼西亚语
 泰语
 阿拉伯语
 波斯语
*/
-(NSArray *)dataArray{
    if(!_dataArray){
        _dataArray = @[
            @{@"name":@"English",@"iv":@"English",@"languageCode":@"en"},
            @{@"name":@"简体中文",@"iv":@"Simplified Chinese",@"languageCode":@"zh-Hans"},
            @{@"name":@"español",@"iv":@"Spanish",@"languageCode":@"es"},
            @{@"name":@"Français",@"iv":@"French",@"languageCode":@"fr"},
            @{@"name":@"Deutsch",@"iv":@"German",@"languageCode":@"de"},
            @{@"name":@"日本語",@"iv":@"Japanese",@"languageCode":@"ja"},
            @{@"name":@"Italiana",@"iv":@"Italian",@"languageCode":@"it"},
            @{@"name":@"한국인",@"iv":@"Korean",@"languageCode":@"ko"},
            @{@"name":@"Русский",@"iv":@"Russian",@"languageCode":@"ru"},
            @{@"name":@"Português",@"iv":@"Portuguese",@"languageCode":@"pt"},
            @{@"name":@"हिंदी",@"iv":@"Hindi",@"languageCode":@"hi"},
            @{@"name":@"bahasa Indonesia",@"iv":@"Indonesian",@"languageCode":@"id"},
            @{@"name":@"แบบไทย",@"iv":@"Thai",@"languageCode":@"th"},
        ];
    }
    return _dataArray;
}


- (NSMutableArray *)checkCurrentNavigationControllers {
    UINavigationController *nav = ((UINavigationController *)((CYLTabBarController *)[UIApplication sharedApplication].windows[0].rootViewController).selectedViewController);
    NSMutableArray *vcs = nav.viewControllers.mutableCopy;
    [vcs removeObjectAtIndex:0];
    NSMutableArray *newVCs = [NSMutableArray array];
    for (NSInteger index = 0; index < vcs.count; index++) {
        id page = [vcs objectAtIndex:index];
        NSString *className = [NSString stringWithUTF8String:object_getClassName(page)];
        Class class = NSClassFromString(className);
        DDViewController *controller = [[class alloc] init];
        controller.hidesBottomBarWhenPushed = YES;
        [newVCs addObject:controller];
    }
    return newVCs;
}
@end
