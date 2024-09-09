//
//  DDVipTool.h
//  ins
//
//  Created by DaVinci on 2023/8/9.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface DDVipTool : NSObject
@property(nonatomic, assign,class) BOOL isVip;
@property(nonatomic, copy,class) NSString *expires_date_ms;

@property(nonatomic, assign,class) NSNumber *iapType;
@end

NS_ASSUME_NONNULL_END
