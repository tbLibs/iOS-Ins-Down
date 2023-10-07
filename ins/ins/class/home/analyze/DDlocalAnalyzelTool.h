//
//  DDlocalAnalyzelTool.h
//  ins
//
//  Created by DaVinci on 2023/10/7.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface DDlocalAnalyzelTool : NSObject
-(void)scanUrl:(NSString *)url withCompletionBlock:(void(^)(NSString *, NSError *))completionBlock;
@end

NS_ASSUME_NONNULL_END
