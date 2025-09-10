//
//  DDEditCaptionViewController.m
//  ins
//
//  Created by DaVinci on 2023/8/15.
//

#import "DDEditCaptionViewController.h"
#import "DDRepostDetailMoreSetView.h"

@interface DDEditCaptionViewController ()
@property(nonatomic, strong) UIButton *button_copy;
@property(nonatomic, strong) UIButton *button_edit;
@property(nonatomic, strong) UIButton *button_reset;
@property(nonatomic, strong) DDRepostDetailMoreSetView *CopyCaptionAutomatically_view;
@property(nonatomic, strong) UITextView *textView;
@property (nonatomic, strong) UIToolbar *keyboardToolbar;
@end

@implementation DDEditCaptionViewController
-(void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    [[ThinkingAnalyticsSDK sharedInstance] track:@"enter_caption"];
    [[DDBurialPoint shared] pageName:@"insios_repost_editcaption"];
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.navigationItem.title = STRING(@"EditCaption_Edit");
    [[JTNavigationLeftView shareManager] initWithTitle:nil andImage:[UIImage imageNamed:@"back_dark"] andNavi:self andSEL:@selector(back)];
    [self initUI];
}

-(void)back{
    [super back];
    if(self.isAutoCopy){
        if(self.callBack){
            self.callBack(self.textView.text);
        }
    }else{
        
    }
    [self.navigationController popViewControllerAnimated:YES];
}
-(void)initUI{
    UILabel *title_label = [[UILabel alloc] init];
    title_label.textColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.5];
    title_label.font = [UIFont fontWithName:@"Poppins-Regular" size:12];
    title_label.text = STRING(@"EditCaption_CaptionTemplate");
    [self.view addSubview:title_label];
    [title_label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.view).offset(12);
        make.left.equalTo(self.view).offset(21);
    }];
    
    
    UIView *content_view = [[UIView alloc] init];
    content_view.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
    content_view.sui_cornerRadius = 10;
    [self.view addSubview:content_view];
    [content_view mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(21);
        make.right.equalTo(self.view).offset(-21);
        make.top.equalTo(title_label.mas_bottom).offset(12);
        make.height.mas_equalTo(SCREENW*0.8);
    }];
    
    [self.view addSubview:self.button_copy];
    [self.button_copy mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.equalTo(@((SCREENW-84)/3));
        make.top.equalTo(content_view.mas_bottom).offset(30);
        make.left.equalTo(self.view).offset(21);
        make.height.equalTo(self.button_copy.mas_width).multipliedBy(0.8);
    }];
    [self.view addSubview:self.button_edit];
    [self.button_edit mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.equalTo(@((SCREENW-84)/3));
        make.top.equalTo(content_view.mas_bottom).offset(30);
        make.centerX.equalTo(self.view);
        make.height.equalTo(self.button_edit.mas_width).multipliedBy(0.8);
    }];
    [self.view addSubview:self.button_reset];
    [self.button_reset mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.equalTo(@((SCREENW-84)/3));
        make.top.equalTo(content_view.mas_bottom).offset(30);
        make.right.equalTo(self.view).offset(-21);
        make.height.equalTo(self.button_reset.mas_width).multipliedBy(0.8);
    }];
    
    
    UIView *line_view = [[UIView alloc] init];
    line_view.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
    [self.view addSubview:line_view];
    [line_view mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(21);
        make.right.equalTo(self.view).offset(-21);
        make.top.equalTo(self.button_reset.mas_bottom).offset(30);
        make.height.mas_equalTo(1);
    }];
    self.CopyCaptionAutomatically_view = [[DDRepostDetailMoreSetView alloc] init];
    self.CopyCaptionAutomatically_view.title_label.text = STRING(@"EditCaption_Copycaptionautomatically");
    self.CopyCaptionAutomatically_view.content_label.text = STRING(@"EditCaption_Copycaptionautomatically_content");
    self.CopyCaptionAutomatically_view.detial_switch.hidden = NO;
    self.CopyCaptionAutomatically_view.lineView.hidden = YES;
    [self.CopyCaptionAutomatically_view.detial_switch setOn:self.isAutoCopy];
    self.CopyCaptionAutomatically_view.detail_imageView.hidden = YES;
    [self.view addSubview:self.CopyCaptionAutomatically_view];
    [self.CopyCaptionAutomatically_view mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(line_view.mas_bottom).offset(12);
        make.right.left.equalTo(self.view);
        make.height.equalTo(@90);
    }];
    
    
    self.textView = [[UITextView alloc] init];
    self.textView.backgroundColor = [UIColor clearColor];
    self.textView.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
    self.textView.font = [UIFont fontWithName:@"Poppins-Regular" size:15];
    self.textView.text = self.caption_string;
    [content_view addSubview:self.textView];
    [self.textView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(content_view).offset(20);
        make.top.equalTo(content_view).offset(20);
        make.right.equalTo(content_view).offset(-20);
        make.bottom.equalTo(content_view).offset(-10);
    }];
    
    // 创建工具条
    self.keyboardToolbar = [[UIToolbar alloc] init];
    [self.keyboardToolbar sizeToFit];
    // 创建自定义按钮
    UIBarButtonItem *flexibleSpace = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace target:nil action:nil];
    UIBarButtonItem *doneButton = [[UIBarButtonItem alloc] initWithTitle:STRING(@"EditCaption_Done") style:UIBarButtonItemStyleDone target:self action:@selector(doneButtonTapped:)];
    
    // 将按钮添加到工具条
    NSArray *toolbarItems = @[flexibleSpace, doneButton];
    [self.keyboardToolbar setItems:toolbarItems];
    
    // 将工具条设置为输入视图的输入辅助视图
    self.textView.inputAccessoryView = self.keyboardToolbar;
    
    
    
    __weak typeof(self)weakself = self;
    
    [self.button_copy sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
      
        UIPasteboard *pasteboard = [UIPasteboard generalPasteboard];
        if(pasteboard.string.length == 0) return;
        pasteboard.string = weakself.textView.text;
        [self.view makeToast:STRING(@"EditCaption_copysuccessfully") duration:2.0 position:CSToastPositionCenter];
        
        [[ThinkingAnalyticsSDK sharedInstance] track:@"copy_caption"];
    }];
    [self.button_edit sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
        [weakself.textView becomeFirstResponder];
        [[ThinkingAnalyticsSDK sharedInstance] track:@"edit_caption"];
    }];
    
    [self.button_reset sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
        weakself.textView.text = weakself.originCaption_string;
        [[ThinkingAnalyticsSDK sharedInstance] track:@"reset_caption"];
    }];
    [self.CopyCaptionAutomatically_view.detial_switch addTarget:self action:@selector(switchChanged:) forControlEvents:UIControlEventValueChanged];
}
-(void)switchChanged:(UISwitch *)detial_switch{
    self.isAutoCopy = detial_switch.isOn;
}

- (void)doneButtonTapped:(UIBarButtonItem *)sender {
    // 处理点击完成按钮的操作，例如隐藏键盘
    [self.textView resignFirstResponder]; // 或者使用UITextView
}

-(UIButton *)button_copy{
    if(!_button_copy){
        
        _button_copy = [UIButton buttonWithType:UIButtonTypeCustom];
        _button_copy.titleLabel.font = [UIFont fontWithName:@"Poppins-Regular" size:15];
        [_button_copy setImage:[UIImage imageNamed:@"post_copy"] forState:UIControlStateNormal];
        [_button_copy setTitle:STRING(@"EditCaption_Copy") forState:UIControlStateNormal];
        [_button_copy setTitleColor:[UIColor colorWithHexString:@"#FFFFFF"] forState:UIControlStateNormal];
        CGFloat spacing = 6.0; // 调整图片和文字之间的间距
        CGSize imageSize = _button_copy.imageView.image.size;
        CGSize titleSize = [_button_copy.titleLabel.text sizeWithAttributes:@{NSFontAttributeName: _button_copy.titleLabel.font}];
        
        _button_copy.titleEdgeInsets = UIEdgeInsetsMake(0.0, -imageSize.width, -imageSize.height - spacing, 0.0);
        _button_copy.imageEdgeInsets = UIEdgeInsetsMake(-titleSize.height - spacing, 0.0, 0.0, -titleSize.width);
        _button_copy.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        _button_copy.sui_cornerRadius = 10;
        
        
    }
    
    return _button_copy;
}

-(UIButton *)button_edit{
    if(!_button_edit){
        _button_edit = [UIButton buttonWithType:UIButtonTypeCustom];
        _button_edit.titleLabel.font = [UIFont fontWithName:@"Poppins-Regular" size:15];
        [_button_edit setImage:[UIImage imageNamed:@"post_edit"] forState:UIControlStateNormal];
        [_button_edit setTitle:STRING(@"EditCaption_Edit") forState:UIControlStateNormal];
        [_button_edit setTitleColor:[UIColor colorWithHexString:@"#FFFFFF"] forState:UIControlStateNormal];
        CGFloat spacing = 6.0; // 调整图片和文字之间的间距
        CGSize imageSize = _button_edit.imageView.image.size;
        CGSize titleSize = [_button_edit.titleLabel.text sizeWithAttributes:@{NSFontAttributeName: _button_edit.titleLabel.font}];
        
        _button_edit.titleEdgeInsets = UIEdgeInsetsMake(0.0, -imageSize.width, -imageSize.height - spacing, 0.0);
        _button_edit.imageEdgeInsets = UIEdgeInsetsMake(-titleSize.height - spacing, 0.0, 0.0, -titleSize.width);
        _button_edit.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        _button_edit.sui_cornerRadius = 10;
        
    }
    return _button_edit;
}

-(UIButton *)button_reset{
    if(!_button_reset){
        _button_reset = [UIButton buttonWithType:UIButtonTypeCustom];
        _button_reset.titleLabel.font = [UIFont fontWithName:@"Poppins-Regular" size:15];
        [_button_reset setImage:[UIImage imageNamed:@"post_reset"] forState:UIControlStateNormal];
        [_button_reset setTitle:STRING(@"EditCaption_Reset") forState:UIControlStateNormal];
        [_button_reset setTitleColor:[UIColor colorWithHexString:@"#FFFFFF"] forState:UIControlStateNormal];
        CGFloat spacing = 6.0; // 调整图片和文字之间的间距
        CGSize imageSize = _button_reset.imageView.image.size;
        CGSize titleSize = [_button_reset.titleLabel.text sizeWithAttributes:@{NSFontAttributeName: _button_reset.titleLabel.font}];
        
        _button_reset.titleEdgeInsets = UIEdgeInsetsMake(0.0, -imageSize.width, -imageSize.height - spacing, 0.0);
        _button_reset.imageEdgeInsets = UIEdgeInsetsMake(-titleSize.height - spacing, 0.0, 0.0, -titleSize.width);
        _button_reset.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        _button_reset.sui_cornerRadius = 10;
    }
    return _button_reset;
}
@end
