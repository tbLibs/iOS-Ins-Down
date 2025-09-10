//
//  DDHashTagsDetailViewController.m
//  ins
//
//  Created by DaVinci on 2023/8/11.
//

#import "DDHashTagsDetailViewController.h"
#import "DDHasTagsDetailTableViewCell.h"
#import "DDHasTagsDetailHead.h"

@interface DDHashTagsDetailViewController ()<UITableViewDelegate,UITableViewDataSource>
@property(nonatomic, strong) UITableView *tableView;
@property(nonatomic, strong) DDHasTagsDetailHead *hasTagsDetailHead;
@end

@implementation DDHashTagsDetailViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self initUI];
    [[DDBurialPoint shared] pageName:@"insios_hashtag"];
}
-(void)initUI{
    [self.view addSubview:self.tableView];
    [self.view addSubview:self.hasTagsDetailHead];
}
- (DDHasTagsDetailHead *)hasTagsDetailHead{
    if(!_hasTagsDetailHead){
        _hasTagsDetailHead = [[DDHasTagsDetailHead alloc] initWithFrame:CGRectMake(0, 0, SCREENW, 80)];
        _hasTagsDetailHead.title_label.text = self.title_string;
    }
    
    return _hasTagsDetailHead;
}

-(UITableView *)tableView{
    if(!_tableView){
        _tableView =[[UITableView alloc] initWithFrame:CGRectMake(0, 80, SCREENW, SCREENH-TabBar_Height-Navigation_Height-80) style:UITableViewStylePlain];
        _tableView.backgroundColor = [UIColor baseViewBackgroundColor];
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.estimatedRowHeight = 50;
        [_tableView registerClass:[DDHasTagsDetailTableViewCell class] forCellReuseIdentifier:@"DDHasTagsDetailTableViewCell"];
        if (@available(iOS 15.0, *)){
            _tableView.sectionHeaderTopPadding = 0;
        }
    }
    return _tableView;
}

-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.dataArray.count;
}

-(UITableViewCell*)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    __weak typeof(self)weakself =self;
    DDHasTagsDetailTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"DDHasTagsDetailTableViewCell" forIndexPath:indexPath];
    if(indexPath.row < self.dataArray.count){
        [cell fillCell:self.dataArray[indexPath.row] title:self.title_string];
    }
    cell.callBackCopy = ^(NSString * _Nonnull title) {
        UIPasteboard *pasteboard = [UIPasteboard generalPasteboard];
        pasteboard.string = title;
        [weakself.view makeToast:STRING(@"Toast_hashTagscopied")];
        
        [[ThinkingAnalyticsSDK sharedInstance] track:@"copy_hashtags"];
    };
    cell.callBackShare = ^(NSString * _Nonnull title) {
        NSString *textToShare = title;
        NSArray *activityItems = @[textToShare];
        UIActivityViewController *activityVC = [[UIActivityViewController alloc]initWithActivityItems:activityItems applicationActivities:nil];
        [self presentViewController:activityVC animated:YES completion:^{
            
        }];
        // 分享之后的回调
        activityVC.completionWithItemsHandler = ^(UIActivityType  _Nullable activityType, BOOL completed, NSArray * _Nullable returnedItems, NSError * _Nullable activityError) {
            if (completed) {
                
            } else  {
                
            }
            
        };
        [[ThinkingAnalyticsSDK sharedInstance] track:@"share_hashtags"];
    };
    return cell;
}

-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return UITableViewAutomaticDimension;
}
@end
