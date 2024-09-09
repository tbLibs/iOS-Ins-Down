//
//  DDMyAccountViewController.m
//  ins
//
//  Created by DaVinci on 2023/9/5.
//

#import "DDMyAccountViewController.h"
#import "DDMyAcountTableViewCell.h"

@interface DDMyAccountViewController ()<UITableViewDelegate,UITableViewDataSource>
@property (nonatomic,strong) UITableView *tableView;
@property (nonatomic,strong) NSArray *dataArray;
@end

@implementation DDMyAccountViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.navigationItem.title = STRING(@"Menu_Accounts");
    [[JTNavigationLeftView shareManager] initWithTitle:nil andImage:[UIImage imageNamed:@"back_dark"] andNavi:self andSEL:@selector(back)];
    [self.view addSubview:self.tableView];
}
-(void)back{
    [super back];
    [self.navigationController popViewControllerAnimated:YES];
}
-(UITableView *)tableView{
    if(!_tableView){
        _tableView = [[UITableView alloc] initWithFrame:CGRectMake(0, 0, SCREENW, SCREENW-Navigation_Height) style:UITableViewStylePlain];
        _tableView.backgroundColor = [UIColor baseViewBackgroundColor];
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.delegate = self;
        _tableView.dataSource = self;
        [_tableView registerClass:[DDMyAcountTableViewCell class] forCellReuseIdentifier:@"DDMyAcountTableViewCell"];
        if (@available(iOS 15.0, *)){
            _tableView.sectionHeaderTopPadding = 0;
        }
    }
    
    return _tableView;
}

-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    if([[NSUserDefaults standardUserDefaults] boolForKey:USER_INS_login]){
        return 1;
    }else{
        return 0;
    }
    
}
-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    
    DDMyAcountTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"DDMyAcountTableViewCell"];
    return cell;
}
-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return 70;
}

- (UISwipeActionsConfiguration *)tableView:(UITableView *)tableView trailingSwipeActionsConfigurationForRowAtIndexPath:(NSIndexPath *)indexPath{
    __weak typeof(self)weakself =self;
        UIContextualAction *deleteRowAction = [UIContextualAction contextualActionWithStyle:UIContextualActionStyleDestructive title:@"Delete" handler:^(UIContextualAction * _Nonnull action, __kindof UIView * _Nonnull sourceView, void (^ _Nonnull completionHandler)(BOOL)) {
                    [[NSUserDefaults standardUserDefaults] setBool:NO forKey:USER_INS_login];
                    [weakself.tableView reloadData];
              }];
            deleteRowAction.backgroundColor = [UIColor colorWithHexString:@"#EF3748"];
            deleteRowAction.image = [UIImage imageNamed:@"delete"];
           UISwipeActionsConfiguration *config = [UISwipeActionsConfiguration configurationWithActions:@[deleteRowAction]];
           config.performsFirstActionWithFullSwipe = false;
           return config;
    
}
@end
