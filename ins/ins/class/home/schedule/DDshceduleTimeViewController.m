//
//  DDshceduleTimeViewController.m
//  ins
//
//  Created by DaVinci on 2023/8/14.
//

#import "DDshceduleTimeViewController.h"
#import "BRPickerView.h"
#import <UserNotifications/UserNotifications.h>
@interface DDShceduleDateView : UIView
@property(nonatomic,strong) UIImageView *icon_ImageView;
@property(nonatomic,strong) UILabel *title_Label;

@end
@implementation DDShceduleDateView

- (instancetype)init
{
    self = [super init];
    if (self) {
        
        self.sui_cornerRadius = 10;
        self.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        self.icon_ImageView = [[UIImageView alloc] init];
        self.icon_ImageView.image = [UIImage imageNamed:@"scheduleDate_day"];
        [self addSubview:self.icon_ImageView];
        [self.icon_ImageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self).offset(16);
            make.centerY.equalTo(self);
            make.size.mas_equalTo(CGSizeMake(22, 22));
        }];
        
        
        self.title_Label = [[UILabel alloc] init];
        self.title_Label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.title_Label.font = [UIFont fontWithName:@"Poppins-Regular" size:15];
        self.title_Label.text = @"--";
        [self addSubview:self.title_Label];
        [self.title_Label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.icon_ImageView.mas_right).offset(10);
            make.centerY.equalTo(self);
            make.right.equalTo(self).offset(-16);
        }];
    }
    return self;
}

@end


@interface DDshceduleTimeViewController ()
@property(nonatomic, strong) DDShceduleDateView *day_view;
@property(nonatomic, strong) DDShceduleDateView *hour_view;
@property(nonatomic,strong) UIButton *addToSchedule_button;
@property(nonatomic,strong) NSDate *day_date;
@property(nonatomic,strong) NSDate *hour_date;
@end

@implementation DDshceduleTimeViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.navigationItem.title =STRING(@"Schedule_ScheduleRepost");
    [[JTNavigationLeftView shareManager] initWithTitle:nil andImage:[UIImage imageNamed:@"back_dark"] andNavi:self andSEL:@selector(back)];
    [self initUI];
}

-(void)back{
    [super back];
    [self.navigationController popViewControllerAnimated:YES];
}
-(void)initUI{
    UILabel *title_label = [[UILabel alloc] init];
    title_label.textColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.5];
    title_label.font = [UIFont fontWithName:@"Poppins-Regular" size:12];
    title_label.text = STRING(@"Schedule_ScheduleRepost_detail");
    title_label.numberOfLines = 0;
    [self.view addSubview:title_label];
    [title_label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(16);
        make.right.equalTo(self.view).offset(-16);
        make.top.equalTo(self.view).offset(16);
    }];
    
    
    UILabel *time_title_label = [[UILabel alloc] init];
    time_title_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
    time_title_label.font = [UIFont fontWithName:@"Poppins-Regular" size:15];
    time_title_label.text = STRING(@"Schedule_ScheduleRepost_SelectAtime");
    [self.view addSubview:time_title_label];
    [time_title_label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(20);
        make.top.equalTo(title_label.mas_bottom).offset(50);
    }];
    
    
    UIView *line = [[UIView alloc] init];
    line.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
    [self.view addSubview:line];
    [line mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(20);
        make.right.equalTo(self.view).offset(-20);
        make.top.equalTo(time_title_label.mas_bottom).offset(12);
        make.height.equalTo(@1);
    }];
    
    
    [self.view addSubview:self.hour_view];
    [self.hour_view mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.view).offset(-20);
        make.top.equalTo(line.mas_bottom).offset(16);
        make.height.equalTo(@33);
    }];
    
    [self.view addSubview:self.day_view];
    [self.day_view mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.hour_view.mas_left).offset(-10);
        make.top.equalTo(line.mas_bottom).offset(16);
        make.height.equalTo(@33);
    }];
    
    [self.view addSubview:self.addToSchedule_button];
    [self.addToSchedule_button mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(20);
        make.right.equalTo(self.view).offset(-20);
        make.top.equalTo(self.hour_view.mas_bottom).offset(64);
        make.height.equalTo(@54);
    }];
    
    __weak typeof(self)weakself = self;
    [self.day_view sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
        [weakself pushDay];
    }];
    
    [self.hour_view sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
        [weakself pushHour];
    }];

    [self.addToSchedule_button sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
        if(weakself.shceduleTimeType ==edit_shceduleTimeType){
            [weakself updateSchedule];
        }else{
            [weakself AddToSchedule];
        }
        
    }];
    
    
    if(self.shceduleTimeType == edit_shceduleTimeType){
        
        if(self.repostModel.scheduleTime){
            
            if ([[DDLanguageTool preferredLanguage] hasPrefix:@"zh"]) {
                NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
                [dateFormatter setDateFormat:@"YYYY-MM-dd "]; // 设置时间格式
                NSString *timeString = [dateFormatter stringFromDate:self.repostModel.scheduleTime];
                self.day_view.title_Label.text = timeString;
            } else {
                NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
                [dateFormatter setDateFormat:@"MMM,dd,YYYY "]; // 设置时间格式
                NSString *timeString = [dateFormatter stringFromDate:self.repostModel.scheduleTime];
                self.day_view.title_Label.text = timeString;
            }
            
            NSDateFormatter *hour_dateFormatter = [[NSDateFormatter alloc] init];
            [hour_dateFormatter setDateFormat:@"HH:mm"]; // 设置时间格式
            NSString *hour_timeString = [hour_dateFormatter stringFromDate:self.repostModel.scheduleTime];
            self.hour_view.title_Label.text = hour_timeString;
            self.day_date = self.repostModel.scheduleTime;
            self.hour_date = self.repostModel.scheduleTime;
            
        }
        
        
    }
    
    
//    self.day_view.title_Label.text = selectValue;
    
}
-(UIButton *)addToSchedule_button{
    if(!_addToSchedule_button){
        _addToSchedule_button = [UIButton buttonWithType:UIButtonTypeCustom];
        _addToSchedule_button.backgroundColor = [UIColor colorWithHexString:@"#3797EF"];
        _addToSchedule_button.sui_cornerRadius  = 10;
        [_addToSchedule_button setTitle:STRING(@"Schedule_ScheduleRepost_AddtoSchedule") forState:UIControlStateNormal];
        [_addToSchedule_button setTitleColor:[UIColor colorWithHexString:@"#FFFFFF"] forState:UIControlStateNormal];
        _addToSchedule_button.titleLabel.font = [UIFont fontWithName:@"Poppins-Medium" size:19];
    }
    
    
    return _addToSchedule_button;
}
-(DDShceduleDateView *)day_view{
    if(!_day_view){
        _day_view =[[DDShceduleDateView alloc] init];
        _day_view.icon_ImageView.image =[UIImage imageNamed:@"scheduleDate_day"];
        _day_view.title_Label.text = @"--,--";
        
    }
    return _day_view;
}

-(DDShceduleDateView *)hour_view{
    if(!_hour_view){
        _hour_view = [[DDShceduleDateView alloc]  init];
        _hour_view.icon_ImageView.image =[UIImage imageNamed:@"scheduleDate_hour"];
        _hour_view.title_Label.text = @"--:--";
        
    }
    return _hour_view;
}

-(void)pushDay{
    __weak typeof(self)weakself = self;
    BRDatePickerView *datePickerView = [[BRDatePickerView alloc]init];
    datePickerView.pickerMode = BRDatePickerModeYMD;
    datePickerView.title = STRING(@"Schedule_ScheduleRepost_SelectAtime");
    
    if(self.shceduleTimeType == edit_shceduleTimeType && self.repostModel.scheduleTime ){
        NSComparisonResult result = [self.repostModel.scheduleTime compare:[NSDate date]];
        if(result == NSOrderedAscending){
            datePickerView.selectDate = [NSDate date];
        }else{
            datePickerView.selectDate = self.repostModel.scheduleTime;
        }
        
    }else{
        datePickerView.selectDate = [NSDate date];
    }
   
    datePickerView.minDate = [NSDate date];
    datePickerView.maxDate = [NSDate br_setYear:2099 month:12 day:29];
    datePickerView.isAutoSelect = YES;
    datePickerView.resultBlock = ^(NSDate *selectDate, NSString *selectValue) {
        weakself.day_view.title_Label.text = selectValue;
        weakself.day_date = selectDate;
    };
    [datePickerView show];
 
}

-(void)pushHour{
    __weak typeof(self)weakself = self;
    BRDatePickerView *datePickerView = [[BRDatePickerView alloc]init];
    datePickerView.pickerMode = BRDatePickerModeHM;
    datePickerView.title = STRING(@"Schedule_ScheduleRepost_SelectAtime");
    if(self.shceduleTimeType == edit_shceduleTimeType && self.repostModel.scheduleTime){
        NSComparisonResult result = [self.repostModel.scheduleTime compare:[NSDate date]];
        if(result == NSOrderedAscending){
            datePickerView.selectDate = [NSDate date];
        }else{
            datePickerView.selectDate = self.repostModel.scheduleTime;
        }
    }else{
        datePickerView.selectDate = [NSDate date];
    }
    
    datePickerView.isAutoSelect = YES;
    datePickerView.resultBlock = ^(NSDate *selectDate, NSString *selectValue) {
        weakself.hour_view.title_Label.text = selectValue;
        weakself.hour_date = selectDate;
    };
    [datePickerView show];
}


-(void)AddToSchedule{
    if((!self.day_date) || (!self.hour_date)){
        [self.view makeToast:STRING(@"Toast_Error") duration:2.0 position:CSToastPositionCenter];
        return;
    }
    [MBProgressHUD showHUDAddedTo:self.view animated:YES];
    NSCalendar *calendar = [[NSCalendar alloc]initWithCalendarIdentifier:NSCalendarIdentifierGregorian];
    calendar.timeZone = [NSTimeZone systemTimeZone];
    NSDateComponents *mergedComponents = [calendar components:NSCalendarUnitYear | NSCalendarUnitMonth | NSCalendarUnitDay fromDate:_day_date];
    NSDateComponents *timeComponentsFromTime = [calendar components:NSCalendarUnitHour | NSCalendarUnitMinute  fromDate:_hour_date];
    mergedComponents.hour = timeComponentsFromTime.hour;
    mergedComponents.minute = timeComponentsFromTime.minute;
    NSDate *mergedDate = [calendar dateFromComponents:mergedComponents];
    
    [self checkUserNotificationEnable:mergedDate];
    
//    [self addLocalNoticeWith:mergedDate];
    
//    [[DDDataBaseTool shareInstance] addScheduleTypename:_repostModel.__typename owner:[_repostModel.owner mj_JSONObject] contentText:_repostModel.contentText display_resources:[_repostModel.display_resources mj_JSONObject] updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:_repostModel.hasTags tip:_repostModel.tip media_Array:_repostModel.media_Array repostId:_repostModel.repostId display_url:_repostModel.display_url video_url:_repostModel.video_url mediaItems:_repostModel.media_list scheduleTime:mergedDate];
    
}
-(void)updateSchedule{
    if((!self.day_date) || (!self.hour_date)){
        [self.view makeToast:STRING(@"Toast_Error") duration:2.0 position:CSToastPositionCenter];
        return;
    }
    [MBProgressHUD showHUDAddedTo:self.view animated:YES];
    
    NSCalendar *calendar = [[NSCalendar alloc]initWithCalendarIdentifier:NSCalendarIdentifierGregorian];
    calendar.timeZone = [NSTimeZone systemTimeZone];
    NSDateComponents *mergedComponents = [calendar components:NSCalendarUnitYear | NSCalendarUnitMonth | NSCalendarUnitDay fromDate:_day_date];
    NSDateComponents *timeComponentsFromTime = [calendar components:NSCalendarUnitHour | NSCalendarUnitMinute  fromDate:_hour_date];
    mergedComponents.hour = timeComponentsFromTime.hour;
    mergedComponents.minute = timeComponentsFromTime.minute;
    NSDate *mergedDate = [calendar dateFromComponents:mergedComponents];
    
    [self updateNotificationTriggerWithIdentifier:_repostModel.repostId schedule:mergedDate];
}

- (void)addLocalNoticeWith:(NSDate *)selectDate {
       
    
    
       __weak typeof(self)weakself = self;
    
        UNUserNotificationCenter *center = [UNUserNotificationCenter currentNotificationCenter];
        UNMutableNotificationContent *content = [[UNMutableNotificationContent alloc] init];
        // 标题
        content.title = STRING(@"Schedule_ScheduleRepost_Yourscheduledtimehascome");
//        content.subtitle = self.repostModel.owner.username;
//        // 内容
//        content.body = self.repostModel.contentText;
    
    
        NSDictionary *dict = [self.repostModel mj_JSONObject];
    
        content.userInfo = dict;
        // 声音
       // 默认声音
        content.sound = [UNNotificationSound defaultSound];
        NSCalendar *calendar = [NSCalendar currentCalendar];
        NSDateComponents *components = [calendar components:NSCalendarUnitYear|NSCalendarUnitMonth|NSCalendarUnitDay|NSCalendarUnitDay|NSCalendarUnitHour|NSCalendarUnitMinute fromDate:selectDate];

        UNCalendarNotificationTrigger *calendarTrigger = [UNCalendarNotificationTrigger triggerWithDateMatchingComponents:components repeats:NO];
        // 添加通知的标识符，可以用于移除，更新等操作
        NSString *identifier = self.repostModel.repostId;
        UNNotificationRequest *request = [UNNotificationRequest requestWithIdentifier:identifier content:content trigger:calendarTrigger];
        [center addNotificationRequest:request withCompletionHandler:^(NSError *_Nullable error) {
            
            dispatch_async(dispatch_get_main_queue(), ^{
                [MBProgressHUD hideHUDForView:weakself.view animated:YES];
                [weakself adddataBase:selectDate];
                if(weakself.callBack){
                    weakself.callBack();
                    [[ThinkingAnalyticsSDK sharedInstance] track:@"click_respot"];
                }
                [weakself.navigationController popViewControllerAnimated:YES];
            });
          
        }];
}
-(void)adddataBase:(NSDate *)date{
    NSDictionary *owner = [_repostModel.owner mj_JSONObject];
    NSArray *display_resources = [NSArray mj_keyValuesArrayWithObjectArray:_repostModel.display_resources];
//    _repostModel.repostId = [NSString stringWithFormat:@"%@%ld",_repostModel.repostId,(long)[[NSDate date] timeIntervalSince1970]];
    [[DDDataBaseTool shareInstance] addScheduleTypename:_repostModel.__typename owner:owner contentText:_repostModel.contentText display_resources:display_resources updataTime:[NSDate date] creatTime:[NSDate date] repostStuate:@1 hasTags:_repostModel.hasTags tip:_repostModel.tip media_Array:_repostModel.media_Array repostId:_repostModel.repostId display_url:_repostModel.display_url video_url:_repostModel.video_url mediaItems:_repostModel.media_list scheduleTime:date editContentText:_repostModel.editContentText];
    
}
//// 移除某一个指定的通知
//- (void)removeOneNotificationWithID:(NSString *)noticeId {
//    UNUserNotificationCenter *center = [UNUserNotificationCenter currentNotificationCenter];
//    [center getPendingNotificationRequestsWithCompletionHandler:^(NSArray<UNNotificationRequest *> * _Nonnull requests) {
//        for (UNNotificationRequest *req in requests){
//            NSLog(@"存在的ID:%@\n",req.identifier);
//        }
//        NSLog(@"移除currentID:%@",noticeId);
//    }];
//
//    [center removePendingNotificationRequestsWithIdentifiers:@[noticeId]];
//}
//
//// 移除所有通知
//- (void)removeAllNotification {
//    UNUserNotificationCenter *center = [UNUserNotificationCenter currentNotificationCenter];
//    [center removeAllPendingNotificationRequests];
//}
- (void)checkUserNotificationEnable:(NSDate *)date{ // 判断用户是否允许接收通知
    __weak typeof(self)weakself = self;
    __block BOOL isOn = NO;
    UNUserNotificationCenter *center = [UNUserNotificationCenter currentNotificationCenter];
    [center getNotificationSettingsWithCompletionHandler:^(UNNotificationSettings * _Nonnull settings) {
        if (settings.notificationCenterSetting == UNNotificationSettingEnabled) {
            isOn = YES;
            [weakself addLocalNoticeWith:date];
        }else {
            dispatch_async(dispatch_get_main_queue(), ^{
                [MBProgressHUD hideHUDForView:weakself.view animated:YES];
                isOn = NO;
               [weakself showAlertView];
            });
         
        }
    }];
}

- (void)showAlertView {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:STRING(@"Schedule_ScheduleRepost_Notificationpermissionnotgrantedpleasegotosettings") preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:STRING(@"Schedule_ScheduleRepost_Cancel") style:UIAlertActionStyleCancel handler:nil]];
    [alert addAction:[UIAlertAction actionWithTitle:STRING(@"GO") style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
         [self goToAppSystemSetting];
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

// 如果用户关闭了接收通知功能，该方法可以跳转到APP设置页面进行修改
- (void)goToAppSystemSetting {
    dispatch_async(dispatch_get_main_queue(), ^{
        UIApplication *application = [UIApplication sharedApplication];
        NSURL *url = [NSURL URLWithString:UIApplicationOpenSettingsURLString];
        if ([application respondsToSelector:@selector(openURL:options:completionHandler:)]) {
            [application openURL:url options:@{} completionHandler:nil];
        }
    });
}
//更新通知
- (void)updateNotificationTriggerWithIdentifier:(NSString *)identifier schedule:(NSDate *)scheduleTime{
    UNUserNotificationCenter *center = [UNUserNotificationCenter currentNotificationCenter];
    __weak typeof(self)weakself =self;
    // 获取当前的通知请求
    [center getPendingNotificationRequestsWithCompletionHandler:^(NSArray<UNNotificationRequest *> * _Nonnull requests) {
        if(requests.count == 0){
//            [MBProgressHUD hideHUDForView:weakself.view animated:YES];
            UNUserNotificationCenter *center = [UNUserNotificationCenter currentNotificationCenter];
            UNMutableNotificationContent *content = [[UNMutableNotificationContent alloc] init];
            // 标题
            content.title = STRING(@"Schedule_ScheduleRepost_Yourscheduledtimehascome");
            NSDictionary *dict = [weakself.repostModel mj_JSONObject];
        
            content.userInfo = dict;
            // 声音
           // 默认声音
            content.sound = [UNNotificationSound defaultSound];
            NSCalendar *calendar = [NSCalendar currentCalendar];
            NSDateComponents *components = [calendar components:NSCalendarUnitYear|NSCalendarUnitMonth|NSCalendarUnitDay|NSCalendarUnitDay|NSCalendarUnitHour|NSCalendarUnitMinute fromDate:scheduleTime];

            UNCalendarNotificationTrigger *calendarTrigger = [UNCalendarNotificationTrigger triggerWithDateMatchingComponents:components repeats:NO];
            // 添加通知的标识符，可以用于移除，更新等操作
            NSString *identifier = weakself.repostModel.repostId;
            UNNotificationRequest *request = [UNNotificationRequest requestWithIdentifier:identifier content:content trigger:calendarTrigger];
            [center addNotificationRequest:request withCompletionHandler:^(NSError *_Nullable error) {
                
                dispatch_async(dispatch_get_main_queue(), ^{
                    [MBProgressHUD hideHUDForView:weakself.view animated:YES];
                    
                    if (error) {
                        [weakself.view makeToast:STRING(@"Toast_Error") duration:3.0 position:CSToastPositionCenter];
                    } else {
                        [weakself updataDataBase:scheduleTime];
                        if(weakself.callBack){
                            weakself.callBack();
                        }
                        [weakself.navigationController popViewControllerAnimated:YES];
                        [[ThinkingAnalyticsSDK sharedInstance] track:@"click_respot"];
                    }
                  
                });
              
            }];
            return;
        }else{
            
            for (UNNotificationRequest *request in requests) {
                if ([request.identifier isEqualToString:identifier]) {
                    // 创建一个新的触发条件
                    NSCalendar *calendar = [NSCalendar currentCalendar];
                    NSDateComponents *components = [calendar components:NSCalendarUnitYear|NSCalendarUnitMonth|NSCalendarUnitDay|NSCalendarUnitDay|NSCalendarUnitHour|NSCalendarUnitMinute fromDate:scheduleTime];
                    UNCalendarNotificationTrigger *newTrigger = [UNCalendarNotificationTrigger triggerWithDateMatchingComponents:components repeats:NO];
                    // 创建一个新的通知请求，只更新触发时间
                    UNNotificationRequest *updatedRequest = [UNNotificationRequest requestWithIdentifier:identifier content:request.content trigger:newTrigger];
                    
                    // 移除旧的通知请求
                    [center removePendingNotificationRequestsWithIdentifiers:@[identifier]];
                    
                    // 添加新的通知请求
                    [center addNotificationRequest:updatedRequest withCompletionHandler:^(NSError * _Nullable error) {
                        dispatch_async(dispatch_get_main_queue(), ^{
                            [MBProgressHUD hideHUDForView:weakself.view animated:YES];
                            
                            if (error) {
                                [weakself.view makeToast:STRING(@"Toast_Error") duration:3.0 position:CSToastPositionCenter];
                            } else {
                                [weakself updataDataBase:scheduleTime];
                                if(weakself.callBack){
                                    weakself.callBack();
                                }
                                [weakself.navigationController popViewControllerAnimated:YES];
                            }
                          
                        });
                      
                    }];
                    
                    break; // 找到匹配的通知后退出循环
                }else {
                    dispatch_async(dispatch_get_main_queue(), ^{
                        [MBProgressHUD hideHUDForView:weakself.view animated:YES];
                        [weakself.view makeToast:STRING(@"Toast_Error") duration:3.0 position:CSToastPositionCenter];
                    });
                }
            }
        }

    }];
}

-(void)updataDataBase:(NSDate *)date{
    [[DDDataBaseTool shareInstance] UpdateScheduleTime:date repostId:_repostModel.repostId];
}
@end
