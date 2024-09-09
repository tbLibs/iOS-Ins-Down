//
//  DDAnalyzeTool.h
//  ins
//
//  Created by DaVinci on 2023/8/22.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface DDAnalyzeTool : NSObject
+(instancetype)shareInstance;
-(void)initializeApi;
- (void)track:(NSString *)event properties:(NSDictionary *)propertiesDict;
- (void)server_track:(NSDictionary *)paragram;

/*
 埋点数据
 */
@end

NS_ASSUME_NONNULL_END
