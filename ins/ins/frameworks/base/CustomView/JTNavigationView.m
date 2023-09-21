//
//  JTNavigationView.m
//  jingtan
//
//  Created by miaoxiansheng on 2017/4/6.
//  Copyright © 2017年 Beijing Jingtan Technology Co., Ltd. All rights reserved.
//

#import "JTNavigationView.h"
typedef NS_ENUM(NSUInteger, NavigationViewType) {
    NavigationViewTypeTitle,
    NavigationViewTypeImage,
    NavigationViewTypeTitleAndImage,
};

static const CGFloat topNavigationHeight = 44.0f;
@interface JTNavigationView()
@property (nonatomic,strong)void (^clickBlock)();

@end
@implementation JTNavigationView

+(instancetype)shareManager{
    return [[self alloc]init];
}

@end

@implementation JTNavigationLeftView
-(void)initWithTitle:(NSString *)title andNavi:(UIViewController *)vc andSEL:(SEL)clickAction
{
    NavigationViewType type;
    if (title == nil)
    {
        title = @"";
        type = NavigationViewTypeImage;
    }
    else
    {
        type = NavigationViewTypeTitleAndImage;
    }
    
    UIImageView * imageVie = [[UIImageView alloc] init];
    imageVie.image = [UIImage imageNamed:@"back"];
    imageVie.frame = CGRectMake(0, (topNavigationHeight - 18)/2, 10, 18);
    [self addSubview:imageVie];
    
    switch (type) {
        case NavigationViewTypeImage:
        {
            self.frame = CGRectMake(0, 0, imageVie.frame.size.width + imageVie.frame.origin.x + kNavigationViewSpace, topNavigationHeight);
            break;
        }
        case NavigationViewTypeTitleAndImage:
        {
            CGSize size = [JTViewTool getLabelActualSize:title andFont:kNavigationViewLeftTitleFont andLines:0 andlabelWidth:SCREENW];
            UILabel * label = [[UILabel alloc] init];
            label.backgroundColor = [UIColor clearColor];
            label.font = [UIFont systemFontOfSize:kNavigationViewLeftTitleFont];
            label.textColor = kNavigationViewLeftTitleColor;
            label.text = title;
            label.frame = CGRectMake(imageVie.frame.size.width + imageVie.frame.origin.x, (topNavigationHeight - size.height)/2, size.width, size.height);
            [self addSubview:label];
            
            self.frame = CGRectMake(0, 0, label.frame.origin.x + label.frame.size.width + kNavigationViewSpace, topNavigationHeight);
            break;
        }
        default:
        {
            break;
        }
    }
    
    UITapGestureRecognizer * tap = [[UITapGestureRecognizer alloc] initWithTarget:vc action:clickAction];
    [self addGestureRecognizer:tap];
    
    UIBarButtonItem * lestBar = [[UIBarButtonItem alloc] initWithCustomView:self];
    vc.navigationItem.leftBarButtonItem = lestBar;
}


-(void)initWithTitle:(NSString *)title andImage:(UIImage *)image andNavi:(UIViewController *)vc andSEL:(SEL)clickAction
{
    NavigationViewType type;
    
    if (title == nil && image != nil)
    {
        title = @"";
        type = NavigationViewTypeImage;
    }
    else if (image == nil && title != nil)
    {
        type = NavigationViewTypeTitle;
    }
    else
    {
        type = NavigationViewTypeTitleAndImage;
    }
    
    switch (type) {
        case NavigationViewTypeTitle: {
            CGSize size = [JTViewTool getLabelActualSize:title andFont:kNavigationViewLeftTitleFont andLines:0 andlabelWidth:SCREENW];
            UILabel * label = [[UILabel alloc] init];
            label.backgroundColor = [UIColor clearColor];
            label.font = [UIFont systemFontOfSize:kNavigationViewLeftTitleFont];
            label.textColor = kNavigationViewLeftTitleColor;
            label.text = title;
            label.frame = CGRectMake(0, (topNavigationHeight - size.height)/2, size.width, size.height);
            [self addSubview:label];
            
            self.frame = CGRectMake(0, 0,label.frame.size.width + label.frame.origin.x + kNavigationViewSpace, topNavigationHeight);
            break;
        }
        case NavigationViewTypeImage: {
            UIImageView * imageVie = [[UIImageView alloc] init];
            imageVie.frame = CGRectMake(0, (topNavigationHeight - image.size.height)/2, image.size.width, image.size.height);
            imageVie.image = image;
            [self addSubview:imageVie];
            
            self.frame = CGRectMake(4, 0, imageVie.frame.size.width + imageVie.frame.origin.x + kNavigationViewSpace, topNavigationHeight);
            break;
        }
        case NavigationViewTypeTitleAndImage: {
            UIImageView * imageVie = [[UIImageView alloc] init];
            imageVie.frame = CGRectMake(-7, (topNavigationHeight - image.size.height)/2, image.size.width, image.size.height);
            imageVie.image = image;
            [self addSubview:imageVie];
            
            CGSize size = [JTViewTool getLabelActualSize:title andFont:kNavigationViewLeftTitleFont andLines:0 andlabelWidth:SCREENW];
            UILabel * label = [[UILabel alloc] init];
            label.backgroundColor = [UIColor clearColor];
            label.font = [UIFont systemFontOfSize:kNavigationViewLeftTitleFont];
            label.textColor = kNavigationViewLeftTitleColor;
            label.text = title;
            label.frame = CGRectMake(imageVie.frame.size.width + imageVie.frame.origin.x+4, (topNavigationHeight - size.height)/2, size.width, size.height);
            [self addSubview:label];
            
            self.frame = CGRectMake(0, 0, label.frame.size.width + label.frame.origin.x + kNavigationViewSpace, topNavigationHeight);
            break;
        }
        default: {
            break;
        }
    }
    
    UITapGestureRecognizer * tap = [[UITapGestureRecognizer alloc] initWithTarget:vc action:clickAction];
    [self addGestureRecognizer:tap];
    
    UIBarButtonItem * lestBar = [[UIBarButtonItem alloc] initWithCustomView:self];
    vc.navigationItem.leftBarButtonItem = lestBar;
}


-(instancetype)initWithRightImageTitle:(NSString *)title andImage:(UIImage *)image andNavi:(UIViewController *)vc andSEL:(SEL)clickAction
{
    
    self = [super init];
    CGSize size = [JTViewTool getLabelActualSize:title andFont:14.0f andLines:0 andlabelWidth:SCREENW];
    UILabel * label = [[UILabel alloc] init];
    label.backgroundColor = [UIColor clearColor];
    label.font = [UIFont systemFontOfSize:14.0f];
    label.textColor = [UIColor blackColor];
    label.text = title;
    label.frame = CGRectMake(0, (topNavigationHeight - size.height)/2, size.width, size.height);
    [self addSubview:label];
    
    UIImageView * imageVie = [[UIImageView alloc] init];
    imageVie.frame = CGRectMake(label.frame.origin.x + label.frame.size.width, (topNavigationHeight - image.size.height)/2, image.size.width, image.size.height);
    imageVie.image = image;
    [self addSubview:imageVie];
    
    self.frame = CGRectMake(0, 0, imageVie.frame.size.width + imageVie.frame.origin.x + kNavigationViewSpace, topNavigationHeight);
    
    UITapGestureRecognizer * tap = [[UITapGestureRecognizer alloc] initWithTarget:vc action:clickAction];
    [self addGestureRecognizer:tap];
    
    UIBarButtonItem * lestBar = [[UIBarButtonItem alloc] initWithCustomView:self];
    vc.navigationItem.leftBarButtonItem = lestBar;
    
    return self;
}


@end

@implementation JTNavigationRightView
-(void)initWithTitle:(NSString *)title andImage:(UIImage *)image andTextColor:(UIColor *)color andNavi:(UIViewController *)vc andSEL:(SEL)clickAction
{
    NavigationViewType type;
    
    if (title == nil && image != nil)
    {
        title = @"";
        type = NavigationViewTypeImage;
    }
    else if (image == nil && title != nil)
    {
        type = NavigationViewTypeTitle;
    }
    else
    {
        type = NavigationViewTypeTitleAndImage;
    }
    
    switch (type) {
        case NavigationViewTypeTitle: {
            CGSize size = [JTViewTool getLabelActualSize:title andFont:kNavigationViewRightTitleFont andLines:0 andlabelWidth:SCREENW];
            UILabel * label = [[UILabel alloc] init];
            label.backgroundColor = [UIColor clearColor];
            label.font = [UIFont systemFontOfSize:kNavigationViewRightTitleFont];
            label.textColor = color?:kNavigationViewRightTitleColor;
            label.text = title;
            label.frame = CGRectMake(kNavigationViewSpace, (topNavigationHeight - size.height)/2, size.width, size.height);
            [self addSubview:label];
            
            self.frame = CGRectMake(0, 0,label.frame.size.width + label.frame.origin.x, topNavigationHeight);
            break;
        }
        case NavigationViewTypeImage: {
            UIImageView * imageVie = [[UIImageView alloc] init];
            imageVie.frame = CGRectMake(kNavigationViewSpace, (topNavigationHeight - image.size.height)/2, image.size.width, image.size.height);
            imageVie.image = image;
            [self addSubview:imageVie];
            
            self.frame = CGRectMake(0, 0, imageVie.frame.size.width + imageVie.frame.origin.x, topNavigationHeight);
            break;
        }
        case NavigationViewTypeTitleAndImage: {
            UIImageView * imageVie = [[UIImageView alloc] init];
            imageVie.frame = CGRectMake(kNavigationViewSpace, (topNavigationHeight - image.size.height)/2, image.size.width, image.size.height);
            imageVie.image = image;
            [self addSubview:imageVie];
            
            CGSize size = [JTViewTool getLabelActualSize:title andFont:kNavigationViewRightTitleFont andLines:0 andlabelWidth:SCREENW];
            UILabel * label = [[UILabel alloc] init];
            label.backgroundColor = [UIColor clearColor];
            label.font = [UIFont systemFontOfSize:kNavigationViewRightTitleFont];
            label.textColor = color?:kNavigationViewRightTitleColor;
            label.text = title;
            label.frame = CGRectMake(imageVie.frame.size.width + imageVie.frame.origin.x, (topNavigationHeight - size.height)/2, size.width, size.height);
            [self addSubview:label];
            
            self.frame = CGRectMake(0, 0, label.frame.size.width + label.frame.origin.x, topNavigationHeight);
            break;
        }
        default: {
            break;
        }
    }
    
    UITapGestureRecognizer * tap = [[UITapGestureRecognizer alloc] initWithTarget:vc action:clickAction ];
    [self addGestureRecognizer:tap];
    
    UIBarButtonItem * lestBar = [[UIBarButtonItem alloc] initWithCustomView:self];
    vc.navigationItem.rightBarButtonItem = nil;
    vc.navigationItem.rightBarButtonItem = lestBar;
    
}


-(void)initWithTitle:(NSString *)title andImage:(UIImage *)image andSize:(CGSize)imgSize andNavi:(UIViewController *)vc andSEL:(SEL)clickAction
{
    NavigationViewType type;
    
    if (title == nil && image != nil)
    {
        title = @"";
        type = NavigationViewTypeImage;
    }
    else if (image == nil && title != nil)
    {
        type = NavigationViewTypeTitle;
    }
    else
    {
        type = NavigationViewTypeTitleAndImage;
    }
    
    switch (type) {
        case NavigationViewTypeTitle: {
            CGSize size = [JTViewTool getLabelActualSize:title andFont:kNavigationViewRightTitleFont andLines:0 andlabelWidth:SCREENW];
            UILabel * label = [[UILabel alloc] init];
            label.backgroundColor = [UIColor clearColor];
            label.font = [UIFont systemFontOfSize:kNavigationViewRightTitleFont];
            label.textColor = kNavigationViewRightTitleColor;
            label.text = title;
            label.frame = CGRectMake(kNavigationViewSpace, (topNavigationHeight - size.height)/2, size.width, size.height);
            [self addSubview:label];
            
            self.frame = CGRectMake(0, 0,label.frame.size.width + label.frame.origin.x, topNavigationHeight);
            break;
        }
        case NavigationViewTypeImage: {
            UIImageView * imageVie = [[UIImageView alloc] init];
            imageVie.frame = CGRectMake(kNavigationViewSpace, (topNavigationHeight - imgSize.height)/2, imgSize.width, imgSize.height);
            imageVie.image = image;
            [self addSubview:imageVie];
            
            self.frame = CGRectMake(0, 0, imageVie.frame.size.width + imageVie.frame.origin.x, topNavigationHeight);
            break;
        }
        case NavigationViewTypeTitleAndImage: {
            CGSize size = [JTViewTool getLabelActualSize:title andFont:kNavigationViewRightTitleFont andLines:0 andlabelWidth:SCREENW];
            UILabel * label = [[UILabel alloc] init];
            label.backgroundColor = [UIColor clearColor];
            label.font = [UIFont systemFontOfSize:16];
            label.textColor = [UIColor whiteColor];
            label.text = title;
            label.frame = CGRectMake(0, (topNavigationHeight - size.height)/2, size.width, size.height);
            [self addSubview:label];
            
            UIImageView * imageVie = [[UIImageView alloc] init];
            imageVie.frame = CGRectMake(label.frame.size.width + label.frame.origin.x + 3, (topNavigationHeight - imgSize.height)/2, imgSize.width, imgSize.height);
            imageVie.image = image;
            [self addSubview:imageVie];
            
            self.frame = CGRectMake(0, 0, imageVie.frame.size.width + imageVie.frame.origin.x, topNavigationHeight);
            break;
        }
        default: {
            break;
        }
    }
    
    
    UITapGestureRecognizer * tap = [[UITapGestureRecognizer alloc] initWithTarget:vc action:clickAction];
    [self addGestureRecognizer:tap];
    
    UIBarButtonItem * lestBar = [[UIBarButtonItem alloc] initWithCustomView:self];
    vc.navigationItem.rightBarButtonItem = nil;
    vc.navigationItem.rightBarButtonItem = lestBar;
    
}

- (void)initWithTitle:(NSString *)title textColor:(UIColor *)textColor andImage:(UIImage *)image andSize:(CGSize)imgSize andNavi:(UIViewController *)vc andSEL:(SEL)clickAction {
    NavigationViewType type;
    
    if (title == nil && image != nil) {
        title = @"";
        type = NavigationViewTypeImage;
    } else if (image == nil && title != nil) {
        type = NavigationViewTypeTitle;
    } else {
        type = NavigationViewTypeTitleAndImage;
    }
    switch (type) {
        case NavigationViewTypeTitle: {
            CGSize size = [JTViewTool getLabelActualSize:title andFont:kNavigationViewRightTitleFont andLines:0 andlabelWidth:SCREENW];
            UILabel * label = [[UILabel alloc] init];
            label.backgroundColor = [UIColor clearColor];
            label.font = [UIFont systemFontOfSize:kNavigationViewRightTitleFont];
            label.textColor = textColor;
            label.textAlignment = NSTextAlignmentRight;
            label.text = title;
            label.frame = CGRectMake(kNavigationViewSpace, (topNavigationHeight - size.height)/2, size.width + 4, size.height);
            [self addSubview:label];
            
            self.frame = CGRectMake(0, 0,label.frame.size.width + label.frame.origin.x, topNavigationHeight);
            break;
        }
        case NavigationViewTypeImage: {
            UIImageView * imageVie = [[UIImageView alloc] init];
            imageVie.frame = CGRectMake(kNavigationViewSpace, (topNavigationHeight - imgSize.height)/2, imgSize.width, imgSize.height);
            imageVie.image = image;
            [self addSubview:imageVie];
            
            self.frame = CGRectMake(0, 0, imageVie.frame.size.width + imageVie.frame.origin.x, topNavigationHeight);
            break;
        }
        case NavigationViewTypeTitleAndImage: {
            UIImageView * imageVie = [[UIImageView alloc] init];
            imageVie.frame = CGRectMake(kNavigationViewSpace, (topNavigationHeight - imgSize.height)/2, imgSize.width, imgSize.height);
            imageVie.image = image;
            [self addSubview:imageVie];
            
            CGSize size = [JTViewTool getLabelActualSize:title andFont:kNavigationViewRightTitleFont andLines:0 andlabelWidth:SCREENW];
            UILabel * label = [[UILabel alloc] init];
            label.backgroundColor = [UIColor clearColor];
            label.font = [UIFont systemFontOfSize:14];
            label.textColor = textColor;
            label.textAlignment = NSTextAlignmentRight;
            label.text = title;
            label.frame = CGRectMake(imageVie.frame.size.width + imageVie.frame.origin.x, (topNavigationHeight - size.height)/2, size.width + 4, size.height);
            [self addSubview:label];
            
            self.frame = CGRectMake(0, 0, label.frame.size.width + label.frame.origin.x, topNavigationHeight);
            break;
        }
        default: {
            break;
        }
    }
    UITapGestureRecognizer * tap = [[UITapGestureRecognizer alloc] initWithTarget:vc action:clickAction];
    [self addGestureRecognizer:tap];
    
    UIBarButtonItem * lestBar = [[UIBarButtonItem alloc] initWithCustomView:self];
    vc.navigationItem.rightBarButtonItem = nil;
    vc.navigationItem.rightBarButtonItem = lestBar;
}


-(void)initWithTitle:(NSString *)title andImage:(UIImage *)image andNavi:(UIViewController *)vc andblock:(void(^)())clickBlock{
    NavigationViewType type;
    
    if (title == nil && image != nil)
    {
        title = @"";
        type = NavigationViewTypeImage;
    }
    else if (image == nil && title != nil)
    {
        type = NavigationViewTypeTitle;
    }
    else
    {
        type = NavigationViewTypeTitleAndImage;
    }
    
    switch (type) {
        case NavigationViewTypeTitle: {
//            CGSize size = [JTViewTool getLabelActualSize:title andFont:kNavigationViewRightTitleFont andLines:0 andlabelWidth:SCREENW];
            
            CGSize size = [JTViewTool getLabelSize:title andFont:[UIFont fontWithName:@"Poppins-Light" size:15] andLines:0 andlabelWidth:SCREENW];
            UILabel * label = [[UILabel alloc] init];
            label.backgroundColor = [UIColor clearColor];
            label.font = [UIFont fontWithName:@"Poppins-Light" size:15];
            label.textColor = [UIColor colorWithHexString:@"#CA88EC"];
            label.text = title;
            label.frame = CGRectMake(kNavigationViewSpace, (topNavigationHeight - size.height)/2, size.width, size.height);
            [self addSubview:label];
            
            self.frame = CGRectMake(0, 0,label.frame.size.width + label.frame.origin.x, topNavigationHeight);
            break;
        }
        case NavigationViewTypeImage: {
            UIImageView * imageVie = [[UIImageView alloc] init];
            imageVie.frame = CGRectMake(kNavigationViewSpace, (topNavigationHeight - image.size.height)/2, image.size.width, image.size.height);
            imageVie.image = image;
            [self addSubview:imageVie];
            
            self.frame = CGRectMake(0, 0, imageVie.frame.size.width + imageVie.frame.origin.x, topNavigationHeight);
            break;
        }
        case NavigationViewTypeTitleAndImage: {
            UIImageView * imageVie = [[UIImageView alloc] init];
            imageVie.frame = CGRectMake(kNavigationViewSpace, (topNavigationHeight - image.size.height)/2, image.size.width, image.size.height);
            imageVie.image = image;
            [self addSubview:imageVie];
            
            CGSize size = [JTViewTool getLabelActualSize:title andFont:kNavigationViewRightTitleFont andLines:0 andlabelWidth:SCREENW];
            UILabel * label = [[UILabel alloc] init];
            label.backgroundColor = [UIColor clearColor];
            label.font = [UIFont systemFontOfSize:kNavigationViewRightTitleFont];
            label.textColor = kNavigationViewRightTitleColor;
            label.text = title;
            label.frame = CGRectMake(imageVie.frame.size.width + imageVie.frame.origin.x, (topNavigationHeight - size.height)/2, size.width, size.height);
            [self addSubview:label];
            
            self.frame = CGRectMake(0, 0, label.frame.size.width + label.frame.origin.x, topNavigationHeight);
            break;
        }
        default: {
            break;
        }
    }
    self.clickBlock = clickBlock;
    UITapGestureRecognizer * tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(click)];
    [self addGestureRecognizer:tap];
    
    UIBarButtonItem * lestBar = [[UIBarButtonItem alloc] initWithCustomView:self];
    vc.navigationItem.rightBarButtonItem = nil;
    vc.navigationItem.rightBarButtonItem = lestBar;
    
}
-(void)click{
    self.clickBlock();
}


@end
