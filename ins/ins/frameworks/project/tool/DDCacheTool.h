//
//  DDCacheTool.h
//  ins
//
//  Created by DaVinci on 2023/8/7.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface DDCacheTool : NSObject
+(instancetype)shareInstance;

-(NSString *)fullPath:(NSString *)key;
- (BOOL)isExistsAtPath:(NSString *)path;
-(BOOL)moveItemAtPath:(NSString *)path toPath:(NSString *)toPath overwrite:(BOOL)overwrite error:(NSError *__autoreleasing *)error;
-(BOOL)removeItemAtPath:(NSString *)path error:(NSError *__autoreleasing *)error;




@end

NS_ASSUME_NONNULL_END
