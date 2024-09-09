//
//  DDINSServerAnalyzeTool_Login.m
//  ins
//
//  Created by DaVinci on 2023/10/10.
//

#import "DDINSServerAnalyzeTool_Login.h"
#import "DDWebViewInsLoginViewController.h"
#import "DDNavigationController.h"
#import "DDRepostModel.h"
#import "DDRepostDetaiMedialModel.h"
/*
 ins接口登陆解析
*/

@implementation DDINSServerAnalyzeTool_Login
+ (instancetype)shareInstance{
    
    static DDINSServerAnalyzeTool_Login *instance;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[DDINSServerAnalyzeTool_Login alloc] init];
    });
    return instance;
}
-(void)analyzeUrl:(NSString *)urlString loginNetAnalyzeRequest:(LoginNetAnalyzeRequest )LoginNetAnalyzeRequest{
    
    if([[NSURL URLWithString:urlString].path containsString:@"/s/"] || [[NSURL URLWithString:urlString].path containsString:@"/stories/"]){
        [self analyzeStoryWithUrl:urlString loginNetAnalyzeRequest:LoginNetAnalyzeRequest];
        
    }else{
        [self analyzeReelorPostWithUrl:urlString loginNetAnalyzeRequest:LoginNetAnalyzeRequest];
    }
    
    
    
}

-(void)analyzeStoryWithUrl:(NSString *)urlString loginNetAnalyzeRequest:(LoginNetAnalyzeRequest )LoginNetAnalyzeRequest{
    NSString *mediaID = [self getMediaIdFromURL:urlString];
    NSString *link_Url = [NSString stringWithFormat:@"https://i.instagram.com/api/v1/feed/reels_media/?reel_ids=%@",mediaID];
    AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
    NSString *sessionID =  [NSString stringWithFormat:@"sessionid=%@",[[NSUserDefaults standardUserDefaults] objectForKey:USER_INS_login_SessionID]?:@""];
    NSString *userAgent = [[NSUserDefaults standardUserDefaults] objectForKey:USER_INS_login_UserAgent];
    [manager.requestSerializer setValue:sessionID forHTTPHeaderField:@"Cookie"];
    [manager.requestSerializer setValue:userAgent forHTTPHeaderField:@"User-Agent"];
    [manager.requestSerializer setValue:@"1217981644879628" forHTTPHeaderField:@"x-ig-app-id"];
     __weak typeof(self)weakself = self;
    [manager GET:link_Url parameters:nil headers:@{} progress:^(NSProgress * _Nonnull downloadProgress) {
        } success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
            if(LoginNetAnalyzeRequest){
                LoginNetAnalyzeRequest(YES, [weakself createPostDataFromItem:responseObject[@"items"][0]]);
            }
        } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
            if(LoginNetAnalyzeRequest){
                LoginNetAnalyzeRequest(NO, nil);
            }

        }];
    
}

-(void)analyzeReelorPostWithUrl:(NSString *)urlString loginNetAnalyzeRequest:(LoginNetAnalyzeRequest )LoginNetAnalyzeRequest{
    NSString *mediaID = [self getMediaIdFromURL:urlString];
    NSString *link_Url = [NSString stringWithFormat:@"https://i.instagram.com/api/v1/media/%@/info/",mediaID];
    AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
    NSString *sessionID =  [NSString stringWithFormat:@"sessionid=%@",[[NSUserDefaults standardUserDefaults] objectForKey:USER_INS_login_SessionID]?:@""];
    NSString *userAgent = [[NSUserDefaults standardUserDefaults] objectForKey:USER_INS_login_UserAgent];
    [manager.requestSerializer setValue:sessionID forHTTPHeaderField:@"Cookie"];
    [manager.requestSerializer setValue:userAgent forHTTPHeaderField:@"User-Agent"];
    [manager.requestSerializer setValue:@"1217981644879628" forHTTPHeaderField:@"x-ig-app-id"];
     __weak typeof(self)weakself = self;
    [manager GET:link_Url parameters:nil headers:@{} progress:^(NSProgress * _Nonnull downloadProgress) {
        } success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
            if(LoginNetAnalyzeRequest){
                LoginNetAnalyzeRequest(YES, [weakself createPostDataFromItem:responseObject[@"items"][0]]);
            }
        } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
            if(LoginNetAnalyzeRequest){
                LoginNetAnalyzeRequest(NO, nil);
            }
        }];
}



- (NSString *)getMediaIdFromURL:(NSString *)url {
    NSString *reelUrl = [url copy];
    
    // 如果URL中不包含"/?"，则替换第一个问号为"/?"
    if (![reelUrl containsString:@"/?"]) {
        NSRange questionMarkRange = [reelUrl rangeOfString:@"?"];
        if (questionMarkRange.location != NSNotFound) {
            reelUrl = [reelUrl stringByReplacingCharactersInRange:questionMarkRange withString:@"/?"];
        }
    }
    
    // 使用正则表达式提取Short Code
    NSRegularExpression *regex = [NSRegularExpression regularExpressionWithPattern:@"(?<=/reel/|/p/|/tv/)(.*)(?=/\\??)" options:0 error:nil];
    NSTextCheckingResult *match = [regex firstMatchInString:reelUrl options:0 range:NSMakeRange(0, reelUrl.length)];
    
    if (match) {
        NSString *shortCode = [reelUrl substringWithRange:[match rangeAtIndex:1]];
        
        // 将Short Code 转换为数字
        long long num = 0;
        NSString *alphabet = @"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_";
        NSInteger base = alphabet.length;
        
        if (shortCode.length >= 38) {
            return nil;
        }
        
        for (int i = 0; i < shortCode.length; i++) {
            unichar c = [shortCode characterAtIndex:i];
            num *= base;
            num += [alphabet rangeOfString:[NSString stringWithFormat:@"%c", c]].location;
        }
        
        return [NSString stringWithFormat:@"%lld", num];
    }
    
    return nil;
}
- (DDRepostModel *)createPostDataFromItem:(NSDictionary *)item {
        NSDictionary *owner = [item objectForKey:@"user"];
        DDRepostModel *insPostData = [[DDRepostModel alloc] init];
        insPostData.repostId = [NSString stringWithFormat:@"%@%ld",[item objectForKey:@"id"] ?: @"",(long)[[NSDate date] timeIntervalSince1970]];
        // 获取用户信息
        insPostData.owner = [[DDRepostownerModel alloc] init];
        insPostData.owner.profile_pic_url = [owner objectForKey:@"profile_pic_url"]?:@"";
        insPostData.owner.username = [owner objectForKey:@"username"] ?: @"";
        insPostData.owner.full_name = [owner objectForKey:@"full_name"] ?: @"";
        insPostData.contentText =  @"";
        id captionObject = [item objectForKey:@"caption"];
        if (captionObject && ![captionObject isKindOfClass:[NSNull class]]) {
            id textObject = [captionObject objectForKey:@"text"];
            if (textObject && ![textObject isKindOfClass:[NSNull class]]) {
                insPostData.contentText = textObject;
            }
        }
    
            NSDictionary *dict = @{@"src":item[@"image_versions2"][@"candidates"][0][@"url"]?:@""
            };
            DDRepostdisplayRecourceModel *displayRecourceModel = [DDRepostdisplayRecourceModel mj_objectWithKeyValues:dict];
            insPostData.display_resources = @[displayRecourceModel];
            insPostData.display_resources_array = @[dict];
    
        //展示信息

        NSInteger mediaType = [[item objectForKey:@"media_type"] integerValue];
    
        switch (mediaType) {
            case 2: {
                // video
                                                                                               
                insPostData.video_url = item[@"video_versions"][0][@"url"] ?: @"";
                insPostData.__typename = @"GraphVideo";
                break;
            }
            case 8: {
                // 多张图片和视频
                insPostData.__typename = @"GraphSidecar";
                                                                                                
                NSArray *carouselMedias = [item objectForKey:@"carousel_media"];
                NSMutableArray *mediaArray = [[NSMutableArray alloc] init];
                if (carouselMedias) {
                    for (NSDictionary *carouselMedia in carouselMedias) {
                        DDRepostDetaiMedialModel *detailModel = [[DDRepostDetaiMedialModel alloc] init];

                        if ([carouselMedia[@"media_type"] integerValue] == 2) {
                            // 视频
                            detailModel.__typename = @"GraphVideo";
                            detailModel.display_url = carouselMedia[@"image_versions2"][@"candidates"][0][@"url"] ?: @"";
                            detailModel.video_url = carouselMedia[@"video_versions"][0][@"url"] ?: @"";

                        } else if ([carouselMedia[@"media_type"] integerValue] == 1) {
                            // 图片
                            detailModel.__typename = @"GraphImage";
                            detailModel.display_url = carouselMedia[@"image_versions2"][@"candidates"][0][@"url"] ?: @"";
                            detailModel.video_url = carouselMedia[@"image_versions2"][@"candidates"][0][@"url"] ?: @"";
                        }
                        [mediaArray addObject:@{@"node":[detailModel mj_keyValues]}];
                    }

                }
                insPostData.media_Array = mediaArray;
                break;
            }
            case 1: {
                insPostData.__typename = @"GraphImage";
                
//                // 单张图片

                insPostData.display_url = item[@"image_versions2"][@"candidates"][0][@"url"]?:@"";
                break;
            }
            default:
                break;
        }
        return insPostData;
}
@end
