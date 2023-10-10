//
//  DDINSURLAnalyzeTool.h
//  ins
//
//  Created by DaVinci on 2023/9/27.
//

#import <Foundation/Foundation.h>
#import "DDRepostModel.h"

NS_ASSUME_NONNULL_BEGIN


typedef void (^LoginNetAnalyzeRequest)(BOOL success, DDRepostModel * _Nullable model);

@interface DDINSURLAnalyzeTool : NSObject
+ (instancetype)shareInstance;
//-(void)LoginWebView;

-(void)analyzeUrl:(NSString *)urlString loginNetAnalyzeRequest:(LoginNetAnalyzeRequest )LoginNetAnalyzeRequest;

-(void)analyzeReelorPostWithUrl:(NSString *)urlString loginNetAnalyzeRequest:(LoginNetAnalyzeRequest )LoginNetAnalyzeRequest;
@end

NS_ASSUME_NONNULL_END
