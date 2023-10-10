//
//  DDINSServerAnalyzeTool.h
//  ins
//
//  Created by DaVinci on 2023/10/10.
//

#import <Foundation/Foundation.h>
#import "DDRepostModel.h"
NS_ASSUME_NONNULL_BEGIN
typedef void (^INSServerAnalyzeRequest)(BOOL success, DDRepostModel * _Nullable model);
@interface DDINSServerAnalyzeTool : NSObject
+ (instancetype)shareInstance;

-(void)analyzeUrl:(NSString *)urlString INSServerAnalyzeRequest:(INSServerAnalyzeRequest )INSServerAnalyzeRequest;
@end

NS_ASSUME_NONNULL_END
