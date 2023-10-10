//
//  DDServerAnlyzeTool.h
//  ins
//
//  Created by DaVinci on 2023/10/10.
//

#import <Foundation/Foundation.h>
#import "DDRepostModel.h"
NS_ASSUME_NONNULL_BEGIN
typedef void (^ServerAnlyzeRequest)(BOOL success, DDRepostModel * _Nullable model);
@interface DDServerAnlyzeTool : NSObject
+ (instancetype)shareInstance;

-(void)analyzeUrl:(NSString *)urlString ServerAnlyzeRequest:(ServerAnlyzeRequest )ServerAnlyzeRequest;
@end

NS_ASSUME_NONNULL_END
