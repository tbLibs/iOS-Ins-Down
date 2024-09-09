//
//  DDDataBaseTool.h
//  ins
//
//  Created by DaVinci on 2023/7/31.
//

#import <Foundation/Foundation.h>
#import "DDRepostModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface DDDataBaseTool : NSObject
+(instancetype)shareInstance;


-(void)addRepostTypename:(NSString *)typename owner:(NSDictionary *)owner contentText:(NSString *)contentText editContentText:(NSString *)editContentText display_resources:(NSArray *)display_resources updataTime:(NSDate *)updataTime creatTime:(NSDate *)creatTime repostStuate:(NSNumber *)repostStuate hasTags:(NSString *)hasTags tip:(NSString *)tip media_Array:(NSArray *)media_Array repostId:(NSString *)repostId display_url:(NSString *)display_url video_url:(NSString *)video_url mediaItems:(NSArray *)mediaItems insLink:(NSString *)insLink;
-(void)UpdaterepostStuate:(NSNumber *)repostStuate repostId:(NSString *)repostId;
-(void)UpdatereposteditContentText:(NSString *)editContentText repostId:(NSString *)repostId;
-(NSArray *)getAllActiveRepost;
-(NSArray *)getAllRepostedRepost;
-(void)clearAllRepostedRepost;
-(void)removelRepost:(NSString *)repostId;
-(NSArray *)getSchedule;
-(void)removelSchedule:(NSString *)repostId;
-(void)clearAllSchedule;
-(void)UpdateScheduleTime:(NSDate *)ScheduleTime repostId:(NSString *)repostId;
//shcedule
-(void)addScheduleTypename:(NSString *)typename owner:(NSDictionary *)owner contentText:(NSString *)contentText display_resources:(NSArray *)display_resources updataTime:(NSDate *)updataTime creatTime:(NSDate *)creatTime repostStuate:(NSNumber *)repostStuate hasTags:(NSString *)hasTags tip:(NSString *)tip media_Array:(NSArray *)media_Array repostId:(NSString *)repostId display_url:(NSString *)display_url video_url:(NSString *)video_url mediaItems:(NSArray *)mediaItems scheduleTime:(NSDate *)scheduleTime editContentText:(NSString *)editContentText;


-(NSArray *)getAllRepostLink;
@end

NS_ASSUME_NONNULL_END
