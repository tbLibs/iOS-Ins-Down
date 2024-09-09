//
//  DDCacheTool.m
//  ins
//
//  Created by DaVinci on 2023/8/7.
//

#import "DDCacheTool.h"

@implementation DDCacheTool
+(instancetype)shareInstance{
    static DDCacheTool *instance;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[DDCacheTool alloc] init];
        [instance initVideoCache];
    });
    return instance;
}

-(void)initVideoCache{
    NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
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
    NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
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
    NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
    NSString *documentsDirectory = [NSString stringWithFormat:@"%@",[paths objectAtIndex:0]];
    NSString * documentsDirectoryFilePath = [documentsDirectory stringByAppendingPathComponent:@"video"];//将需要创建的串拼接到后面
    return [NSString stringWithFormat:@"%@/%@", documentsDirectoryFilePath,SDDiskCacheFileNameForKey(key)];
}
-(NSString *)repostedfullPath:(NSString *)key{
    if(!key) return @"";
    NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
    NSString *documentsDirectory = [NSString stringWithFormat:@"%@",[paths objectAtIndex:0]];
    NSString * documentsDirectoryFilePath = [documentsDirectory stringByAppendingPathComponent:@"repostedVideo"];//将需要创建的串拼接到后面
    return [NSString stringWithFormat:@"%@/%@", documentsDirectoryFilePath,SDDiskCacheFileNameForKey(key)];
}

#pragma mark - 移动文件(夹)
/*参数1、被移动文件路径
 *参数2、要移动到的目标文件路径
 *参数3、当要移动到的文件路径文件存在，会移动失败，这里传入是否覆盖
 *参数4、错误信息
 */
- (BOOL)moveItemAtPath:(NSString *)path toPath:(NSString *)toPath overwrite:(BOOL)overwrite error:(NSError *__autoreleasing *)error {
    // 先要保证源文件路径存在，不然抛出异常
    if (![self isExistsAtPath:path]) {
        return NO;
    }
    
    NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
    NSString *documentsDirectory = [NSString stringWithFormat:@"%@",[paths objectAtIndex:0]];
    NSString * documentsDirectoryRepostedFilePath = [documentsDirectory stringByAppendingPathComponent:@"repostedVideo"];//
    
    BOOL isrepostDir = NO;
    BOOL existedrepost = [[NSFileManager defaultManager] fileExistsAtPath:documentsDirectoryRepostedFilePath isDirectory:&isrepostDir];
    if ( !(isrepostDir == YES && existedrepost == YES)) {//如果文件夹不存在
        [[NSFileManager defaultManager] createDirectoryAtPath:documentsDirectoryRepostedFilePath withIntermediateDirectories:YES attributes:nil error:nil];
    }
    // 判断目标路径文件是否存在
    if ([self isExistsAtPath:toPath]) {
        //如果覆盖，删除目标路径文件
        if (overwrite) {
            //删掉目标路径文件
            [self removeItemAtPath:toPath error:error];
        }else {
           //删掉被移动文件
            [self removeItemAtPath:path error:error];
            return YES;
        }
    }
    
    // 移动文件，当要移动到的文件路径文件存在，会移动失败
    BOOL isSuccess = [[NSFileManager defaultManager] moveItemAtPath:path toPath:toPath error:error];
    
    return isSuccess;
}
//删除文件/文件夹
-(BOOL)removeItemAtPath:(NSString *)path error:(NSError *__autoreleasing *)error {
    return [[NSFileManager defaultManager] removeItemAtPath:path error:error];
}
-(NSString *)directoryAtPath:(NSString *)path {
    return [path stringByDeletingLastPathComponent];
}
- (BOOL)isExistsAtPath:(NSString *)path {
    return [[NSFileManager defaultManager] fileExistsAtPath:path];
}
-(BOOL)isDirectoryAtPath:(NSString *)path error:(NSError *__autoreleasing *)error {
    return ([self attributeOfItemAtPath:path forKey:NSFileType error:error] == NSFileTypeDirectory);
}
 -(id)attributeOfItemAtPath:(NSString *)path forKey:(NSString *)key error:(NSError *__autoreleasing *)error{
    return [[self attributesOfItemAtPath:path error:error] objectForKey:key];
}

- (NSDictionary *)attributesOfItemAtPath:(NSString *)path error:(NSError *__autoreleasing *)error {
    return [[NSFileManager defaultManager] attributesOfItemAtPath:path error:error];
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
