//
//  DDClearTool.h
//  ins
//
//  Created by DaVinci on 2023/10/7.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
typedef void(^cleanCacheBlock)();
typedef void(^failCacheBlock)();
@interface DDClearTool : NSObject
/**
 *  清理缓存
 */
+(void)cleanCache:(cleanCacheBlock)block;

/**
 *  整个缓存目录的大小
 */
+(float)folderSizeAtPath;
@end

NS_ASSUME_NONNULL_END
