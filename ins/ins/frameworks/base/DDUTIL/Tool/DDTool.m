//
//  DDTool.m
//  ins
//
//  Created by DaVinci on 2023/8/8.
//

#import "DDTool.h"
#import "DDIAPViewController.h"

@implementation DDTool
+(void)pushIAPViewController{
    DDIAPViewController *VC = [[DDIAPViewController alloc] init];
    VC.modalPresentationStyle = UIModalPresentationFullScreen;
    [[[DDKitTool sharemanager] getCurrentRootViewController] presentViewController:VC animated:YES completion:^{
        
    }];
}
@end
