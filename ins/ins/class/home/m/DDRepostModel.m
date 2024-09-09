//
//  DDRepostModel.m
//  ins
//
//  Created by DaVinci on 2023/7/28.
//

#import "DDRepostModel.h"
@implementation DDRepostdisplayRecourceModel

@end
@implementation DDRepostownerModel

@end
@implementation DDRepostModel
+(NSDictionary *)mj_objectClassInArray{
    return @{
        @"display_resources":@"DDRepostdisplayRecourceModel"
    };
}
@end
