//
//  DDScheduleViewController.m
//  ins
//
//  Created by DaVinci on 2023/8/11.
//

#import "DDScheduleViewController.h"
#import "DDScheduleTableViewCell.h"
#import "DDRepostSectionView.h"
#import "DDRepostModel.h"
#import "DDRepostDetailViewController.h"
#import "DDshceduleTimeViewController.h"
#import <UserNotifications/UserNotifications.h>
#import "DDMenuViewController.h"
#import "DDHowToRepostViewController.h"
#import "DDscheduleNoDataView.h"
@interface DDScheduleViewController ()<UITableViewDelegate,UITableViewDataSource>;
@property(nonatomic, strong) UITableView *tableView;
@property(nonatomic, strong) NSMutableArray *dataArray;

@property(nonatomic, strong) DDscheduleNoDataView *noData_view;
@end

@implementation DDScheduleViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.navigationItem.title = STRING(@"Schedule_Schedule");
//    [[JTNavigationLeftView shareManager] initWithTitle:nil andImage:[UIImage imageNamed:@"menu"] andNavi:self andSEL:@selector(goMenu)];
    [self initdata];
    [self initUI];
    [[DDBurialPoint shared] pageName:@"insios_scheduled"];
}
-(void)goMenu{
    
    __weak typeof(self)weakself = self;
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:nil preferredStyle:UIAlertControllerStyleActionSheet];
    
    UIAlertAction *action_Deleteexpired = [UIAlertAction actionWithTitle:STRING(@"Schedule_Schedule_Deleteallexpiredeminders") style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
        [weakself removeAllexcrip];
        [[ThinkingAnalyticsSDK sharedInstance] track:@"delete_expire_scheduie"];
    }];
    UIAlertAction *action_Delete = [UIAlertAction actionWithTitle:STRING(@"Schedule_Schedule_Deleteallreminders") style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
        [[DDDataBaseTool shareInstance] clearAllSchedule];
        [weakself removeAllNotification];
        [weakself.dataArray removeAllObjects];
        [weakself.tableView reloadData];
        [weakself reloadMainView];
        [[ThinkingAnalyticsSDK sharedInstance] track:@"delete_all_scheduie"];
    }];
    UIAlertAction *action_Cancel = [UIAlertAction actionWithTitle:STRING(@"Schedule_Schedule_Cancel") style:UIAlertActionStyleCancel handler:^(UIAlertAction * _Nonnull action) {

    }];
    [alert addAction:action_Deleteexpired];
    [alert addAction:action_Delete];
    [alert addAction:action_Cancel];
    
    [self presentViewController:alert animated:YES completion:nil];
}

-(void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    NSArray *tempArray = [[[[DDDataBaseTool shareInstance] getSchedule] reverseObjectEnumerator] allObjects];
    if(tempArray.count > 0){
        [self.dataArray removeAllObjects];
        for (NSDictionary *dict in tempArray) {
            DDRepostModel *model  =[DDRepostModel mj_objectWithKeyValues:dict];
            model.media_Array = [dict[@"media_Array"] copy];
            model.__typename = dict[@"typename"];
            [self.dataArray addObject:model];
        }
        [self.tableView reloadData];
    }
    [self reloadMainView];
    [[ThinkingAnalyticsSDK sharedInstance] track:@"enter_scheduie"];
}
-(void)initdata{
    self.dataArray = [[NSMutableArray alloc] init];

    
  
}

-(void)reloadMainView{
//    NSDictionary *dic = @{NSForegroundColorAttributeName:[UIColor baseNavTitleColor],
//                          NSFontAttributeName:[UIFont fontWithName:@"Poppins-Medium" size:22]};
    if(self.dataArray.count > 0){
//        if (@available(iOS 15.0, *)) {
//            UINavigationBarAppearance *barApp = [UINavigationBarAppearance new];
//            barApp.titleTextAttributes = dic;
//            barApp.backgroundColor = [UIColor baseNavBackgroundColor];
//            barApp.shadowColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.2];
//            self.navigationController.navigationBar.scrollEdgeAppearance = barApp;
//            self.navigationController.navigationBar.standardAppearance = barApp;
//        } else {
//            //背景色
//            self.navigationController.navigationBar.barTintColor = [UIColor baseNavBackgroundColor];
//            self.navigationController.navigationBar.titleTextAttributes = dic;
//        }
//        //不透明
//        self.navigationController.navigationBar.translucent = NO;
        self.noData_view.hidden = YES;
    }else{
//        if (@available(iOS 15.0, *)) {
//            UINavigationBarAppearance *barApp = [UINavigationBarAppearance new];
//            barApp.titleTextAttributes = dic;
//            barApp.backgroundColor = [UIColor clearColor];
//            barApp.backgroundEffect = nil;
//            barApp.shadowColor = nil;
//            self.navigationController.navigationBar.scrollEdgeAppearance = barApp;
//            self.navigationController.navigationBar.standardAppearance = barApp;
//        }else{
//            [self.navigationController.navigationBar setShadowImage:[UIImage new]];
//            [self.navigationController.navigationBar setBackgroundImage:[UIImage new] forBarMetrics:UIBarMetricsDefault];
//            self.navigationController.navigationBar.titleTextAttributes = dic;
//        }
//        self.navigationController.navigationBar.translucent = YES;
        self.noData_view.hidden = NO;
    }
    
    
}
-(void)initUI{
    [self.view addSubview:self.tableView];
    [self.view addSubview:self.noData_view];
    [self.noData_view mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
  

}
-(DDscheduleNoDataView *)noData_view{
    if(!_noData_view){
        _noData_view = [[DDscheduleNoDataView alloc] init];
    }
    
    return _noData_view;
}
-(UITableView *)tableView{
    if(!_tableView){
        _tableView = [[UITableView alloc] initWithFrame:CGRectMake(0, 0,SCREENW, SCREENH-Navigation_Height-TabBar_Bottom) style:UITableViewStylePlain];
        _tableView.backgroundColor = [UIColor baseViewBackgroundColor];
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.delegate = self;
        _tableView.dataSource = self;
        if (@available(iOS 15.0, *)){
            _tableView.sectionHeaderTopPadding = 0;
        } // Fallback on earlier versions
        [_tableView registerClass:[DDScheduleTableViewCell class] forCellReuseIdentifier:@"DDScheduleTableViewCell"];
    }
    return _tableView;
}
-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.dataArray.count;
}
-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    DDScheduleTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"DDScheduleTableViewCell" forIndexPath:indexPath];
    if(indexPath.row < self.dataArray.count){
        [cell fillCell:self.dataArray[indexPath.row]];
    }
    return cell;
}
-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
     return 128;;
}

-(UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section{
    DDRepostSectionView *sectionView = [[DDRepostSectionView alloc] initWithFrame:CGRectMake(0, 0, SCREENW, 50)];
    sectionView.title_label.text = STRING(@"Schedule_Schedule_ScheduledPosts");
    sectionView.clear_btn.hidden = YES;
    return sectionView;;
}
-(CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{
    return 50;
}

-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    if(indexPath.row < self.dataArray.count){
        DDRepostModel *model  = self.dataArray[indexPath.row];
        __weak typeof(self)weakself = self;
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:nil preferredStyle:UIAlertControllerStyleActionSheet];
        
        UIAlertAction *action_ViewPost = [UIAlertAction actionWithTitle:STRING(@"Schedule_Schedule_ViewPost") style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
            DDRepostDetailViewController *VC = [[DDRepostDetailViewController alloc] init];
            VC.repostModel = model;
            [weakself.navigationController pushViewController:VC animated:YES];
        }];
        UIAlertAction *action_Editschedule = [UIAlertAction actionWithTitle:STRING(@"Schedule_Schedule_EditSchedule") style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
            DDshceduleTimeViewController *VC = [[DDshceduleTimeViewController alloc] init];
            VC.repostModel = model;
            VC.shceduleTimeType = edit_shceduleTimeType;
            [weakself.navigationController pushViewController:VC animated:YES];
            VC.callBack = ^{
                [weakself.view makeToast:STRING(@"Schedule_Schedule_RepostScheduled") duration:3.0 position:CSToastPositionCenter];
            };
        }];
        UIAlertAction *action_DeleteReminder = [UIAlertAction actionWithTitle:STRING(@"Schedule_Schedule_DeleteReminder") style:UIAlertActionStyleDestructive handler:^(UIAlertAction * _Nonnull action) {
           
            
            [weakself removeOneNotificationWithID:model.repostId];
            [[DDDataBaseTool shareInstance] removelSchedule:model.repostId];
            [weakself.dataArray removeObject:model];
            [weakself.tableView reloadData];
            [weakself reloadMainView];
            
        }];
        UIAlertAction *action_Cancel = [UIAlertAction actionWithTitle:STRING(@"Schedule_Schedule_Cancel") style:UIAlertActionStyleCancel handler:^(UIAlertAction * _Nonnull action) {
            
        }];
        [alert addAction:action_ViewPost];
        [alert addAction:action_Editschedule];
        [alert addAction:action_DeleteReminder];
        [alert addAction:action_Cancel];
        [self presentViewController:alert animated:YES completion:nil];
    }
}
//

-(void)removeAllexcrip{
    __weak typeof(self)weakself = self;
    NSMutableArray *tempArray = [self.dataArray  mutableCopy];
    [self.dataArray enumerateObjectsUsingBlock:^(DDRepostModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        NSComparisonResult result = [obj.scheduleTime compare:[NSDate date]];
        if(result == NSOrderedAscending) {
            [[DDDataBaseTool shareInstance] removelSchedule:obj.repostId];
            [weakself removeOneNotificationWithID:obj.repostId];
            [tempArray removeObject:obj];
        }
    }];
    self.dataArray = [tempArray mutableCopy];
    [self.tableView reloadData];
    [self reloadMainView];
    
}

// 移除某一个指定的通知
- (void)removeOneNotificationWithID:(NSString *)noticeId {
    UNUserNotificationCenter *center = [UNUserNotificationCenter currentNotificationCenter];
//    [center getPendingNotificationRequestsWithCompletionHandler:^(NSArray<UNNotificationRequest *> * _Nonnull requests) {}];

    [center removePendingNotificationRequestsWithIdentifiers:@[noticeId]];
}
//移除所有通知
- (void)removeAllNotification {
    UNUserNotificationCenter *center = [UNUserNotificationCenter currentNotificationCenter];
    [center removeAllPendingNotificationRequests];
}
@end
