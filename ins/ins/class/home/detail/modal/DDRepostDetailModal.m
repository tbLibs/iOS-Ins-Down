//
//  DDRepostDetailModal.m
//  ins
//
//  Created by DaVinci on 2023/8/1.
//

#import "DDRepostDetailModal.h"

@implementation DDRepostDetailModal

- (UIPresentationController* )presentationControllerForPresentedViewController:(UIViewController *)presented presentingViewController:(UIViewController *)presenting sourceViewController:(UIViewController *)source
{
    return self;
}
- (instancetype)initWithPresentedViewController:(UIViewController *)presentedViewController presentingViewController:(UIViewController *)presentingViewController
{
    self = [super initWithPresentedViewController:presentedViewController presentingViewController:presentingViewController];
    
    if (self) {
        // 在自定义动画效果的情况下，苹果强烈建议设置为 UIModalPresentationCustom自定义
        presentedViewController.modalPresentationStyle = UIModalPresentationCustom;
    }
    return self;
}
- (void)presentationTransitionWillBegin
{
    // 背景遮罩
    UIView *dimmingView = [[UIView alloc] initWithFrame:self.containerView.bounds];
    dimmingView.backgroundColor = [[UIColor colorWithHexString:@"#010101"] colorWithAlphaComponent:0.4];
    dimmingView.opaque = YES; //是否透明
    dimmingView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [dimmingView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(dimmingViewTapped:)]];
    [self.containerView addSubview:dimmingView]; // 添加到动画容器View中。
    
    
}
#pragma mark 点击了背景遮罩view
- (void)dimmingViewTapped:(UITapGestureRecognizer*)sender
{
    [self.presentedViewController dismissViewControllerAnimated:YES completion:NULL];
}

@end
