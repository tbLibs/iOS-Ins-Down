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
            
            
//            dispatch_async(dispatch_get_main_queue(), ^{
//
//                NSString *des_string = [[NSString alloc] initWithData:responseObject encoding:NSUTF8StringEncoding];
//                NSString *json_string= [ASDESTools decodeDesCBCWithString:des_string];
//
//                NSDictionary *tempDict = [json_string mj_JSONObject];
//
//                if([tempDict.allKeys containsObject:@"err_code"]){
//                    if([[NSString sui_stringFromObject:tempDict[@"err_code"]] integerValue] != 0){
//                        [[DDAnalyzeTool shareInstance] track:@"ins_resolve_fail_server" properties:@{ @"site": weakself.ins_url_trackType}];
//                        NSString *error = @"";
//                        if([tempDict.allKeys containsObject:@"err_msg"]){
//                            error = tempDict[@"err_msg"];
//                        }
//                        [[DDAnalyzeTool shareInstance] server_track:@{ @"ins_url": URL,@"type":@"story",@"parse_client":@"client",@"parse_result":@"0",@"consume_time":[NSString stringWithFormat:@"%ld",(long)(-[startTime timeIntervalSinceNow])],@"error_msg":error?:@""}];
//
////                        weakself.isLoading = NO;
////                        [UIView animateWithDuration:1.0 animations:^{
////                            weakself.wrong_View.frame = CGRectMake(20, StatusBar_Height, SCREENW-40, 100);
////                        } completion:^(BOOL finished) {
////                            dispatch_async(dispatch_get_main_queue(), ^{
////                                if(weakself.repostRefreshTableViewCell){
////                                    [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
////                                    weakself.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
////                                    weakself.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
////                                    weakself.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
////                                    weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
////
////                                }
////                            });
////                          dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
////                                [UIView animateWithDuration:1.0 animations:^{
////                                    weakself.wrong_View.frame = CGRectMake(20, -100, SCREENW-40, 100);
////                                                } completion:^(BOOL finished) {}];
////                                        });
////
////                        }];
//                        [weakself loginAnalyzelinkUrl:URL];
//                        return;
//                    }
//                }
//                if((!tempDict[@"data"])){
//                    [[DDAnalyzeTool shareInstance] track:@"ins_resolve_fail_server" properties:@{ @"site": weakself.ins_url_trackType}];
//                    NSString *error = @"";
//                    if([tempDict.allKeys containsObject:@"err_msg"]){
//                        error = tempDict[@"err_msg"];
//                    }
//                    [[DDAnalyzeTool shareInstance] server_track:@{ @"ins_url": URL,@"type":weakself.ins_url_trackType,@"parse_client":@"client",@"parse_result":@"0",@"consume_time":[NSString stringWithFormat:@"%ld",(long)(-[startTime timeIntervalSinceNow])],@"error_msg":error?:@""}];
////                    weakself.isLoading = NO;
////                    [UIView animateWithDuration:1.0 animations:^{
////                        weakself.wrong_View.frame = CGRectMake(20, StatusBar_Height, SCREENW-40, 100);
////                    } completion:^(BOOL finished) {
////                        dispatch_async(dispatch_get_main_queue(), ^{
////                            if(weakself.repostRefreshTableViewCell){
////                                [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
////                                weakself.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
////                                weakself.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
////                                weakself.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
////                                weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
////
////                            }
////                        });
////                      dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
////                            [UIView animateWithDuration:1.0 animations:^{
////                                weakself.wrong_View.frame = CGRectMake(20, -100, SCREENW-40, 100);
////                                            } completion:^(BOOL finished) {}];
////                                    });
////
////                    }];
//                    [weakself loginAnalyzelinkUrl:URL];
//                    return;
//                }
//
////                //解析成功
////                [[DDAnalyzeTool shareInstance] track:@"ins_resolve_success" properties:@{ @"site": weakself.ins_url_trackType}];
////                [[DDAnalyzeTool shareInstance] track:@"ins_resolve_success_server" properties:@{ @"site": weakself.ins_url_trackType}];
//
//             //ins相同格式处理
//
//
//                if([tempDict[@"data"] isKindOfClass:[NSDictionary class]] && [((NSDictionary *)tempDict[@"data"]).allKeys containsObject:@"shortcode_media"]){
//                    [weakself handleData_Post_oneImage:tempDict url:URL];
//                    return;
//                }
//
//
//
//
//
//
//                NSString *tempText = @"";
//                NSDictionary *dict = tempDict[@"data"];
//                DDRepostModel *model = [DDRepostModel mj_objectWithKeyValues:dict];
//
//                model.repostId = [NSString stringWithFormat:@"%@%ld",model.author,(long)[[NSDate date] timeIntervalSince1970]];
//                model.__typename = @"story";
//                model.contentText = model.title;
//                NSDictionary *ower = @{@"username":model.author?:@"",@"profile_pic_url":model.author_imageurl?:@""};
//                model.owner = [DDRepostownerModel mj_objectWithKeyValues:ower];
//                model.repostStuate = 1;
//                NSArray *dispaly_resources = [[NSArray alloc] init];
//                NSArray *tempArray = [[NSArray alloc] init];
//
//                if(model.media_list.count  == 0){
//
//                    weakself.isLoading = NO;
//                    [UIView animateWithDuration:1.0 animations:^{
//                        weakself.wrong_View.frame = CGRectMake(20, StatusBar_Height, SCREENW-40, 100);
//                    } completion:^(BOOL finished) {
//                        dispatch_async(dispatch_get_main_queue(), ^{
//                            if(weakself.repostRefreshTableViewCell){
//                              [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
//                                weakself.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
//                                weakself.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
//                                weakself.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
//                                weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
//
//                            }
//                        });
//                      dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
//                            [UIView animateWithDuration:1.0 animations:^{
//                                weakself.wrong_View.frame = CGRectMake(20, -100, SCREENW-40, 100);
//                                            } completion:^(BOOL finished) {}];
//                                    });
//
//                    }];
//                    return;
//                }
//
//                weakself.isLoading = NO;
//                [weakself.activeArray removeObjectAtIndex:0];
//                [[DDAnalyzeTool shareInstance] track:@"ins_download_star" properties:@{ @"site": weakself.ins_url_trackType}];
//
//                for (int i = 0; i< model.media_list.count; i++) {
//
//                    NSDictionary *dict = model.media_list[i];
//                    if([dict[@"media_type"] isEqualToString:@"Post-Video"]){
//
//                        if([NSString sui_stringFromObject:dict[@"thumbnail_url"]].length > 0){
//                            dispaly_resources = @[[DDRepostdisplayRecourceModel mj_objectWithKeyValues:@{@"src":dict[@"thumbnail_url"]}]];
//                            model.display_resources = dispaly_resources;
//                            tempArray = [[NSArray alloc] initWithObjects:[NSDictionary dictionaryWithObjectsAndKeys:dict[@"thumbnail_url"],@"src", nil], nil];
//                        }
//
//                        NSString *fullPath = [[DDCacheTool shareInstance] fullPath:dict[@"media_url"]];
//                        NSFileManager *fileManager = [NSFileManager defaultManager];
//                        BOOL isDir = NO;
//                        // fileExistsAtPath 判断一个文件或目录是否有效，isDirectory判断是否一个目录
//                        BOOL existed = [fileManager fileExistsAtPath:fullPath isDirectory:&isDir];
//
//                        if(existed){
//                            [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
//                            [weakself.activeArray insertObject:model atIndex:0];
//                            [weakself.tableView reloadData];
//                            [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
//                            DDUserDeafultTool.analyzeSuccessTimes++;
//                            return;
//                        }else{
//                            AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
//                            NSURL *urlNew = [NSURL URLWithString:dict[@"media_url"]];
//                            NSURLRequest *request = [NSURLRequest requestWithURL:urlNew];
//                            NSURLSessionDownloadTask *task =[manager downloadTaskWithRequest:request progress:^(NSProgress * _Nonnull downloadProgress) {
//
//                             } destination:^NSURL * _Nonnull(NSURL * _Nonnull targetPath, NSURLResponse * _Nonnull response) {
//
//                                 return [NSURL fileURLWithPath:[NSString stringWithFormat:@"%@.mp4",fullPath]];
//                          } completionHandler:^(NSURLResponse * _Nonnull response, NSURL * _Nullable filePath, NSError * _Nullable error) {
//                              if(i == model.media_list.count - 1){
//                                  dispatch_async(dispatch_get_main_queue(), ^{
//                                      [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
//                                      [weakself.activeArray insertObject:model atIndex:0];
//                                      [weakself.tableView reloadData];
//                                  });
//                              }
//                              if(!error){
//                                  [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
//                                  DDUserDeafultTool.analyzeSuccessTimes++;
//
//                              }else{
//                                  [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": weakself.ins_url_trackType}];
//                              }
//                          }];
//                            [task resume];
//                        }
//                    }else if ([dict[@"media_type"] isEqualToString:@"Carousel"]){
//
//                        NSString *image_urlString;
//                        NSMutableArray *url_image_tempArray = [[NSMutableArray alloc] init];
//                        NSMutableArray *url_video_tempArray = [[NSMutableArray alloc] init];
//                        if([dict[@"media_url"] isKindOfClass:[NSArray class]]){
//
//                            for (NSString *url_s in dict[@"media_url"]) {
//                                if([url_s containsString:@".mp4"]){
//                                    [url_video_tempArray addObject:[NSURL URLWithString:url_s]];
//                                }else{
//                                    [url_image_tempArray addObject:[NSURL URLWithString:url_s]];
//                                    image_urlString = url_s;
//                                }
//
//                            }
//                        }
//                        if([NSString sui_stringFromObject:dict[@"thumbnail_url"]].length > 0){
//                            dispaly_resources = @[[DDRepostdisplayRecourceModel mj_objectWithKeyValues:@{@"src":dict[@"thumbnail_url"]}]];
//                            model.display_resources = dispaly_resources;
//                            tempArray = [[NSArray alloc] initWithObjects:[NSDictionary dictionaryWithObjectsAndKeys:dict[@"thumbnail_url"],@"src", nil], nil];
//                        }else{
//                            if(image_urlString.length > 0){
//                                dispaly_resources = @[[DDRepostdisplayRecourceModel mj_objectWithKeyValues:@{@"src":image_urlString}]];
//                                model.display_resources = dispaly_resources;
//                                tempArray = [[NSArray alloc] initWithObjects:[NSDictionary dictionaryWithObjectsAndKeys:image_urlString,@"src", nil], nil];
//                            }
//
//
//                        }
//                        if(url_video_tempArray.count > 0){
//                            [weakself downloadVideos:url_video_tempArray WithURL:URL completion:^{
//                                if(url_image_tempArray.count > 0){
//                                    [[SDWebImagePrefetcher sharedImagePrefetcher] prefetchURLs:url_image_tempArray progress:^(NSUInteger noOfFinishedUrls, NSUInteger noOfTotalUrls) {
//
//                                    } completed:^(NSUInteger noOfFinishedUrls, NSUInteger noOfSkippedUrls) {
//                                        if(i == model.media_list.count - 1){
//                                            dispatch_async(dispatch_get_main_queue(), ^{
//                                                [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
//                                                [weakself.activeArray insertObject:model atIndex:0];
//                                                [weakself.tableView reloadData];
//
//                                                if(noOfSkippedUrls == 0){
//                                                    [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
//                                                    DDUserDeafultTool.analyzeSuccessTimes++;
//                                                }else{
//                                                    [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": weakself.ins_url_trackType}];
//                                                }
//
//                                            });
//                                        }
//                                    }];
//                                }else{
//                                    if(i == model.media_list.count - 1){
//                                        dispatch_async(dispatch_get_main_queue(), ^{
//                                            [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
//                                            [weakself.activeArray insertObject:model atIndex:0];
//                                            [weakself.tableView reloadData];
//                                            [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
//                                            DDUserDeafultTool.analyzeSuccessTimes++;
//                                        });
//                                    }
//                                }
//
//                            }];
//                        }else{
//                            [[SDWebImagePrefetcher sharedImagePrefetcher] prefetchURLs:url_image_tempArray progress:^(NSUInteger noOfFinishedUrls, NSUInteger noOfTotalUrls) {
//
//                            } completed:^(NSUInteger noOfFinishedUrls, NSUInteger noOfSkippedUrls) {
//                                if(i == model.media_list.count - 1){
//                                    dispatch_async(dispatch_get_main_queue(), ^{
//                                        [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
//                                        [weakself.activeArray insertObject:model atIndex:0];
//                                        [weakself.tableView reloadData];
//                                        if(noOfSkippedUrls == 0){
//                                            [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
//                                            DDUserDeafultTool.analyzeSuccessTimes++;
//                                        }else{
//                                            [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": weakself.ins_url_trackType}];
//                                        }
//
//                                    });
//                                }
//                            }];
//                        }
//                    }else if ([dict[@"media_type"] isEqualToString:@"Story-Image"]){
//                        if([NSString sui_stringFromObject:dict[@"thumbnail_url"]].length > 0){
//                            dispaly_resources = @[[DDRepostdisplayRecourceModel mj_objectWithKeyValues:@{@"src":dict[@"thumbnail_url"]}]];
//                            model.display_resources = dispaly_resources;
//                            tempArray = [[NSArray alloc] initWithObjects:[NSDictionary dictionaryWithObjectsAndKeys:dict[@"thumbnail_url"],@"src", nil], nil];
//                        }else{
//                            dispaly_resources = @[[DDRepostdisplayRecourceModel mj_objectWithKeyValues:@{@"src":dict[@"media_url"]}]];
//                            model.display_resources = dispaly_resources;
//                            tempArray = [[NSArray alloc] initWithObjects:[NSDictionary dictionaryWithObjectsAndKeys:dict[@"media_url"],@"src", nil], nil];
//                        }
//                        [[SDWebImageDownloader sharedDownloader] downloadImageWithURL:[NSURL URLWithString:dict[@"media_url"]] options:0 progress:^(NSInteger receivedSize, NSInteger expectedSize, NSURL * _Nullable targetURL) {
//
//                        } completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error, BOOL finished) {
//
//                            [[SDImageCache sharedImageCache]  storeImage:image forKey:model.display_url toDisk:YES completion:^{
//                                if(i == model.media_list.count - 1){
//                                    dispatch_async(dispatch_get_main_queue(), ^{
//                                        [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
//                                        [weakself.activeArray insertObject:model atIndex:0];
//                                        [weakself.tableView reloadData];
//                                    });
//                                }
//                              }];
//                            if(error){
//                                [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": weakself.ins_url_trackType}];
//                            }else{
//                                [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
//                                DDUserDeafultTool.analyzeSuccessTimes++;
//                            }
//                        }];
//
//
//
//                    }else if ([dict[@"media_type"] isEqualToString:@"Story-Video"]){
//                        if([NSString sui_stringFromObject:dict[@"thumbnail_url"]].length > 0){
//                            dispaly_resources = @[[DDRepostdisplayRecourceModel mj_objectWithKeyValues:@{@"src":dict[@"thumbnail_url"]}]];
//                            model.display_resources = dispaly_resources;
//                            tempArray = [[NSArray alloc] initWithObjects:[NSDictionary dictionaryWithObjectsAndKeys:dict[@"thumbnail_url"],@"src", nil], nil];
//                        }
//                        NSString *fullPath = [[DDCacheTool shareInstance] fullPath:dict[@"media_url"]];
//                        NSFileManager *fileManager = [NSFileManager defaultManager];
//                        BOOL isDir = NO;
//                        // fileExistsAtPath 判断一个文件或目录是否有效，isDirectory判断是否一个目录
//                        BOOL existed = [fileManager fileExistsAtPath:fullPath isDirectory:&isDir];
//
//                        if(existed){
//                            if(i == model.media_list.count - 1){
//                                [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
//                                [weakself.activeArray insertObject:model atIndex:0];
//                                [weakself.tableView reloadData];
//                                [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
//                                DDUserDeafultTool.analyzeSuccessTimes++;
//                            }
//
//                            return;
//                        }else{
//                            AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
//                            NSURL *urlNew = [NSURL URLWithString:dict[@"media_url"]];
//                            NSURLRequest *request = [NSURLRequest requestWithURL:urlNew];
//                            NSURLSessionDownloadTask *task =[manager downloadTaskWithRequest:request progress:^(NSProgress * _Nonnull downloadProgress) {
//
//                             } destination:^NSURL * _Nonnull(NSURL * _Nonnull targetPath, NSURLResponse * _Nonnull response) {
//
//                                 return [NSURL fileURLWithPath:[NSString stringWithFormat:@"%@.mp4",fullPath]];
//                          } completionHandler:^(NSURLResponse * _Nonnull response, NSURL * _Nullable filePath, NSError * _Nullable error) {
//                              if(i == model.media_list.count - 1){
//                                  dispatch_async(dispatch_get_main_queue(), ^{
//                                      [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
//                                      [weakself.activeArray insertObject:model atIndex:0];
//                                      [weakself.tableView reloadData];
//                                  });
//                              }
//
//                              if(!error){
//                                  [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
//                                  DDUserDeafultTool.analyzeSuccessTimes++;
//                              }else{
//                                  [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": weakself.ins_url_trackType}];
//                              }
//                          }];
//                            [task resume];
//                        }
//                    }else if([dict[@"media_type"] isEqualToString:@"Post-Image"]){
//                        if([NSString sui_stringFromObject:dict[@"thumbnail_url"]].length > 0){
//                            dispaly_resources = @[[DDRepostdisplayRecourceModel mj_objectWithKeyValues:@{@"src":dict[@"thumbnail_url"]}]];
//                            model.display_resources = dispaly_resources;
//                            tempArray = [[NSArray alloc] initWithObjects:[NSDictionary dictionaryWithObjectsAndKeys:dict[@"thumbnail_url"],@"src", nil], nil];
//                        }else{
//                            dispaly_resources = @[[DDRepostdisplayRecourceModel mj_objectWithKeyValues:@{@"src":dict[@"media_url"]}]];
//                            model.display_resources = dispaly_resources;
//                            tempArray = [[NSArray alloc] initWithObjects:[NSDictionary dictionaryWithObjectsAndKeys:dict[@"media_url"],@"src", nil], nil];
//                        }
//                        [[SDWebImageDownloader sharedDownloader] downloadImageWithURL:[NSURL URLWithString:dict[@"media_url"]] options:0 progress:^(NSInteger receivedSize, NSInteger expectedSize, NSURL * _Nullable targetURL) {
//
//                        } completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error, BOOL finished) {
//                            [[SDImageCache sharedImageCache]  storeImage:image forKey:model.display_url toDisk:YES completion:^{
//                                if(i == model.media_list.count - 1){
//                                    dispatch_async(dispatch_get_main_queue(), ^{
//                                        [[DDDataBaseTool shareInstance] addRepostTypename:model.__typename owner:ower contentText:model.contentText editContentText:model.contentText display_resources:tempArray updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:model.hasTags?model.hasTags:@"" tip:model.tip media_Array:model.media_Array repostId:model.repostId display_url:model.display_url video_url:model.video_url mediaItems:model.media_list insLink:weakself.ins_url_string];
//                                        [weakself.activeArray insertObject:model atIndex:0];
//                                        [weakself.tableView reloadData];
//                                    });
//                                }
//                              }];
//                            if(!error){
//          //存储
//                                [[DDAnalyzeTool shareInstance] track:@"ins_download_complete" properties:@{ @"site": weakself.ins_url_trackType}];
//                                DDUserDeafultTool.analyzeSuccessTimes++;
//
//                            }else{
//                                [[DDAnalyzeTool shareInstance] track:@"ins_download_fail" properties:@{ @"site": weakself.ins_url_trackType}];
//                            }
//                        }];
//
//
//                    }else{
//                        weakself.isLoading = NO;
//                        [UIView animateWithDuration:1.0 animations:^{
//                            weakself.wrong_View.frame = CGRectMake(20, StatusBar_Height, SCREENW-40, 100);
//                        } completion:^(BOOL finished) {
//                            dispatch_async(dispatch_get_main_queue(), ^{
//                                if(weakself.repostRefreshTableViewCell){
//                                  [weakself.repostRefreshTableViewCell.refresh_imageView.layer removeAnimationForKey:@"ProcessingAnimatiom"];
//                                    weakself.repostRefreshTableViewCell.refresh_imageView.hidden = NO;
//                                    weakself.repostRefreshTableViewCell.refresh_imageView.image = [UIImage imageNamed:@"repost_loading_wrong"];
//                                    weakself.repostRefreshTableViewCell.refresh_Label.text = @"Error. Tap to retry";
//                                    weakself.repostRefreshTableViewCell.refresh_Label.textColor = [UIColor colorWithHexString:@"#EF3748"];
//
//                                }
//                            });
//                          dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
//                                [UIView animateWithDuration:1.0 animations:^{
//                                    weakself.wrong_View.frame = CGRectMake(20, -100, SCREENW-40, 100);
//                                                } completion:^(BOOL finished) {}];
//                                        });
//
//                        }];
//                        return;
//                    }
//                }
//
//
//
//            });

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
