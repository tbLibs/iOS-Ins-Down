//
//  DDViewController.m
//  AIPhoto
//
//  Created by DaVinci on 2023/5/19.
//

#import "DDViewController.h"
static const CGFloat topNavigationHeight = 44.0f;
@interface DDViewController ()
@property(nonatomic, strong) UIImageView *right_imageView;
@property(nonatomic, strong) UIView *right_View;
@end

@implementation DDViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor baseViewBackgroundColor];
    [DDThemColorTool StatusBarStyle];

    UIView *right_Viewv = [[UIView alloc] init];
    UIImage *image = [UIImage imageNamed:@"VIP"];
    UIImageView * imageVie = [[UIImageView alloc] init];
    imageVie.frame = CGRectMake(kNavigationViewSpace, (topNavigationHeight - image.size.height)/2, image.size.width, image.size.height);
    imageVie.image = image;
    [right_Viewv addSubview:imageVie];
    right_Viewv.frame = CGRectMake(0, 0, imageVie.frame.size.width + imageVie.frame.origin.x , topNavigationHeight);
    UITapGestureRecognizer * tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(GoIapVC)];
    [right_Viewv addGestureRecognizer:tap];
    UIBarButtonItem * lestBar = [[UIBarButtonItem alloc] initWithCustomView:right_Viewv];
    self.navigationItem.rightBarButtonItem = lestBar;
    if (DDVipTool.isVip) {
//        imageVie.image = [UIImage imageNamed:@"VIP"];
        right_Viewv.hidden = YES;
    }else{
//        imageVie.image = [UIImage imageNamed:@"Try_all_features_for_free"];
        right_Viewv.hidden = NO;
    }
    self.right_View = right_Viewv;
    self.right_imageView = imageVie;
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(ChangeVipStyle) name:USER_VIP_Statue_Change object:nil];
}
-(void)GoIapVC{
    [DDTool pushIAPViewController];
    
}
- (void)back{

    
}

-(void)ChangeVipStyle{
    if (DDVipTool.isVip) {
//        self.right_imageView.image = [UIImage imageNamed:@"VIP"];
//        self.right_View.userInteractionEnabled = NO;
        self.right_View.hidden = YES;
    }else{
//        self.right_imageView.image = [UIImage imageNamed:@"Try_all_features_for_free"];
        self.right_View.hidden = NO;
    }
}
@end
