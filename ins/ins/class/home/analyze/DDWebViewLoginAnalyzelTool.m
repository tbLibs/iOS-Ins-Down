//
//  DDWebViewLoginAnalyzelTool.m
//  ins
//
//  Created by DaVinci on 2023/10/7.
//

#import "DDWebViewLoginAnalyzelTool.h"

@implementation DDWebViewLoginAnalyzelTool
-(void)initVideoCache{
    NSArray *paths = NSSearchPathForDirectoriesInDomains(NSCachesDirectory, NSUserDomainMask, YES);
    NSString *documentsDirectory = [NSString stringWithFormat:@"%@",[paths objectAtIndex:0]];
    NSString * documentsDirectoryFilePath = [documentsDirectory stringByAppendingPathComponent:@"video"];//将需要创建的串拼接到后面
    NSFileManager *fileManager = [NSFileManager defaultManager];
    BOOL isDir = NO;
    // fileExistsAtPath 判断一个文件或目录是否有效，isDirectory判断是否一个目录
        BOOL existed = [fileManager fileExistsAtPath:documentsDirectoryFilePath isDirectory:&isDir];
    if ( !(isDir == YES && existed == YES)) {//如果文件夹不存在
        [fileManager createDirectoryAtPath:documentsDirectoryFilePath withIntermediateDirectories:YES attributes:nil error:nil];
    }
}
-(void)initImageCache{
    NSArray *paths = NSSearchPathForDirectoriesInDomains(NSCachesDirectory, NSUserDomainMask, YES);
    NSString *documentsDirectory = [NSString stringWithFormat:@"%@",[paths objectAtIndex:0]];
    NSString * documentsDirectoryFilePath = [documentsDirectory stringByAppendingPathComponent:@"image"];//将需要创建的串拼接到后面
    NSFileManager *fileManager = [NSFileManager defaultManager];
    BOOL isDir = NO;
    // fileExistsAtPath 判断一个文件或目录是否有效，isDirectory判断是否一个目录
        BOOL existed = [fileManager fileExistsAtPath:documentsDirectoryFilePath isDirectory:&isDir];
    if ( !(isDir == YES && existed == YES)) {//如果文件夹不存在
        [fileManager createDirectoryAtPath:documentsDirectoryFilePath withIntermediateDirectories:YES attributes:nil error:nil];
    }
}





-(NSString *)fullPath:(NSString *)key{
    if(!key) return @"";
    NSArray *paths = NSSearchPathForDirectoriesInDomains(NSCachesDirectory, NSUserDomainMask, YES);
    NSString *documentsDirectory = [NSString stringWithFormat:@"%@",[paths objectAtIndex:0]];
    NSString * documentsDirectoryFilePath = [documentsDirectory stringByAppendingPathComponent:@"video"];//将需要创建的串拼接到后面
    return [NSString stringWithFormat:@"%@/%@", documentsDirectoryFilePath,SDDiskCacheFileNameForKey(key)];
}
-(NSString *)repostedfullPath:(NSString *)key{
    if(!key) return @"";
    NSArray *paths = NSSearchPathForDirectoriesInDomains(NSCachesDirectory, NSUserDomainMask, YES);
    NSString *documentsDirectory = [NSString stringWithFormat:@"%@",[paths objectAtIndex:0]];
    NSString * documentsDirectoryFilePath = [documentsDirectory stringByAppendingPathComponent:@"repostedVideo"];//将需要创建的串拼接到后面
    return [NSString stringWithFormat:@"%@/%@", documentsDirectoryFilePath,SDDiskCacheFileNameForKey(key)];
}


#define SD_MAX_FILE_EXTENSION_LENGTH (NAME_MAX - CC_MD5_DIGEST_LENGTH * 2 - 1)

#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wdeprecated-declarations"
static inline NSString * _Nonnull SDDiskCacheFileNameForKey(NSString * _Nullable key) {
    const char *str = key.UTF8String;
    if (str == NULL) {
        str = "";
    }
    unsigned char r[CC_MD5_DIGEST_LENGTH];
    CC_MD5(str, (CC_LONG)strlen(str), r);
    NSURL *keyURL = [NSURL URLWithString:key];
    NSString *ext = keyURL ? keyURL.pathExtension : key.pathExtension;
    // File system has file name length limit, we need to check if ext is too long, we don't add it to the filename
    if (ext.length > SD_MAX_FILE_EXTENSION_LENGTH) {
        ext = nil;
    }
    NSString *filename = [NSString stringWithFormat:@"%02x%02x%02x%02x%02x%02x%02x%02x%02x%02x%02x%02x%02x%02x%02x%02x%@",
                          r[0], r[1], r[2], r[3], r[4], r[5], r[6], r[7], r[8], r[9], r[10],
                          r[11], r[12], r[13], r[14], r[15], ext.length == 0 ? @"" : [NSString stringWithFormat:@".%@", ext]];
    return filename;
}

@end
