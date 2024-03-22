//
//  DDRepostTableViewCell.m
//  ins
//
//  Created by DaVinci on 2023/7/28.
//

#import "DDRepostTableViewCell.h"
#import "DDRepostDetaiMedialModel.h"
#import <AVFoundation/AVFoundation.h>
@interface DDRepostTableViewCell()
@property(nonatomic, strong) UIImageView *content_imageView;
@property(nonatomic, strong) UIImageView *avatar_imageView;
@property(nonatomic, strong) UILabel *name_Label;
@property(nonatomic, strong) UILabel *content_Label;
@property(nonatomic, strong) UIImageView *videoLogo_imageView;
@end
@implementation DDRepostTableViewCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if(self){
        self.contentView.backgroundColor = [UIColor baseViewBackgroundColor];
        
        
        self.content_imageView =[[UIImageView alloc] init];
        self.content_imageView.sui_cornerRadius = 10;
        self.content_imageView.contentMode = UIViewContentModeScaleAspectFill;
        self.content_imageView.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        [self.contentView addSubview:self.content_imageView];
        [self.content_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.contentView);
            make.left.equalTo(self.contentView).offset(21);
            make.size.mas_equalTo(CGSizeMake(92, 92));
        }];
        
        self.avatar_imageView =[[UIImageView alloc] init];
        self.avatar_imageView.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        self.avatar_imageView.sui_cornerRadius = 13;
        [self.contentView addSubview:self.avatar_imageView];
        [self.avatar_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.content_imageView);
            make.left.equalTo(self.content_imageView.mas_right).offset(15);
            make.size.mas_equalTo(CGSizeMake(26, 26));
        }];
        
        self.name_Label = [[UILabel alloc] init];
        self.name_Label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.name_Label.font = [UIFont fontWithName:@"Poppins-Regular" size:15];
        [self.contentView addSubview:self.name_Label];
        [self.name_Label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.avatar_imageView.mas_right).offset(10);
            make.centerY.equalTo(self.avatar_imageView);
        }];
        
        self.content_Label = [[UILabel alloc] init];
        self.content_Label.textColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.5];
        self.content_Label.font = [UIFont fontWithName:@"Poppins-Regular" size:12];
        self.content_Label.numberOfLines = 0;
        [self.contentView addSubview:self.content_Label];
        [self.content_Label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.content_imageView.mas_right).offset(15);
            make.right.equalTo(self.contentView).offset(-21);
            make.top.equalTo(self.avatar_imageView.mas_bottom).offset(15);
            make.bottom.equalTo(self.content_imageView);
        }];
        
        UIView *line= [[UIView alloc] init];
        line.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.08];
        [self.contentView addSubview:line];
        [line mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.contentView);
            make.right.equalTo(self.contentView);
            make.bottom.equalTo(self.contentView);
            make.height.mas_equalTo(1);
        }];
        
        
        self.videoLogo_imageView = [[UIImageView alloc] init];
        self.videoLogo_imageView.image = [UIImage imageNamed:@"video"];
        self.videoLogo_imageView.hidden = YES;
        [self.contentView addSubview:self.videoLogo_imageView];
        [self.videoLogo_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(CGSizeMake(22, 22));
            make.bottom.equalTo(self.content_imageView).offset(0);
            make.right.equalTo(self.content_imageView).offset(-4);
        }];
        
    }
    return self;
}

-(void)fillCell:(DDRepostModel *)model{
    self.content_imageView.image = [UIImage imageNamed:@"placeholder"];
    if(model.display_resources.count > 0){
        DDRepostdisplayRecourceModel *dispalyModel = model.display_resources.firstObject;
        [self.content_imageView sd_setImageWithURL:[NSURL URLWithString:dispalyModel.src] placeholderImage:[UIImage imageNamed:@"placeholder"]];
    }else{
        
        if (model.video_url.sui_delstrBlankAndWrapInHeadTail.length > 0 ) {
            UIImage *image =  [[SDImageCache sharedImageCache] imageFromDiskCacheForKey:model.video_url];
            if(image){
                self.content_imageView.image = image;
            }else{
                __weak typeof(self)weakself = self;
                [self generateThumbnailForVideoAtURL:[NSURL URLWithString:model.video_url] time:CMTimeMakeWithSeconds(5.0, 600) completion:^(UIImage *thumbnail) {
                    __strong typeof(weakself) strongSelf = weakself;
                   if (strongSelf) {
                       strongSelf.content_imageView.image = thumbnail;
                   }
                }];
                
            }
        } else {
            NSDictionary *mediaDict = model.media_list.firstObject;
            NSString *mediaType = mediaDict[@"media_type"];
            NSString *mediaURL = mediaDict[@"media_url"];
            if([mediaType isEqualToString:@"Post-Video"] ||[mediaType isEqualToString:@"Story-Video"] || [mediaType isEqualToString:@"video"]){
                
                UIImage *image = [[SDImageCache sharedImageCache] imageFromDiskCacheForKey:mediaURL];
                if (image) {
                    self.content_imageView.image = [[SDImageCache sharedImageCache] imageFromDiskCacheForKey:mediaURL];
                }else {
                    __weak typeof(self)weakself = self;
                    [self generateThumbnailForVideoAtURL:[NSURL URLWithString:mediaURL] time:CMTimeMakeWithSeconds(5.0, 600) completion:^(UIImage *thumbnail) {
                        __strong typeof(weakself) strongSelf = weakself;
                       if (strongSelf) {
                           strongSelf.content_imageView.image = thumbnail;
                       }
                    }];
                }
                
               
            } else{
                self.content_imageView.image = [[SDImageCache sharedImageCache] imageFromDiskCacheForKey:mediaURL];
            }
        }
       
    }
    [self.avatar_imageView sd_setImageWithURL:[NSURL URLWithString:model.owner.profile_pic_url]];
    self.name_Label.text = model.owner.username;
    self.content_Label.text = model.contentText;
    if([model.__typename isEqualToString:@"GraphVideo"]){
        self.videoLogo_imageView.hidden = NO;
        self.videoLogo_imageView.image = [UIImage imageNamed:@"video"];
    }else if([model.__typename isEqualToString:@"story"]){
        if(model.media_list.count > 1){
            self.videoLogo_imageView.hidden = NO;
            self.videoLogo_imageView.image = [UIImage imageNamed:@"album"];
        }else{
            if(model.media_list.count >0){
                NSDictionary *dict = model.media_list.firstObject;
                if([dict[@"media_type"] isEqualToString:@"Post-Video"] ||[dict[@"media_type"] isEqualToString:@"Story-Video"] || [dict[@"media_type"] isEqualToString:@"video"]){
                    self.videoLogo_imageView.hidden = NO;
                    self.videoLogo_imageView.image = [UIImage imageNamed:@"video"];
                }else if([dict[@"media_type"] isEqualToString:@"Carousel"]){
                    self.videoLogo_imageView.hidden = NO;
                    self.videoLogo_imageView.image = [UIImage imageNamed:@"album"];
                    
                }else{
                    self.videoLogo_imageView.hidden = YES;
                }
            }else{
                self.videoLogo_imageView.hidden = YES;
            }
        }
      
    }else if([model.__typename isEqualToString:@"GraphSidecar"]){
        if(model.media_Array.count > 1){
            self.videoLogo_imageView.hidden = NO;
            self.videoLogo_imageView.image = [UIImage imageNamed:@"album"];
        }else{
            if(model.media_Array >0){
                NSDictionary *dict = model.media_Array.firstObject;
                if([dict[@"media_type"] isEqualToString:@"GraphVideo"]){
                    self.videoLogo_imageView.hidden = NO;
                    self.videoLogo_imageView.image = [UIImage imageNamed:@"video"];
                }else{
                    self.videoLogo_imageView.hidden = YES;
                    
                }
            }else{
                self.videoLogo_imageView.hidden = YES;
            }
        }
        
    }else{
        self.videoLogo_imageView.hidden = YES;
    }
    
    
    
}


- (void)generateThumbnailForVideoAtURL:(NSURL *)videoURL time:(CMTime)time completion:(void (^)(UIImage *thumbnail))completion {
    
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
           AVURLAsset *asset = [[AVURLAsset alloc] initWithURL:videoURL options:nil];
           AVAssetImageGenerator *imageGenerator = [[AVAssetImageGenerator alloc] initWithAsset:asset];
           
           imageGenerator.appliesPreferredTrackTransform = YES;
           CMTime actualTime;
           NSError *error = nil;
           CGImageRef imageRef = [imageGenerator copyCGImageAtTime:time actualTime:&actualTime error:&error];
           
        if (error) {
            NSLog(@"Error generating thumbnail: %@", error);
        }
        
           UIImage *thumbnail = [UIImage imageWithCGImage:imageRef];
           CGImageRelease(imageRef);
            if(thumbnail) {
                [[SDImageCache sharedImageCache] storeImage:thumbnail forKey:[videoURL absoluteString] completion:nil];
            }
           dispatch_async(dispatch_get_main_queue(), ^{
               completion(thumbnail);
           });
       });
    
//    AVURLAsset *asset = [[AVURLAsset alloc] initWithURL:videoURL options:nil];
//    AVAssetImageGenerator *imageGenerator = [[AVAssetImageGenerator alloc] initWithAsset:asset];
//    
//    imageGenerator.appliesPreferredTrackTransform = YES;
//    CMTime actualTime;
//    CGImageRef imageRef = [imageGenerator copyCGImageAtTime:time actualTime:&actualTime error:nil];
//    
//    UIImage *thumbnail = [UIImage imageWithCGImage:imageRef];
//    CGImageRelease(imageRef);
//    
//    return thumbnail;
}


//- (void)getThumbnailForDownloadedVideo:(NSString *)videoFilePath completion:(void (^)(UIImage *thumbnail))completion {
//    NSURL *videoURL = [NSURL fileURLWithPath:videoFilePath];
//    AVURLAsset *asset = [[AVURLAsset alloc] initWithURL:videoURL options:nil];
//    AVAssetImageGenerator *imageGenerator = [[AVAssetImageGenerator alloc] initWithAsset:asset];
//    imageGenerator.appliesPreferredTrackTransform = YES;
//    CMTime time = CMTimeMakeWithSeconds(5.0, 600); // 获取第5秒的帧
//    [imageGenerator generateCGImagesAsynchronouslyForTimes:@[[NSValue valueWithCMTime:time]] completionHandler:^(CMTime requestedTime, CGImageRef image, CMTime actualTime, AVAssetImageGeneratorResult result, NSError *error) {
//        if (result == AVAssetImageGeneratorSucceeded) {
//            UIImage *thumbnail = [UIImage imageWithCGImage:image];
//            completion(thumbnail);
//        } else {
//            completion(nil);
//        }
//    }];
//}
@end
