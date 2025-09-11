//
//  EventLogger.h
//  DeviceScanDemo
//
//  Created by 123 on 2024/3/15.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface EventLogger : NSObject
@property (strong, nonatomic) NSMutableArray *events;

+ (instancetype)sharedInstance;

- (void)logEvent:(NSString *)event andParam:(NSDictionary *)param;
@end

NS_ASSUME_NONNULL_END
