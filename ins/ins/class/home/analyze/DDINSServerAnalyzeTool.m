//
//  DDINSServerAnalyzeTool.m
//  ins
//
//  Created by DaVinci on 2023/10/10.
//

#import "DDINSServerAnalyzeTool.h"
/*
 ins接口解析
*/

@implementation DDINSServerAnalyzeTool
+ (instancetype)shareInstance{
    static DDINSServerAnalyzeTool *tool;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        tool = [[DDINSServerAnalyzeTool alloc] init];
    });
    return tool;
}
-(void)analyzeUrl:(NSString *)urlString INSServerAnalyzeRequest:(INSServerAnalyzeRequest)INSServerAnalyzeRequest{
   
    __weak typeof(self)weakself = self;
    NSString *shortcode_String = @"";
    NSString *path = [NSURL URLWithString:urlString].path;
    NSArray *tempArray = [path componentsSeparatedByString:@"/"];
    
    if(tempArray.count > 2){
        shortcode_String = [NSString stringWithFormat:@"{\"shortcode\":\"%@\"}",tempArray[2]];
    }
    NSMutableDictionary *query  = [[NSMutableDictionary alloc] init];
    [query setObject:shortcode_String forKey:@"variables"];
    NSDictionary *dict = [[NSUserDefaults standardUserDefaults] objectForKey:UserDefaultNetParameter];
    if([dict.allKeys containsObject:@"query_hash"]){
        [query setObject:dict[@"query_hash"]?:@"" forKey:@"query_hash"];
    }

    NSDate *startTime = [NSDate date];
    AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
    if([dict.allKeys containsObject:@"req_timeout"]){
        manager.requestSerializer.timeoutInterval = [[NSString sui_stringFromObject:dict[@"req_timeout"]] integerValue]?:60;
    }
    
    
    // 创建谓词格式
       NSString *predicateFormat = @"SELF MATCHES %@";
       
       // 定义正则表达式模式
       NSString *tvPattern = @".*\\/tv\\/.*";
       NSString *reelPattern = @".*\\/reel\\/.*";
       
       // 创建谓词对象
       NSPredicate *tvPredicate = [NSPredicate predicateWithFormat:predicateFormat, tvPattern];
       NSPredicate *reelPredicate = [NSPredicate predicateWithFormat:predicateFormat, reelPattern];
       
    
    NSString *queryUrl = @"https://www.instagram.com/graphql/query";
       // 判断链接类型
       if ([tvPredicate evaluateWithObject:urlString] || [reelPredicate evaluateWithObject:urlString]) {
           queryUrl = @"https://www.instagram.com/graphql/query";
       }  else {
           queryUrl = @"https://www.instagram.com/graphql/query/embed/captioned";
       }
    
    
    [manager GET:queryUrl parameters:query headers:nil progress:^(NSProgress * _Nonnull downloadProgress) {
            
        } success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
            
            
        } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
            
            
        }];
}
@end
