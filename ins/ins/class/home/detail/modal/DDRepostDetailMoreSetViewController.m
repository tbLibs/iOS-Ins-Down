//
//  DDRepostDetailMoreSetViewController.m
//  ins
//
//  Created by DaVinci on 2023/8/1.
//

#import "DDRepostDetailMoreSetViewController.h"
#import "DDRepostDetailMoreSetHeadView.h"
#import "DDRepostDetailMoreSetView.h"

@interface DDRepostDetailMoreSetViewController ()
@property(nonatomic, strong) UIView *bgView;
@property(nonatomic, strong) UIView *contentView;
@property(nonatomic, strong) DDRepostDetailMoreSetHeadView *headView;
@property(nonatomic, strong) DDRepostDetailMoreSetView *CopyCaptionAutomatically_view;
@property(nonatomic, strong) DDRepostDetailMoreSetView *Caption_view;
@property(nonatomic, strong) DDRepostDetailMoreSetView *Location_view;


@property(nonatomic, strong) UITapGestureRecognizer *tapBehindGesture;
@end

@implementation DDRepostDetailMoreSetViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.tapBehindGesture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleTapBehind:)];
    [self.tapBehindGesture setNumberOfTapsRequired:1];
    [self.tapBehindGesture setCancelsTouchesInView:NO]; //So the user can still interact with controls in the modal view
    [[DDKitTool getMainWindow] addGestureRecognizer:self.tapBehindGesture];
    [self initUI];
}
-(void)dealloc{
    [[DDKitTool getMainWindow] removeGestureRecognizer:self.tapBehindGesture];
}
#pragma mark - UIGestureRecognizer Delegate
- (void)handleTapBehind:(UITapGestureRecognizer *)sender

{

    if (sender.state == UIGestureRecognizerStateEnded) {
        CGPoint location = [sender locationInView:nil];
        if (![self.view pointInside:[self.view convertPoint:location fromView:self.view.window] withEvent:nil]) {
          
            [self dismissViewControllerAnimated:YES completion:nil];

        }

    }

}
-(void)viewWillLayoutSubviews{
    [super viewWillLayoutSubviews];
    self.view.frame = CGRectMake(0,SCREENH-370-Navigation_Height, SCREENW, 370);
    self.view.sui_cornerRadius = 25;
    self.view.backgroundColor = [UIColor colorWithHexString:@"#232323"];
}
-(void)initUI{
    self.headView = [[DDRepostDetailMoreSetHeadView alloc] init];
    [self.view addSubview:self.headView];
    [self.headView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.right.left.equalTo(self.view);
        make.height.equalTo(@70);
    }];
    self.CopyCaptionAutomatically_view = [[DDRepostDetailMoreSetView alloc] init];
    self.CopyCaptionAutomatically_view.title_label.text = @"Copy caption automatically";
    self.CopyCaptionAutomatically_view.content_label.text = @"Copying the caption to your clipboard, allows you\nto paste ito Instagram manually";
    self.CopyCaptionAutomatically_view.detial_switch.hidden = NO;
    [self.CopyCaptionAutomatically_view.detial_switch setOn:self.isAutoCopy];
    self.CopyCaptionAutomatically_view.detail_imageView.hidden = YES;
    [self.view addSubview:self.CopyCaptionAutomatically_view];
    [self.CopyCaptionAutomatically_view mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.headView.mas_bottom);
        make.right.left.equalTo(self.view);
        make.height.equalTo(@90);
    }];
    self.Caption_view = [[DDRepostDetailMoreSetView alloc] init];
    self.Caption_view.detial_switch.hidden = YES;
    self.Caption_view.detail_imageView.hidden = NO;
    self.Caption_view.detail_imageView.image = [UIImage imageNamed:@"canCopy"];
    self.Caption_view.title_label.text = @"Caption";
    self.Caption_view.content_label.text = self.captions_string;
    [self.view addSubview:self.Caption_view];
    [self.Caption_view mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.CopyCaptionAutomatically_view.mas_bottom);
        make.right.left.equalTo(self.view);
        make.height.equalTo(@90);
    }];
    self.Location_view = [[DDRepostDetailMoreSetView alloc] init];
    self.Location_view.detial_switch.hidden = YES;
    self.Location_view.detail_imageView.hidden = NO;
    self.Location_view.detail_imageView.image = [UIImage imageNamed:@"unCopy"];
    self.Location_view.title_label.text = @"Location";
    self.Location_view.content_label.text = @"No location";
    self.Location_view.lineView.hidden = YES;
    [self.view addSubview:self.Location_view];
    [self.Location_view mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.Caption_view.mas_bottom);
        make.right.left.equalTo(self.view);
        make.height.equalTo(@90);
    }];
    __weak typeof(self)weakself =self;
    [self.Caption_view.detail_imageView sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
        UIPasteboard *pasteboard = [UIPasteboard generalPasteboard];
        pasteboard.string = weakself.captions_string;
        [weakself.view makeToast:STRING(@"Toast_Captioncopied")];
    }];
    [self.CopyCaptionAutomatically_view.detial_switch addTarget:self action:@selector(switchChanged:) forControlEvents:UIControlEventValueChanged];
    
}
-(void)switchChanged:(UISwitch *)detial_switch{
    if(self.callBack){
        self.callBack(detial_switch.isOn);
    }
    
}
@end
