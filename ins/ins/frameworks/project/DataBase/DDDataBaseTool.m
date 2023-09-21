//
//  DDDataBaseTool.m
//  ins
//
//  Created by DaVinci on 2023/7/31.
//

#import "DDDataBaseTool.h"
#import <FMDB.h>
@interface DDDataBaseTool()
@property (nonatomic, strong) FMDatabase *db;
@end
@implementation DDDataBaseTool
+(instancetype)shareInstance{
    static DDDataBaseTool *instance;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[DDDataBaseTool alloc] init];
        [instance initDataBase];
    });
    return instance;
}

-(void)initDataBase{
    NSString *documentsPath = [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES) lastObject];
    NSString *filePath = [documentsPath stringByAppendingPathComponent:@"InsRepost.sqlite"];
    NSLog(@"数据库---filePath\n%@",filePath);
    _db = [FMDatabase databaseWithPath:filePath];
    if([_db open]){
        // 初始化数据表
        NSString *repostTable = @"create table if not exists 'repostTable' ('id' INTEGER PRIMARY KEY AUTOINCREMENT  NOT NULL ,'typename' VARCHAR(255), 'owner' VARCHAR(255),'contentText' VARCHAR(255),'editContentText' VARCHAR(255),'hasTags' VARCHAR(255),'tip' VARCHAR(255),'display_resources' VARCHAR(255),'updataTime' TEXT,'creatTime' TEXT,'repostStuate' INTEGER,'media_Array' VARCHAR(255),'repostId'  VARCHAR(255),'display_url'  VARCHAR(255),'video_url'  VARCHAR(255),'media_list'  VARCHAR(255))";
        
        
        NSString *shceduleTable = @"create table if not exists 'shceduleTable' ('id' INTEGER PRIMARY KEY AUTOINCREMENT  NOT NULL ,'typename' VARCHAR(255), 'owner' VARCHAR(255),'contentText' VARCHAR(255),'editContentText' VARCHAR(255),'hasTags' VARCHAR(255),'tip' VARCHAR(255),'display_resources' VARCHAR(255),'updataTime' TEXT,'creatTime' TEXT,'repostStuate' INTEGER,'media_Array' VARCHAR(255),'repostId'  VARCHAR(255),'display_url'  VARCHAR(255),'video_url'  VARCHAR(255),'media_list'  VARCHAR(255),'scheduleTime' TEXT)";
        
        [_db executeUpdate:repostTable];
        [_db executeUpdate:shceduleTable];
        
        if (![_db columnExists:@"insLink" inTableWithName:@"repostTable"]){
            NSString *alertStr = [NSString stringWithFormat:@"ALTER TABLE %@ ADD %@ TEXT",@"repostTable",@"insLink"];
            BOOL worked = [_db executeUpdate:alertStr];
            if(worked){
                NSLog(@"插入成功");
            }else{
                NSLog(@"插入失败");
            }
        }
    }
    [_db close];
}


-(void)addRepostTypename:(NSString *)typename owner:(NSDictionary *)owner contentText:(NSString *)contentText editContentText:(NSString *)editContentText display_resources:(NSArray *)display_resources updataTime:(NSDate *)updataTime creatTime:(NSDate *)creatTime repostStuate:(NSNumber *)repostStuate hasTags:(NSString *)hasTags tip:(NSString *)tip media_Array:(NSArray *)media_Array repostId:(NSString *)repostId display_url:(NSString *)display_url video_url:(NSString *)video_url mediaItems:(NSArray *)mediaItems insLink:(NSString *)insLink{
    if ([_db open]) {
        [_db executeUpdate:@"INSERT INTO repostTable(typename,owner,contentText,display_resources,updataTime,creatTime,repostStuate,hasTags,tip,media_Array,repostId,display_url,video_url,media_list,editContentText,insLink)VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)",typename,[owner mj_JSONString],contentText,[display_resources mj_JSONString],updataTime,creatTime,repostStuate,hasTags,tip,[media_Array mj_JSONString],repostId,display_url,video_url,[mediaItems mj_JSONString],editContentText,insLink];
        [_db close];
    }
}
-(void)addScheduleTypename:(NSString *)typename owner:(NSDictionary *)owner contentText:(NSString *)contentText display_resources:(NSArray *)display_resources updataTime:(NSDate *)updataTime creatTime:(NSDate *)creatTime repostStuate:(NSNumber *)repostStuate hasTags:(NSString *)hasTags tip:(NSString *)tip media_Array:(NSArray *)media_Array repostId:(NSString *)repostId display_url:(NSString *)display_url video_url:(NSString *)video_url mediaItems:(NSArray *)mediaItems scheduleTime:(NSDate *)scheduleTime editContentText:(NSString *)editContentText{
    if ([_db open]) {
        [_db executeUpdate:@"INSERT INTO shceduleTable(typename,owner,contentText,display_resources,updataTime,creatTime,repostStuate,hasTags,tip,media_Array,repostId,display_url,video_url,media_list,scheduleTime,editContentText)VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)",typename,[owner mj_JSONString],contentText,[display_resources mj_JSONString],updataTime,creatTime,repostStuate,hasTags,tip,[media_Array mj_JSONString],repostId,display_url,video_url,[mediaItems mj_JSONString],scheduleTime,contentText];
        [_db close];
    }
}
//-(NSArray *)getAllRepost{
//    NSMutableArray *dataArray = [[NSMutableArray alloc] init];
//    if([_db open]){
//        FMResultSet *res = [_db executeQuery:@"SELECT * FROM repostTable ORDER BY updataTime DESC"];
//        while ([res next]) {
//
//            NSDictionary *dict = [[NSDictionary alloc] initWithObjectsAndKeys:[res stringForColumn:@"typename"],@"typename", [[res stringForColumn:@"owner"] mj_JSONObject],@"owner",[res stringForColumn:@"contentText"],@"contentText", [[res stringForColumn:@"display_resources"] mj_JSONObject],@"display_resources",[res dateForColumn:@"creatTime"],@"creatTime",[res dateForColumn:@"updataTime"],@"updataTime",[NSNumber numberWithInt:[res intForColumn:@"repostStuate"]],@"repostStuate",[res stringForColumn:@"hasTags"],@"hasTags",[res stringForColumn:@"tip"],@"tip",nil];
//            [dataArray addObject:dict];
//        }
//        [_db close];
//    }
//    return dataArray;
//}
-(NSArray *)getSchedule{
    
    NSMutableArray *dataArray = [[NSMutableArray alloc] init];
    if([_db open]){
        FMResultSet *res = [_db executeQuery:@"SELECT * FROM shceduleTable"];
        while ([res next]) {
           
            NSDictionary *dict = [[NSDictionary alloc] initWithObjectsAndKeys:[res stringForColumn:@"typename"]?:@"",@"typename", [[res stringForColumn:@"owner"] mj_JSONObject]?:@{},@"owner",[res stringForColumn:@"contentText"]?:@"",@"contentText", [[res stringForColumn:@"display_resources"] mj_JSONObject]?:@[],@"display_resources",[res dateForColumn:@"creatTime"],@"creatTime",[res dateForColumn:@"updataTime"],@"updataTime",[NSNumber numberWithInt:[res intForColumn:@"repostStuate"]],@"repostStuate",[res stringForColumn:@"hasTags"]?:@"",@"hasTags",[[res stringForColumn:@"media_Array"] mj_JSONObject]?:@[],@"media_Array",[res stringForColumn:@"repostId"]?:@"",@"repostId",[res stringForColumn:@"display_url"]?:@"",@"display_url",[res stringForColumn:@"video_url"]?:@"",@"video_url",[[res stringForColumn:@"media_list"] mj_JSONObject]?:@[],@"media_list",[res stringForColumn:@"tip"]?:@"",@"tip",[res dateForColumn:@"scheduleTime"],@"scheduleTime",[res stringForColumn:@"editContentText"]?:@"",@"editContentText",nil];
            [dataArray addObject:dict];
        }
        [_db close];
    }
    return dataArray;
    
}
-(NSArray *)getAllActiveRepost{
    
    NSMutableArray *dataArray = [[NSMutableArray alloc] init];
    if([_db open]){
        FMResultSet *res = [_db executeQuery:@"SELECT * FROM repostTable WHERE repostStuate = 1 ORDER BY updataTime DESC"];
        while ([res next]) {
           
            NSDictionary *dict = [[NSDictionary alloc] initWithObjectsAndKeys:[res stringForColumn:@"typename"]?:@"",@"typename", [[res stringForColumn:@"owner"] mj_JSONObject]?:@{},@"owner",[res stringForColumn:@"contentText"]?:@"",@"contentText", [[res stringForColumn:@"display_resources"] mj_JSONObject]?:@[],@"display_resources",[res dateForColumn:@"creatTime"],@"creatTime",[res dateForColumn:@"updataTime"],@"updataTime",[NSNumber numberWithInt:[res intForColumn:@"repostStuate"]],@"repostStuate",[res stringForColumn:@"hasTags"]?:@"",@"hasTags",[[res stringForColumn:@"media_Array"] mj_JSONObject]?:@[],@"media_Array",[res stringForColumn:@"repostId"]?:@"",@"repostId",[res stringForColumn:@"display_url"]?:@"",@"display_url",[res stringForColumn:@"video_url"]?:@"",@"video_url",[[res stringForColumn:@"media_list"] mj_JSONObject]?:@[],@"media_list",[res stringForColumn:@"tip"]?:@"",@"tip",[res stringForColumn:@"editContentText"]?:@"",@"editContentText",nil];
            [dataArray addObject:dict];
        }
        [_db close];
    }
    return dataArray;
    
}

-(void)UpdaterepostStuate:(NSNumber *)repostStuate repostId:(NSString *)repostId{
    if([_db open]){
        if ([_db open]) {
                NSString *sql = @"UPDATE repostTable SET repostStuate = ? WHERE repostId = ? ";
                [_db executeUpdate:sql, repostStuate, repostId];
                [_db close];
            }
    }
}
-(void)UpdatereposteditContentText:(NSString *)editContentText repostId:(NSString *)repostId{
    if([_db open]){
        if ([_db open]) {
                NSString *sql = @"UPDATE repostTable SET editContentText = ? WHERE repostId = ? ";
                [_db executeUpdate:sql, editContentText, repostId];
                [_db close];
            }
    }
    
    
}
-(void)clearAllRepostedRepost{
    
    if([_db open]){
        if ([_db open]) {
                NSString *sql = @"DELETE FROM repostTable WHERE repostStuate = 2";
                [_db executeUpdate:sql];
                [_db close];
            }
    }
}
-(NSArray *)getAllRepostedRepost{
    
    NSMutableArray *dataArray = [[NSMutableArray alloc] init];
    if([_db open]){
        FMResultSet *res = [_db executeQuery:@"SELECT * FROM repostTable WHERE repostStuate = 2 ORDER BY updataTime DESC"];
        while ([res next]) {
           
            NSDictionary *dict = [[NSDictionary alloc] initWithObjectsAndKeys:[res stringForColumn:@"typename"]?:@"",@"typename", [[res stringForColumn:@"owner"] mj_JSONObject]?:@{},@"owner",[res stringForColumn:@"contentText"]?:@"",@"contentText", [[res stringForColumn:@"display_resources"] mj_JSONObject]?:@[],@"display_resources",[res dateForColumn:@"creatTime"],@"creatTime",[res dateForColumn:@"updataTime"],@"updataTime",[NSNumber numberWithInt:[res intForColumn:@"repostStuate"]],@"repostStuate",[res stringForColumn:@"hasTags"]?:@"",@"hasTags",[[res stringForColumn:@"media_Array"] mj_JSONObject]?:@[],@"media_Array",[res stringForColumn:@"repostId"]?:@"",@"repostId",[res stringForColumn:@"display_url"]?:@"",@"display_url",[res stringForColumn:@"video_url"]?:@"",@"video_url",[[res stringForColumn:@"media_list"] mj_JSONObject]?:@[],@"media_list",[res stringForColumn:@"tip"]?:@"",@"tip",[res stringForColumn:@"editContentText"]?:@"",@"editContentText",nil];
            [dataArray addObject:dict];
        }
        [_db close];
    }
    return dataArray;
    
}

-(void)removelRepost:(NSString *)repostId{
    
    if([_db open]){
        if ([_db open]) {
            NSString *sql = @"DELETE FROM repostTable WHERE repostId = ? ";
            [_db executeUpdate:sql, repostId];
            [_db close];
            }
    }
    
}

-(void)removelSchedule:(NSString *)repostId{
    
    if([_db open]){
        if ([_db open]) {
            NSString *sql = @"DELETE FROM shceduleTable WHERE repostId = ? ";
            [_db executeUpdate:sql, repostId];
            [_db close];
            }
    }
}
-(void)clearAllSchedule{
    if([_db open]){
        if ([_db open]) {
            NSString *sql = @"DELETE FROM shceduleTable";
            [_db executeUpdate:sql];
            [_db close];
            }
    }
    
}
-(void)UpdateScheduleTime:(NSDate *)ScheduleTime repostId:(NSString *)repostId{
    if([_db open]){
        if ([_db open]) {
                NSString *sql = @"UPDATE shceduleTable SET ScheduleTime = ? WHERE repostId = ? ";
                [_db executeUpdate:sql, ScheduleTime, repostId];
                [_db close];
            }
    }
    
}

-(NSArray *)getAllRepostLink{
    
    NSMutableArray *dataArray = [[NSMutableArray alloc] init];
    if([_db open]){
        FMResultSet *res = [_db executeQuery:@"SELECT * FROM repostTable"];
        while ([res next]) { 
            NSString *inslink = [res stringForColumn:@"insLink"];
            if(inslink && inslink.length > 0){
                [dataArray addObject:inslink];
            }
           
        }
        [_db close];
    }
    return dataArray;

}
@end
