//
//  InsGuideIntroVC.m
//  ins
//
//  Created by 王哲 on 2024/9/9.
//

#import "InsGuideIntroVC.h"
#import "InsGuidePurchaseVC.h"
@interface InsGuideIntroVC ()
@property(nonatomic,strong)UILabel *introLab;
@property(nonatomic,strong)UIImageView *introView;
@property(nonatomic,assign)NSInteger currentIndex;
@property(nonatomic,strong)UIButton *introBtn;
@property(nonatomic,strong)NSArray *titleArr;
@property(nonatomic,strong)NSArray *imgArr;
@end

@implementation InsGuideIntroVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.currentIndex=0;
    UIImageView *imgView=[[UIImageView alloc]initWithImage:[UIImage imageNamed:@"bg_guidepage"]];
    [self.view addSubview:imgView];
    [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.bottom.left.right.equalTo(self.view);
    }];
    
    [self.view addSubview:self.introLab];
    [self.introLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(34);
        make.right.offset(-34);
        make.top.offset(76*kScaleHeight);
        make.height.mas_equalTo(132*kScaleHeight);
    }];
    [self.view addSubview:self.introView];
    [self.introView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(28);
        make.right.offset(-28);
        make.top.equalTo(self.introLab.mas_bottom).offset(42*kScaleHeight);
        make.height.mas_equalTo(400*kScaleHeight);
    }];
    [self.view addSubview:self.introBtn];
    [self.introBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(43);
        make.right.offset(-43);
        make.top.equalTo(self.introView.mas_bottom).offset(50*kScaleHeight);
        make.height.mas_equalTo(54);
    }];
    [self refreshViewByIndex];
    // Do any additional setup after loading the view.
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self.navigationController setNavigationBarHidden:YES animated:YES];
}

-(UILabel *)introLab{
    if(!_introLab){
        _introLab=[[UILabel alloc]init];
        _introLab.textColor=[UIColor whiteColor];
        _introLab.numberOfLines=0;
        _introLab.textAlignment=NSTextAlignmentLeft;
        _introLab.font=[UIFont fontWithName:@"OpenSans-ExtraBold" size:32*kScaleHeight];
    }
    return _introLab;
}

-(UIImageView *)introView{
    if(!_introView){
        _introView=[[UIImageView alloc]init];
        _introView.contentMode=UIViewContentModeScaleAspectFit;
    }
    return _introView;
}

-(UIButton *)introBtn{
    if(!_introBtn){
        _introBtn=[UIButton buttonWithType:0];
        _introBtn.backgroundColor=[UIColor whiteColor];
        _introBtn.layer.cornerRadius=27;
        [_introBtn setTitle:STRING(@"Continue") forState:UIControlStateNormal];
        [_introBtn setTitleColor:gRGB(81, 45, 222) forState:UIControlStateNormal];
        [_introBtn addTarget:self action:@selector(toContinue) forControlEvents:UIControlEventTouchUpInside];
        _introBtn.titleLabel.font=[UIFont boldSystemFontOfSize:18];
    }
    return _introBtn;
}

-(NSArray *)titleArr{
    if(!_titleArr){
        _titleArr=[NSArray array];
//        _titleArr=@[STRING(@"Repost\nVideos, Stories\nAnd Reels"),STRING(@"Share\nAnd Save\nWhat You Like"),STRING(@"Boost Your Likes\nWith\nAl Captions")];
        _titleArr=@[@"Who Unfollowed,\nVisited,\nBlocked & More",
                    @"Save And Repost\nVideos, Stories\nAnd Reels",
                    @"Get More Likes\nWith Smart\nAI Captions"];
    }
    return _titleArr;
}

-(NSArray *)imgArr{
    if(!_imgArr){
        _imgArr=[NSArray array];
        _imgArr=@[@"img_guidepage_01",@"img_guidepage_02",@"img_guidepage_03"];
    }
    return _imgArr;
}

-(void)toContinue{
    if (self.currentIndex == 1) {
        // 弹出好评弹窗
        [[ArmchairTool shared] showArmchair];
    } else if(self.currentIndex>=2){
        InsGuidePurchaseVC *vc=[[InsGuidePurchaseVC alloc]init];
        vc.modalPresentationStyle=UIModalPresentationFullScreen;
        [self presentViewController:vc animated:YES completion:nil];
        [[NSUserDefaults standardUserDefaults] setBool:YES forKey:@"isNotShowGuide"];
        [[NSUserDefaults standardUserDefaults] synchronize];
        
        [[DDBurialPoint shared] pageName:@"insios_OB1_intro3"];
        return;
    }
    self.currentIndex+=1;
    [self refreshViewByIndex];
}

-(void)refreshViewByIndex{
    if (self.currentIndex == 0) {
        [[DDBurialPoint shared] pageName:@"insios_OB1_intro1"];
    } else if (self.currentIndex == 1) {
        [[DDBurialPoint shared] pageName:@"insios_OB1_intro2"];
    }
    
    
    self.introLab.text=self.titleArr[self.currentIndex];
    self.introView.image=[UIImage imageNamed:self.imgArr[self.currentIndex]];
}

/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

@end
