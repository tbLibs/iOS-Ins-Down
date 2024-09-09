//
//  DDDownLoadMediaTool.m
//  ins
//
//  Created by DaVinci on 2024/4/8.
//

#import "DDDownLoadMediaTool.h"

@implementation DDDownLoadMediaTool
+(void)downLoadMedias:(NSArray *)array complete:(void (^)(NSString *message, BOOL finished))complete{
    dispatch_group_t mediaGroup = dispatch_group_create();
    
    __block  BOOL success = NO;
    for (NSString *url in array) {
        dispatch_group_enter(mediaGroup);
        
        if([url containsString:@".mp4"]){
            NSString *fullPath = [[DDCacheTool shareInstance] fullPath:url];
            NSFileManager *fileManager = [NSFileManager defaultManager];
            BOOL isDir = NO;
            BOOL existed = [fileManager fileExistsAtPath:fullPath isDirectory:&isDir];
            if(existed){
               
            }else{
                AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
                NSURL *urlNew = [NSURL URLWithString:url];
                NSURLRequest *request = [NSURLRequest requestWithURL:urlNew];
                NSURLSessionDownloadTask *task =[manager downloadTaskWithRequest:request progress:^(NSProgress * _Nonnull downloadProgress) {

                 } destination:^NSURL * _Nonnull(NSURL * _Nonnull targetPath, NSURLResponse * _Nonnull response) {

                     return [NSURL fileURLWithPath:[NSString stringWithFormat:@"%@.mp4",fullPath]];
              } completionHandler:^(NSURLResponse * _Nonnull response, NSURL * _Nullable filePath, NSError * _Nullable error) {
                  dispatch_group_leave(mediaGroup);
                  
                  success = YES;
              }];
                [task resume];
            }
            
            
        } else {
            [[SDWebImageDownloader sharedDownloader] downloadImageWithURL:[NSURL URLWithString:url] options:0 progress:^(NSInteger receivedSize, NSInteger expectedSize, NSURL * _Nullable targetURL) {

            } completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error, BOOL finished) { 
                [[SDImageCache sharedImageCache]  storeImage:image forKey:url toDisk:YES completion:^{
                    dispatch_group_leave(mediaGroup);
                    success = YES;
                }];
            }];
        }
        
        
    }
    dispatch_group_notify(mediaGroup, dispatch_get_main_queue(), ^{
        complete(@"",success);
    });
    
}
@end
