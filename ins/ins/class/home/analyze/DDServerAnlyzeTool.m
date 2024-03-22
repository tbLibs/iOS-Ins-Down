//
//  DDServerAnlyzeTool.m
//  ins
//
//  Created by DaVinci on 2023/10/10.
//

#import "DDServerAnlyzeTool.h"
/*
 服务端解析
*/
@implementation DDServerAnlyzeTool
+ (instancetype)shareInstance{
    static DDServerAnlyzeTool *tool;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        tool = [[DDServerAnlyzeTool alloc] init];
    });
    return tool;
}
- (void)analyzeUrl:(NSString *)urlString ServerAnlyzeRequest:(ServerAnlyzeRequest)ServerAnlyzeRequest{

    __weak typeof(self)weakself = self;
    AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
    manager.responseSerializer = [AFHTTPResponseSerializer  serializer];
    NSDictionary *dict = [[NSUserDefaults standardUserDefaults] objectForKey:UserDefaultNetParameter];
    if([dict.allKeys containsObject:@"req_timeout"]){
        manager.requestSerializer.timeoutInterval = [[NSString sui_stringFromObject:dict[@"req_timeout"]] integerValue]?:60;
    }
    manager.responseSerializer.acceptableContentTypes  = [NSSet setWithObjects:@"text/html",@"application/json", @"text/json" ,@"text/javascript", nil];
    NSMutableDictionary *paramters = [[NSMutableDictionary alloc] init];
    [paramters setObject:urlString forKey:@"url"];
    [self addCommentWith:paramters];
    
    NSString *parametersString = [self URLString:paramters];
    NSString *encodeString =  [ASDESTools encodeDesCBCWithString:parametersString];
    NSDictionary *encoodeParameters = [[NSDictionary alloc] initWithObjectsAndKeys:encodeString,@"v",nil];
    NSDate *startTime = [NSDate date];
    [manager GET:@"https://ins.freeapptools.com/ins.php" parameters:encoodeParameters headers:nil progress:^(NSProgress * _Nonnull downloadProgress) {
            
        } success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
            NSString *des_string = [[NSString alloc] initWithData:responseObject encoding:NSUTF8StringEncoding];
            NSString *json_string= [ASDESTools decodeDesCBCWithString:des_string];
            if([[json_string mj_JSONObject] isKindOfClass:[NSDictionary class]]){
                NSDictionary *tempDict = [json_string mj_JSONObject];
                if(([tempDict sui_objectForKey:@"err_code"]) && ([tempDict sui_integerForKey:@"err_code"] == 0) &&([tempDict sui_objectForKey:@"data"])){
                    [weakself handleData:tempDict];
                }else{
                    ServerAnlyzeRequest(NO, nil);
                }
                
                
            }else{
                if(ServerAnlyzeRequest){
                    ServerAnlyzeRequest(NO, nil);
                }
            }

        } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error){
            if(ServerAnlyzeRequest){
                ServerAnlyzeRequest(NO, nil);
            }
        }];
}
/*
 encryption,Add parameters
 */
-(NSString *)URLString:(NSDictionary *)dict{
    __block NSString *paramString = @"m=url";
    [dict enumerateKeysAndObjectsUsingBlock:^(NSString *  _Nonnull key, NSString *   _Nonnull obj, BOOL * _Nonnull stop) {
       paramString = [paramString stringByAppendingString:[NSString stringWithFormat:@"&%@=%@",key,obj]];
    }];
    return [paramString copy];
}
-(void)addCommentWith:(NSMutableDictionary *)paramters{
    
    NSDictionary *dict = [[NSUserDefaults standardUserDefaults] objectForKey:UserDefaultIpinfo];
    if(dict){
        [paramters sui_setObj:dict[@"country"] forKey:@"country"];
        [paramters sui_setObj:dict[@"org"] forKey:@"isp"];
    }
    [paramters sui_setObj:[[NSBundle mainBundle] objectForInfoDictionaryKey:@"CFBundleIdentifier"] forKey:@"pk"];
    [paramters sui_setObj:[DDLanguageTool preferredLanguage] forKey:@"lang"];
    [paramters sui_setObj:[[[[NSBundle mainBundle] infoDictionary] objectForKey:@"CFBundleShortVersionString"] sui_replaceString:@"." withString:@""] forKey:@"ver"];
    [paramters sui_setObj:[[UIDevice currentDevice] uuid] forKey:@"uuid"];
    [paramters sui_setObj:[DDDeviceInfoTool networkType] forKey:@"network_type"];
    [paramters sui_setObj:[[NSUserDefaults standardUserDefaults] objectForKey:UserDefaultfirstInstallTime]?:@"" forKey:@"firstInstallTime"];
    [paramters sui_setObj:[DDDeviceInfoTool phoneSystemVersion] forKey:@"sdk"];
    [paramters sui_setObj:[DDDeviceInfoTool getOperatorInfomation] forKey:@"operator"];
    
}
/*
 Processing returned data
 */
-(void)handleData:(NSDictionary *)response_dict{
    
    
    
}
@end
