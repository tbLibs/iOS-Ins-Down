//
//  DDNetParameterModel.h
//  ins
//
//  Created by DaVinci on 2023/8/4.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface DDNetParameterModel : NSObject
@property(nonatomic, copy) NSString *query_hash;
@property(nonatomic, assign) NSInteger req_timeout;
@end

NS_ASSUME_NONNULL_END
