//
//  DDHowToRepostViewController.m
//  ins
//
//  Created by DaVinci on 2023/8/9.
//

#import "DDHowToRepostViewController.h"
#import "DDRepostView_noData.h"

@interface DDHowToRepostViewController ()
@property(nonatomic, strong) DDRepostView_noData *noData;
@end

@implementation DDHowToRepostViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [[JTNavigationLeftView shareManager] initWithTitle:nil andImage:[UIImage imageNamed:@"back_dark"] andNavi:self andSEL:@selector(back)];
    self.navigationItem.title = STRING(@"Setting_Howtorepost");
    [self initUI];
}
-(void)initUI{
    self.noData =[[DDRepostView_noData alloc] initWithFrame:self.view.bounds];
    [self.view addSubview:self.noData];
}
-(void)back{
    [super back];
    [self.navigationController popViewControllerAnimated:YES];
    
}
@end
