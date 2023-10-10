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
    [manager GET:@"https://www.instagram.com/graphql/query" parameters:query headers:nil progress:^(NSProgress * _Nonnull downloadProgress) {
            
        } success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
            
//            weakself.isLoading = NO;
//            NSError *error;
//            NSData *jsonData = [NSJSONSerialization dataWithJSONObject:responseObject options:kNilOptions error:&error];
//              NSString *jsonString;
//              if (!jsonData) {
//                  [weakself.view makeToast:[NSString stringWithFormat:@"%@",error]];
//              }else{
//                  jsonString = [[NSString alloc]initWithData:jsonData encoding:NSUTF8StringEncoding];
//              }
//
//            NSDictionary *response_dict;
//            NSDictionary *dict;
//            if([responseObject isKindOfClass:[NSDictionary class]]){
//                if([((NSDictionary *)responseObject).allKeys containsObject:@"data"]){
//                    response_dict = responseObject[@"data"];
//                }
//            }
//            if([response_dict isKindOfClass:[NSDictionary class]] && [response_dict.allKeys containsObject:@"shortcode_media"]){
//                dict = responseObject[@"data"][@"shortcode_media"];
//            }
//
//            if(!dict || (dict == nil) || [dict isEqual:[NSNull null]]){
//
//                [[DDAnalyzeTool shareInstance] track:@"ins_resolve_fail_port" properties:@{ @"site": self.ins_url_trackType}];
//                [[DDAnalyzeTool shareInstance] server_track:@{ @"ins_url": url,@"type":self.ins_url_trackType,@"parse_client":@"ins",@"parse_result":@"0",@"consume_time":[NSString stringWithFormat:@"%ld",(long)(-[startTime timeIntervalSinceNow])],@"error_msg":[NSString stringWithFormat:@"%@",error.localizedDescription]?:@""}];
//
//
//                weakself.isLoading = NO;
//                DDNetWrongViewController *VC = [[DDNetWrongViewController alloc] init];
//                DDRepostDetailModal *modal = [[DDRepostDetailModal alloc] initWithPresentedViewController:VC presentingViewController:weakself];
//                VC.transitioningDelegate = modal;
//                [weakself presentViewController:VC animated:YES completion:^{
//                    if(weakself.repostRefreshTableViewCell){
//                       [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
//                        weakself.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
//                        weakself.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
//                        weakself.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
//                        weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
//                    }
//                }];
//                VC.callBack = ^{
//                    [weakself retryRepostIns];
//                };
//                return;
//            }
//            [[DDAnalyzeTool shareInstance] track:@"ins_resolve_success" properties:@{ @"site": self.ins_url_trackType}];
//            [[DDAnalyzeTool shareInstance] track:@"ins_resolve_success_port" properties:@{ @"site": self.ins_url_trackType}];
//            [[DDAnalyzeTool shareInstance] server_track:@{ @"ins_url": url,@"type":self.ins_url_trackType,@"parse_client":@"ins",@"parse_result":@"1",@"consume_time":[NSString stringWithFormat:@"%ld",(long)(-[startTime timeIntervalSinceNow])],@"error_msg":[NSString stringWithFormat:@"%@",error.localizedDescription]?:@""}];
//
//            NSString *tempText = @"";
//            DDRepostModel *model = [DDRepostModel mj_objectWithKeyValues:dict];
//            model.repostId = [NSString stringWithFormat:@"%@%ld",model.id,(long)[[NSDate date] timeIntervalSince1970]];
//            NSArray *tempedges = dict[@"edge_media_to_caption"][@"edges"];
//            if(tempedges.count > 0){
//                NSDictionary *tempDict = tempedges.firstObject;
//                tempText = [NSString stringWithFormat:@"%@",tempDict[@"node"][@"text"]];
//            }
//            model.contentText = tempText;
//            if([tempText containsString:@"#"]){
//                NSRange range = [tempText rangeOfString:@"#"];
//                if(range.location > 0){
//                    model.hasTags = [tempText substringFromIndex:range.location];
//                }
//
//            }else{
//                model.hasTags = @"";
//            }
//            NSDictionary *edge_sidecar_to_children = dict[@"edge_sidecar_to_children"][@"edges"];
//            model.media_Array = [edge_sidecar_to_children copy];
//
//            [[DDAnalyzeTool shareInstance] track:@"ins_download_star" properties:@{ @"site": self.ins_url_trackType}];
//
//            weakself.isLoading = NO;
//            [weakself.activeArray removeObjectAtIndex:0];
//            [weakself ReviewPopup];
//            if([model.__typename isEqualToString:@"GraphSidecar"]){
//                NSMutableArray *tempImages_array = [[NSMutableArray alloc] init];
//                NSMutableArray *tempVideo_array = [[NSMutableArray alloc] init];
//                for (NSDictionary *dict in  model.media_Array){
//                    DDRepostDetaiMedialModel *model = [DDRepostDetaiMedialModel mj_objectWithKeyValues:dict[@"node"]];
//                    if([model.__typename isEqualToString:@"GraphImage"]){
//                        [tempImages_array addObject:[NSURL URLWithString:model.display_url]];
//                    }else if ([model.__typename isEqualToString:@"GraphVideo"]){
//                        [tempVideo_array addObject:model.video_url];
//                    }
//                }
//
//                if(tempVideo_array.count > 0){
//                    [self downloadVideos:tempVideo_array WithURL:url completion:^{
//                        [[SDWebImagePrefetcher sharedImagePrefetcher] prefetchURLs:tempImages_array progress:^(NSUInteger noOfFinishedUrls, NSUInteger noOfTotalUrls) {
//
//                            } completed:^(NSUInteger noOfFinishedUrls, NSUInteger noOfSkippedUrls) {
//                                dispatch_async(dispatch_get_main_queue(), ^{
//                                    if(noOfSkippedUrls == 0){
//                                        [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:dict[@"owner"] contentText:model.contentText editContentText:model.contentText display_resources:dict[@"display_resources"] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId             display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
//                                        [weakself.activeArray insertObject:model atIndex:0];
//                                        [weakself.tableView reloadData];
//                                        [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": self.ins_url_trackType}];
//                                        DDUserDeafultTool.analyzeSuccessTimes++;
//                                    }else{
//                                        [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": self.ins_url_trackType}];
//                                        [weakself anylazeError];
//                                    }
//                                });
//                              }];
//                    }];
//                }else{
//                    [[SDWebImagePrefetcher sharedImagePrefetcher] prefetchURLs:tempImages_array progress:^(NSUInteger noOfFinishedUrls, NSUInteger noOfTotalUrls) {
//
//                        } completed:^(NSUInteger noOfFinishedUrls, NSUInteger noOfSkippedUrls) {
//                            dispatch_async(dispatch_get_main_queue(), ^{
//
//                                if(noOfSkippedUrls == 0){
//                                    [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:dict[@"owner"] contentText:model.contentText editContentText:model.contentText display_resources:dict[@"display_resources"] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
//                                    [weakself.activeArray insertObject:model atIndex:0];
//                                    [weakself.tableView reloadData];
//                                    [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": self.ins_url_trackType}];
//                                    DDUserDeafultTool.analyzeSuccessTimes++;
//                                }else{
//                                    [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": self.ins_url_trackType}];
//                                    [weakself anylazeError];
//                                }
//                            });
//
//                          }];
//                }
//            }else if ([model.__typename isEqualToString:@"GraphImage"]){
//                        [[SDWebImageDownloader sharedDownloader] downloadImageWithURL:[NSURL URLWithString:model.display_url] options:0 progress:^(NSInteger receivedSize, NSInteger expectedSize, NSURL * _Nullable targetURL) {
//
//                        } completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error, BOOL finished) {
//
//
//                                if(error){
//                                    [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": self.ins_url_trackType}];
//                                    [weakself anylazeError];
//                                }else{
//                                    dispatch_async(dispatch_get_main_queue(), ^{
//                                        [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:dict[@"owner"] contentText:model.contentText editContentText:model.contentText display_resources:dict[@"display_resources"] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
//                                        [weakself.activeArray insertObject:model atIndex:0];
//                                        [weakself.tableView reloadData];
//                                    });
//                                    [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": self.ins_url_trackType}];
//                                    DDUserDeafultTool.analyzeSuccessTimes++;
//                                    [[SDImageCache sharedImageCache]  storeImage:image forKey:model.display_url toDisk:YES completion:^{
//
//                                      }];
//
//                                }
//                        }];
//
//            }else if ([model.__typename isEqualToString:@"GraphVideo"]){
//                NSString *fullPath = [[DDCacheTool shareInstance] fullPath:model.video_url];
//
//                NSFileManager *fileManager = [NSFileManager defaultManager];
//                BOOL isDir = NO;
//                // fileExistsAtPath 判断一个文件或目录是否有效，isDirectory判断是否一个目录
//                BOOL existed = [fileManager fileExistsAtPath:fullPath isDirectory:&isDir];
//
//                if(existed){
//                    [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": self.ins_url_trackType}];
//                    DDUserDeafultTool.analyzeSuccessTimes++;
//                    [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:dict[@"owner"] contentText:model.contentText editContentText:model.contentText display_resources:dict[@"display_resources"] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
//                    [weakself.activeArray insertObject:model atIndex:0];
//                    [weakself.tableView reloadData];
//                    return;
//                }else{
//                    AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
//                    NSURL *urlNew = [NSURL URLWithString:model.video_url];
//                    NSURLRequest *request = [NSURLRequest requestWithURL:urlNew];
//                    NSURLSessionDownloadTask *task =[manager downloadTaskWithRequest:request progress:^(NSProgress * _Nonnull downloadProgress) {
//
//                     } destination:^NSURL * _Nonnull(NSURL * _Nonnull targetPath, NSURLResponse * _Nonnull response) {
//
//                         return [NSURL fileURLWithPath:fullPath];
//                  } completionHandler:^(NSURLResponse * _Nonnull response, NSURL * _Nullable filePath, NSError * _Nullable error) {
//
//                      if(!error){
//                          dispatch_async(dispatch_get_main_queue(), ^{
//                              [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:dict[@"owner"] contentText:model.contentText editContentText:model.contentText display_resources:dict[@"display_resources"] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
//                              [weakself.activeArray insertObject:model atIndex:0];
//                              [weakself.tableView reloadData];
//                          });
//                          [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": self.ins_url_trackType}];
//                          DDUserDeafultTool.analyzeSuccessTimes++;
//                      }else{
//                          [weakself anylazeError];
//                          [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": @"other"}];
//
//                      }
//                  }];
//                    [task resume];
//                }
//            }

            
        } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
//            [[DDAnalyzeTool shareInstance] track:@"ins_resolve_fail_port" properties:@{ @"site": self.ins_url_trackType}];
//            [[DDAnalyzeTool shareInstance] server_track:@{ @"ins_url": url,@"type":self.ins_url_trackType,@"parse_client":@"ins",@"parse_result":@"0",@"consume_time":[NSString stringWithFormat:@"%ld",(long)(-[startTime timeIntervalSinceNow])],@"error_msg":[NSString stringWithFormat:@"%@",error.localizedDescription]?:@""}];
//            [weakself new_requestServer:url];
        }];
}
@end
