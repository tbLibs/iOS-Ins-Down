//
//  DDHomeViewController.m
//  ins
//
//  Created by DaVinci on 2023/10/10.
//

#import "DDHomeViewController.h"


#import "DDRepostTableViewCell.h"
#import "DDRepostRefreshTableViewCell.h"

@interface DDHomeViewController ()<UITableViewDelegate,UITableViewDataSource>
@property(nonatomic, strong) UITableView *tableView;
@end

@implementation DDHomeViewController

- (void)viewDidLoad {
    [super viewDidLoad];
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
        }
        [_tableView registerClass:[DDRepostTableViewCell class] forCellReuseIdentifier:@"DDRepostTableViewCell"];
        [_tableView registerClass:[DDRepostRefreshTableViewCell class] forCellReuseIdentifier:@"DDRepostRefreshTableViewCell"];
    }
    return _tableView;
}
-(NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    return 2;
}
-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return 10;
}
-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    return [UITableViewCell new];
}
@end
