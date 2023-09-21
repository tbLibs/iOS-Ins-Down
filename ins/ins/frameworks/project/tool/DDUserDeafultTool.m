//
//  DDUserDeafultTool.m
//  ins
//
//  Created by DaVinci on 2023/9/4.
//

#define STANDARD_USER_DEFAULT  [NSUserDefaults standardUserDefaults]


static NSString *const UM_analyzeSuccessTimes = @"analyzeSuccessTimes";
static NSString *const UM_repostSuccessTimes = @"repostSuccessTimes";

#import "DDUserDeafultTool.h"

@implementation DDUserDeafultTool
+(void)setAnalyzeSuccessTimes:(NSInteger)analyzeSuccessTimes{
    [STANDARD_USER_DEFAULT setInteger:analyzeSuccessTimes forKey:UM_analyzeSuccessTimes];
    [STANDARD_USER_DEFAULT synchronize];
    
}
+ (NSInteger)analyzeSuccessTimes{
    return [STANDARD_USER_DEFAULT integerForKey:UM_analyzeSuccessTimes];
}

+ (void)setRepostSuccessTimes:(NSInteger)repostSuccessTimes{
    [STANDARD_USER_DEFAULT setInteger:repostSuccessTimes forKey:UM_repostSuccessTimes];
    [STANDARD_USER_DEFAULT synchronize];
}

+ (NSInteger)repostSuccessTimes{
    return [STANDARD_USER_DEFAULT integerForKey:UM_repostSuccessTimes];
}
@end
