//
//  DDDownLoadMediaTool.h
//  ins
//
//  Created by DaVinci on 2024/4/8.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface DDDownLoadMediaTool : NSObject
+(void)downLoadMedias:(NSArray *)array complete:(void (^)(NSString *message, BOOL finished))complete;
@end

NS_ASSUME_NONNULL_END
