//
//  DDINSServerAnalyzeTool_Login.h
//  ins
//
//  Created by DaVinci on 2023/10/10.
//

#import <Foundation/Foundation.h>
#import "DDRepostModel.h"
typedef void (^LoginNetAnalyzeRequest)(BOOL success, DDRepostModel * _Nullable model);
NS_ASSUME_NONNULL_BEGIN

@interface DDINSServerAnalyzeTool_Login : NSObject
+ (instancetype)shareInstance;

-(void)analyzeUrl:(NSString *)urlString loginNetAnalyzeRequest:(LoginNetAnalyzeRequest )LoginNetAnalyzeRequest;

-(void)analyzeReelorPostWithUrl:(NSString *)urlString loginNetAnalyzeRequest:(LoginNetAnalyzeRequest )LoginNetAnalyzeRequest;
@end

NS_ASSUME_NONNULL_END
