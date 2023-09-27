//
//  DDRepostModel.h
//  ins
//
//  Created by DaVinci on 2023/7/28.
//

#import <Foundation/Foundation.h>

typedef enum : NSUInteger {
    repostStuateActiving = 1,
    repostStuateReposted,
} repostStuate;

NS_ASSUME_NONNULL_BEGIN

@interface DDRepostdisplayRecourceModel : NSObject
@property (assign, nonatomic) CGFloat config_height;
@property (assign, nonatomic) CGFloat config_width;
@property (copy, nonatomic) NSString *src;

@end

@interface DDRepostownerModel : NSObject
@property (copy, nonatomic) NSString *full_name;
@property (copy, nonatomic) NSString *profile_pic_url;
@property (copy, nonatomic) NSString *username;
@end


@interface DDRepostModel : NSObject


@property (copy, nonatomic) NSString *id;
@property (copy, nonatomic) NSString *repostId;
@property (assign, nonatomic) BOOL isloading;
@property (copy, nonatomic) NSString *__typename;
@property (nonatomic, strong) NSArray *display_resources;
@property (nonatomic, strong) DDRepostownerModel *owner;
@property (copy, nonatomic) NSString *contentText;
@property (copy, nonatomic) NSString *editContentText;

@property (copy, nonatomic) NSString *hasTags;
@property (copy, nonatomic) NSString *tip;


@property (nonatomic, strong) NSArray *media_Array;//组图
@property (copy, nonatomic) NSString *display_url;//图片
@property (copy, nonatomic) NSString *video_url;//视频
@property (assign, nonatomic) repostStuate repostStuate;


//story
@property (copy, nonatomic) NSString *author;//图片
@property (copy, nonatomic) NSString *author_imageurl;
@property (copy, nonatomic) NSString *type;
@property (copy, nonatomic) NSString *title;
@property (copy, nonatomic) NSArray *media_list;

@property (strong, nonatomic) NSDate *scheduleTime;


@property (strong, nonatomic) NSDictionary *owerDict;
@property (nonatomic, strong) NSArray *display_resources_array;

@end

NS_ASSUME_NONNULL_END
