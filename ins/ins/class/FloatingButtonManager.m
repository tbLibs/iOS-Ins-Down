//
//  FloatingButtonManager.m
//  UniversalTVRemoteControl
//
//  Created by 123 on 2024/8/28.
//

#import "FloatingButtonManager.h"
@interface FloatingButtonManager ()

@property (strong, nonatomic) UIButton *floatingButton;

@end
@implementation FloatingButtonManager
+ (instancetype)sharedManager {
    static FloatingButtonManager *sharedManager = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedManager = [[self alloc] init];
    });
    return sharedManager;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        [self setupFloatingButton];
    }
    return self;
}

- (void)setupFloatingButton {
    // Initialize the floating button
    self.floatingButton = [UIButton buttonWithType:UIButtonTypeCustom];
    
    // Set the frame size and position
    self.floatingButton.frame = CGRectMake(0, 0, 60, 60);
    
    // Set the background color
    self.floatingButton.backgroundColor = [UIColor colorWithRed:104/255.0 green:71/255.0 blue:237/255.0 alpha:1.0];
    
    // Set the corner radius
    self.floatingButton.layer.cornerRadius = 30;
    self.floatingButton.layer.masksToBounds = YES;
    
    // Set the title and title color
    [self.floatingButton setTitle:@"Report" forState:UIControlStateNormal];
    self.floatingButton.titleLabel.font=[UIFont systemFontOfSize:14];
    [self.floatingButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    
    // Add target for button action
    [self.floatingButton addTarget:self action:@selector(floatingButtonTapped) forControlEvents:UIControlEventTouchUpInside];
    
    // Set initial position to bottom-right
    [self updateButtonPosition];
    
    // Make the button visible on all view controllers
    UIWindow *keyWindow = [UIApplication sharedApplication].keyWindow;
    [keyWindow addSubview:self.floatingButton];
}

- (void)updateButtonPosition {
    UIWindow *keyWindow = [UIApplication sharedApplication].keyWindow;
    CGFloat xPosition = CGRectGetWidth(keyWindow.frame) - 60 - 20;
    CGFloat yPosition = CGRectGetHeight(keyWindow.frame) - 120 - 20;
    self.floatingButton.frame = CGRectMake(xPosition, yPosition, 60, 60);
    [keyWindow bringSubviewToFront:self.floatingButton];
}

- (void)floatingButtonTapped {
    NSString *eventLogs = [[EventLogger sharedInstance].events componentsJoinedByString:@"\n"];
    NSString *documentsDirectory = [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES) firstObject];
    NSString *filePath = [documentsDirectory stringByAppendingPathComponent:@"eventLogs.txt"];
    NSError *error;
    [eventLogs writeToFile:filePath atomically:YES encoding:NSUTF8StringEncoding error:&error];
    if (error) {
        NSLog(@"写入文件出错: %@", error);
    }
    NSURL *fileURL = [NSURL fileURLWithPath:filePath];
    
    UIActivityViewController *activityViewController = [[UIActivityViewController alloc] initWithActivityItems:@[fileURL] applicationActivities:nil];
    if (UI_USER_INTERFACE_IDIOM() == UIUserInterfaceIdiomPad) {
        CGFloat width = UIScreen.mainScreen.bounds.size.width;
        CGFloat height = UIScreen.mainScreen.bounds.size.height;
        activityViewController.popoverPresentationController.sourceView = self.currentViewController.view; // 确保设置一个视图
        activityViewController.popoverPresentationController.sourceRect = CGRectMake(width / 2, height / 2, 1, 1); // 居中弹出
        activityViewController.popoverPresentationController.permittedArrowDirections = UIPopoverArrowDirectionAny; // 允许任意方向的箭头
        activityViewController.modalPresentationStyle = UIModalPresentationFullScreen;
    }
    [self.currentViewController presentViewController:activityViewController animated:YES completion:nil];
    
    [EventLogger sharedInstance].events = [NSMutableArray array];
}

- (void)showFloatingButton {
    self.floatingButton.hidden = NO;
    [self updateButtonPosition];
}

- (void)hideFloatingButton {
    self.floatingButton.hidden = YES;
}

- (BOOL)isFloatingButtonVisible {
    return !self.floatingButton.hidden;
}
@end
