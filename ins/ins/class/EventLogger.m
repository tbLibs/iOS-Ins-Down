//
//  EventLogger.m
//  DeviceScanDemo
//
//  Created by 123 on 2024/3/15.
//

#import "EventLogger.h"

@implementation EventLogger
+ (instancetype)sharedInstance {
    static EventLogger *sharedInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedInstance = [[EventLogger alloc] init];
        sharedInstance.events = [NSMutableArray array];
    });
    return sharedInstance;
}

- (void)logEvent:(NSString *)event andParam:(NSDictionary *)param{
    NSString *timestamp = [self getCurrentTimestamp];
    NSString *log = [NSString stringWithFormat:@"%@------%@-----%@", timestamp, event,[self convertDictionaryToString:param]];
    [self.events addObject:log];
}

- (NSString *)convertDictionaryToString:(NSDictionary *)dictionary {
    NSError *error;
    NSData *jsonData = [NSJSONSerialization dataWithJSONObject:dictionary options:NSJSONWritingPrettyPrinted error:&error];

    if (!jsonData) {
        NSLog(@"字典转换为JSON数据时出错: %@", error.localizedDescription);
        return @"";
    } else {
        NSString *jsonString = [[NSString alloc] initWithData:jsonData encoding:NSUTF8StringEncoding];
        return jsonString;
    }
}

- (NSString *)getCurrentTimestamp {
    NSDate *currentDate = [NSDate date];
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
    [dateFormatter setDateFormat:@"yyyy-MM-dd HH:mm:ss"];
    [dateFormatter setTimeZone:[NSTimeZone timeZoneWithName:@"Asia/Shanghai"]];
    NSString *dateString = [dateFormatter stringFromDate:currentDate];
    return dateString;
}
@end
