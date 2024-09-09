//
//  DDTool.m
//  ins
//
//  Created by DaVinci on 2023/8/8.
//

#import "DDTool.h"
#import "DDIAPViewController.h"
#import "DDIAPType2ViewController.h"

@implementation DDTool
+(void)pushIAPViewController{
    DDIAPType2ViewController *VC = [[DDIAPType2ViewController alloc] init];
    VC.modalPresentationStyle = UIModalPresentationFullScreen;
    [[[DDKitTool sharemanager] getCurrentRootViewController] presentViewController:VC animated:YES completion:^{
        
    }];
}
@end
