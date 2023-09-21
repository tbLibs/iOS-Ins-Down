//
//  DDRepostDetailProcessingViewController.m
//  ins
//
//  Created by DaVinci on 2023/8/1.
//

#import "DDRepostDetailProcessingViewController.h"
#import "ZZCircleProgress.h"
#import "DDRepostDetaimedialModel.h"
#import <AVFoundation/AVFoundation.h>

@interface DDRepostDetailProcessingViewController ()
@property (strong, nonatomic) ZZCircleProgress *progressView;
@property(nonatomic, strong) UITapGestureRecognizer *tapBehindGesture;

@property(nonatomic, assign) BOOL islastMedia;

@end

@implementation DDRepostDetailProcessingViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.tapBehindGesture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleTapBehind:)];
    [self.tapBehindGesture setNumberOfTapsRequired:1];
    [self.tapBehindGesture setCancelsTouchesInView:NO]; //So the user can still interact with controls in the modal view
    [[DDKitTool getMainWindow] addGestureRecognizer:self.tapBehindGesture];
    [self initUI];
    
    self.islastMedia = NO;
}
-(void)dealloc{
    [[DDKitTool getMainWindow] removeGestureRecognizer:self.tapBehindGesture];
}
#pragma mark - UIGestureRecognizer Delegate
- (void)handleTapBehind:(UITapGestureRecognizer *)sender

{

    if (sender.state == UIGestureRecognizerStateEnded) {
        CGPoint location = [sender locationInView:nil];
        if (![self.view pointInside:[self.view convertPoint:location fromView:self.view.window] withEvent:nil]) {
          
            [self dismissViewControllerAnimated:YES completion:nil];

        }

    }

}
-(void)viewWillLayoutSubviews{
    [super viewWillLayoutSubviews];
    self.view.frame = CGRectMake(0,SCREENH-256-Navigation_Height, SCREENW, 256);
    self.view.sui_cornerRadius = 25;
    self.view.backgroundColor = [UIColor colorWithHexString:@"#232323"];
}
-(void)initUI{
  
    UILabel  *title_label = [[UILabel alloc] init];
    title_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
    title_label.font = [UIFont fontWithName:@"Poppins-Regular" size:18];
    title_label.text = STRING(@"RepostVideo_repost_Processing");
    [self.view addSubview:title_label];
    [title_label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.top.equalTo(self.view).offset(26);
    }];
    
    self.progressView = [[ZZCircleProgress alloc] initWithFrame:CGRectZero pathBackColor:[[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1] pathFillColor:[UIColor colorWithHexString:@"#3797EF"] startAngle:270 strokeWidth:2];
    self.progressView.backgroundColor = [UIColor clearColor];
    self.progressView.progressLabel.textColor = [UIColor colorWithHexString:@"#3797EF"];
    self.progressView.progressLabel.font = [UIFont fontWithName:@"Poppins-Medium" size:18];
    [self.view addSubview:self.progressView];
    
    [self.progressView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(title_label.mas_bottom).offset(24);
        make.centerX.equalTo(self.view);
        make.size.mas_equalTo(CGSizeMake(68, 68));
    }];
    
    UIButton *cancel_btn = [UIButton buttonWithType:UIButtonTypeCustom];
    cancel_btn.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
    cancel_btn.sui_cornerRadius  = 10;
    [cancel_btn setTitle:STRING(@"RepostVideo_repost_Cancel") forState:UIControlStateNormal];
    [cancel_btn setTitleColor:[UIColor colorWithHexString:@"#3797EF"] forState:UIControlStateNormal];
    cancel_btn.titleLabel.font = [UIFont fontWithName:@"Poppins-Medium" size:19];
    [self.view addSubview:cancel_btn];
    [cancel_btn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(20);
        make.right.equalTo(self.view).offset(-20);
        make.bottom.equalTo(self.view).offset(-TabBar_Bottom-5);
        make.height.equalTo(@54);
    }];
    
    __weak typeof(self)weakself = self;
    [cancel_btn sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
        [weakself dismissViewControllerAnimated:YES completion:^{
                    
        }];
    }];
    
}

-(void)downAllMedia{
    __weak typeof(self)weakself =self;
    for (int i = 0; i < self.dataArray.count; i++) {
        DDRepostDetaiMedialModel *model = self.dataArray[i];
        
        
        if(i == self.dataArray.count-1){
            self.islastMedia = YES;
        }else{
            self.islastMedia = NO;
        }
        
        
        if ([model.__typename isEqualToString:@"GraphImage"] || [model.__typename isEqualToString:@"photo"]) {
            UIImage *image = [[SDImageCache sharedImageCache] imageFromCacheForKey:model.display_url];
            if(image){
                [self.progressView setProgress:1.0*(i*1.00/self.dataArray.count)];
                [self writeImageToAlbum:[weakself markImage:image]];
            }else{
                [[SDWebImageDownloader sharedDownloader] downloadImageWithURL:[NSURL URLWithString:model.display_url] options:0 progress:^(NSInteger receivedSize, NSInteger expectedSize, NSURL * _Nullable targetURL) {
                    [weakself.progressView setProgress:(receivedSize/expectedSize)*(i/self.dataArray.count)];
                } completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error, BOOL finished) {
                    if(finished){
                        if(!error){
                            [weakself writeImageToAlbum:[weakself markImage:image]];
                        }
                    }
                }];
            }
        }else{
            NSString *fullPath = [[DDCacheTool shareInstance] fullPath:model.display_url];
            NSFileManager *fileManager = [NSFileManager defaultManager];
            BOOL isDir = NO;
            BOOL existed = [fileManager fileExistsAtPath:fullPath isDirectory:&isDir];
            if(existed){
                [self.progressView setProgress:0.9*(i*1.00/self.dataArray.count)];
                dispatch_async(dispatch_get_main_queue(), ^{
                    [self saveVideoPhotosAlbumPathURL:[NSURL fileURLWithPath:fullPath]];
                });
            }else{
                AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
                NSURL *urlNew = [NSURL URLWithString:model.display_url];
                NSURLRequest *request = [NSURLRequest requestWithURL:urlNew];
                NSURLSessionDownloadTask *task =[manager downloadTaskWithRequest:request progress:^(NSProgress * _Nonnull downloadProgress) {
                    [weakself.progressView setProgress:(downloadProgress.completedUnitCount/downloadProgress.totalUnitCount)*0.9*(i/self.dataArray.count)];
                 } destination:^NSURL * _Nonnull(NSURL * _Nonnull targetPath, NSURLResponse * _Nonnull response) {
                     return [NSURL fileURLWithPath:fullPath];
              } completionHandler:^(NSURLResponse * _Nonnull response, NSURL * _Nullable filePath, NSError * _Nullable error) {
                  if(!error){
                      dispatch_async(dispatch_get_main_queue(), ^{
                          [weakself saveVideoPhotosAlbumPathURL:[NSURL fileURLWithPath:fullPath]];
                      });
                  }
              }];
                [task resume];
            }
        }
    }
}

//-(void)downMedia{
//    __weak typeof(self)weakself =self;
//    DDRepostDetaiMedialModel *model = self.dataArray[self.selectIndex];
//    if ([model.__typename isEqualToString:@"GraphImage"] || [model.__typename isEqualToString:@"photo"]) {
//        UIImage *image = [[SDImageCache sharedImageCache] imageFromCacheForKey:model.display_url];
//        if(image){
//            [self.progressView setProgress:1.0];
//            self.progressView.duration = 2.0;
//            [self writeImageToAlbum:[weakself markImage:image]];
//        }else{
//            [[SDWebImageDownloader sharedDownloader] downloadImageWithURL:[NSURL URLWithString:model.display_url] options:0 progress:^(NSInteger receivedSize, NSInteger expectedSize, NSURL * _Nullable targetURL) {
//                [weakself.progressView setProgress:(receivedSize/expectedSize)];
//            } completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error, BOOL finished) {
//                if(finished){
//                    if(error){
//                        return [weakself.view makeToast:STRING(@"Toast_Error") duration:3.0 position:CSToastPositionCenter];
//                    }else{
//                        [weakself writeImageToAlbum:[weakself markImage:image]];
//                    }
//
//                }
//            }];
//        }
//    }else{
//        NSString *fullPath = [[DDCacheTool shareInstance] fullPath:model.display_url];
//        NSFileManager *fileManager = [NSFileManager defaultManager];
//        BOOL isDir = NO;
//        BOOL existed = [fileManager fileExistsAtPath:fullPath isDirectory:&isDir];
//        if(existed){
//            [self.progressView setProgress:0.9];
//            self.progressView.duration = 2.0;
//            dispatch_async(dispatch_get_main_queue(), ^{
//                [self saveVideoPhotosAlbumPathURL:[NSURL fileURLWithPath:fullPath]];
//            });
//        }else{
//            AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
//            NSURL *urlNew = [NSURL URLWithString:model.display_url];
//            NSURLRequest *request = [NSURLRequest requestWithURL:urlNew];
//            NSURLSessionDownloadTask *task =[manager downloadTaskWithRequest:request progress:^(NSProgress * _Nonnull downloadProgress) {
//                [self.progressView setProgress:(downloadProgress.completedUnitCount/downloadProgress.totalUnitCount)*0.8];
//             } destination:^NSURL * _Nonnull(NSURL * _Nonnull targetPath, NSURLResponse * _Nonnull response) {
//
//                 return [NSURL fileURLWithPath:fullPath];
//          } completionHandler:^(NSURLResponse * _Nonnull response, NSURL * _Nullable filePath, NSError * _Nullable error) {
//              if(!error){
//                  dispatch_async(dispatch_get_main_queue(), ^{
//                      [weakself saveVideoPhotosAlbumPathURL:[NSURL fileURLWithPath:fullPath]];
//                  });
//              }else{
//                  return [weakself.view makeToast:STRING(@"Toast_Error") duration:3.0 position:CSToastPositionCenter];
//              }
//          }];
//            [task resume];
//        }
//    }
//}

#pragma mark -  写入相册
- (void)writeImageToAlbum:(UIImage*)image{
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
        
        UIImageWriteToSavedPhotosAlbum(image, self, @selector(image:didFinishSavingWithError:contextInfo:), NULL);
    });
}

- (void)image:(UIImage *)image didFinishSavingWithError:(NSError *)error contextInfo:(void *)contextInfo{
    __weak typeof(self)weakself = self;
    dispatch_async(dispatch_get_main_queue(), ^{
        if(self.islastMedia){
            if (error) {
                [[ThinkingAnalyticsSDK sharedInstance] track:@"album_fali"];
            }else{
                [[ThinkingAnalyticsSDK sharedInstance] track:@"album_success"];
                [weakself dismissViewControllerAnimated:YES completion:^{
                    if (weakself.callback) {
                        weakself.callback();
                    }
                }];
            }
        }
    });
}


//videoPath为视频下载到本地之后的本地路径 URL.path
- (void)saveVideo:(NSURL *)videoPath{
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
        
        if (videoPath) {
                if (UIVideoAtPathIsCompatibleWithSavedPhotosAlbum([videoPath path])) {
                    //保存相册核心代码
                    UISaveVideoAtPathToSavedPhotosAlbum([videoPath path], self, @selector(video:didFinishSavingWithError:contextInfo:), nil);
                }
        }
    });
}
//保存视频完成之后的回调
- (void)video:(NSString *)videoPath didFinishSavingWithError:(NSError *)error contextInfo:(void *)contextInfo {
    __weak typeof(self)weakself = self;
    dispatch_async(dispatch_get_main_queue(), ^{
        if(weakself.islastMedia){
            if (error) {
                [[ThinkingAnalyticsSDK sharedInstance] track:@"album_fali"];
                [self.view makeToast:STRING(@"Toast_Errortryagain") duration:2.0 position:CSToastPositionCenter];
            }else{
                [[ThinkingAnalyticsSDK sharedInstance] track:@"album_success"];
                [weakself.progressView setProgress:1.0];
                [weakself dismissViewControllerAnimated:YES completion:^{
                    if (weakself.callback) {
                        weakself.callback();
                    }
                }];
            }
        }
    });
}
//图片水印
-(UIImage*)markImage:(UIImage *)image{
    
    UIImage *markedImage;
    UIImage *WMImage = [self getImageFromView:self.WaterMark_view];
    float widthRatio = image.size.width/SCREENW;
    float heightRatio = image.size.height/SCREENW;
    float scale = MIN(widthRatio,heightRatio);
    switch (self.markPositionStyle) {
        case MarkPosition_BottomLeft:
            {
                markedImage = [image markImage:WMImage size:image.size position:CGPointMake(0, image.size.height-WMImage.size.height*scale)];
            }
            break;
        case MarkPosition_BottomRight:
            {
                markedImage = [image markImage:WMImage size:image.size position:CGPointMake(image.size.width-WMImage.size.width*scale, image.size.height-WMImage.size.height*scale)];
            }
            break;
        case MarkPosition_TopLeft:
            {
                markedImage = [image markImage:WMImage size:image.size position:CGPointMake(0, 0)];
            }
            break;
        case MarkPosition_TopRight:
            {
                markedImage = [image markImage:WMImage size:image.size position:CGPointMake(image.size.width-WMImage.size.width*scale, 0)];
            }
            break;
        case MarkPosition_NoWatermark:{
            return image;
        }
        default:
        {
            return image;
        }
            break;
    }

    return markedImage;
}
-(UIImage*)getImageFromView:(UIView*)theView{
    UIGraphicsBeginImageContextWithOptions(theView.bounds.size, NO, 0.0);
    [theView.layer renderInContext:UIGraphicsGetCurrentContext()];
    UIImage *newImage = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndPDFContext();
    return newImage;
}
//

-(void)saveVideoPhotosAlbumPathURL:(NSURL *)videoPathURL{
    UIImage *markImage = [self getImageFromView:self.WaterMark_view];
    if(self.markPositionStyle == MarkPosition_NoWatermark){
        [self saveVideo:videoPathURL];
    }else{
        [self saveAVideoPath:videoPathURL withWaterImg:markImage MarkPositionStyle:self.markPositionStyle];
    }
}



//视频水印
- (void)saveAVideoPath:(NSURL *)videoPathURL withWaterImg:(UIImage *)img MarkPositionStyle:(MarkPositionStyle )MarkPositionStyle{
    __weak typeof(self)weakself = self;
    if (!videoPathURL) return;
    //1 创建AVAsset实例 AVAsset包含了video的所有信息 self.videoUrl输入视频的路径
    NSDictionary *opts = [NSDictionary dictionaryWithObject:@(YES) forKey:AVURLAssetPreferPreciseDurationAndTimingKey];
    AVURLAsset *videoAsset = [AVURLAsset URLAssetWithURL:videoPathURL options:opts];     //初始化视频媒体文件

    CMTime startTime = kCMTimeZero;
    CMTime endTime = CMTimeMakeWithSeconds(videoAsset.duration.value/videoAsset.duration.timescale, videoAsset.duration.timescale);
    
   
    
    if([[videoAsset tracksWithMediaType:AVMediaTypeVideo] count]== 0){
        dispatch_async(dispatch_get_main_queue(), ^{
           
            [weakself dismissViewControllerAnimated:YES completion:^{
               
            }];
        });
      
        return;
        
    }
    //2 创建AVMutableComposition实例
    AVMutableComposition *mixComposition = [[AVMutableComposition alloc] init];
    
    //3 视频通道  工程文件中的轨道，有音频轨、视频轨等，里面可以插入各种对应的素材
    AVMutableCompositionTrack *videoTrack = [mixComposition addMutableTrackWithMediaType:AVMediaTypeVideo
                                                                        preferredTrackID:kCMPersistentTrackID_Invalid];
    
    //把视频轨道数据加入到可变轨道中 这部分可以做视频裁剪TimeRange
    [videoTrack insertTimeRange:CMTimeRangeMake(startTime, endTime)
                        ofTrack:[[videoAsset tracksWithMediaType:AVMediaTypeVideo] objectAtIndex:0]
                         atTime:kCMTimeZero error:nil];
    
    //说明有音频
    if ([[videoAsset tracksWithMediaType:AVMediaTypeAudio] count]>0) {
        
        //声音采集
        AVURLAsset * audioAsset = [[AVURLAsset alloc] initWithURL:videoPathURL options:opts];
        //音频通道
        AVMutableCompositionTrack * audioTrack = [mixComposition addMutableTrackWithMediaType:AVMediaTypeAudio preferredTrackID:kCMPersistentTrackID_Invalid];
        //音频采集通道
        [audioTrack insertTimeRange:CMTimeRangeMake(startTime, endTime) ofTrack:[[audioAsset tracksWithMediaType:AVMediaTypeAudio] firstObject] atTime:kCMTimeZero error:nil];
        
    }
    
   
    
    //3.1 AVMutableVideoCompositionInstruction 视频轨道中的一个视频，可以缩放、旋转等
    AVMutableVideoCompositionInstruction *mainInstruction = [AVMutableVideoCompositionInstruction videoCompositionInstruction];
    mainInstruction.timeRange = CMTimeRangeMake(startTime, endTime);
    
    // 3.2 AVMutableVideoCompositionLayerInstruction 一个视频轨道，包含了这个轨道上的所有视频素材
    AVMutableVideoCompositionLayerInstruction *videolayerInstruction = [AVMutableVideoCompositionLayerInstruction videoCompositionLayerInstructionWithAssetTrack:videoTrack];
    AVAssetTrack *videoAssetTrack = [[videoAsset tracksWithMediaType:AVMediaTypeVideo] objectAtIndex:0];
    //    UIImageOrientation videoAssetOrientation_  = UIImageOrientationUp;
    BOOL isVideoAssetPortrait_  = NO;
    CGAffineTransform videoTransform = videoAssetTrack.preferredTransform;
    if (videoTransform.a == 0 && videoTransform.b == 1.0 && videoTransform.c == -1.0 && videoTransform.d == 0) {
        //        videoAssetOrientation_ = UIImageOrientationRight;
        isVideoAssetPortrait_ = YES;
    }
    if (videoTransform.a == 0 && videoTransform.b == -1.0 && videoTransform.c == 1.0 && videoTransform.d == 0) {
        //        videoAssetOrientation_ =  UIImageOrientationLeft;
        isVideoAssetPortrait_ = YES;
    }
    [videolayerInstruction setTransform:videoAssetTrack.preferredTransform atTime:kCMTimeZero];
    // 3.3 - Add instructions
    mainInstruction.layerInstructions = [NSArray arrayWithObjects:videolayerInstruction,nil];
    //AVMutableVideoComposition：管理所有视频轨道，可以决定最终视频的尺寸，裁剪需要在这里进行
    AVMutableVideoComposition *mainCompositionInst = [AVMutableVideoComposition videoComposition];
    
    CGSize naturalSize;
    if(isVideoAssetPortrait_){
        naturalSize = CGSizeMake(videoAssetTrack.naturalSize.height, videoAssetTrack.naturalSize.width);
    } else {
        naturalSize = videoAssetTrack.naturalSize;
    }
    float renderWidth, renderHeight;
    renderWidth = naturalSize.width;
    renderHeight = naturalSize.height;
    mainCompositionInst.renderSize = CGSizeMake(renderWidth, renderHeight);
    mainCompositionInst.instructions = [NSArray arrayWithObject:mainInstruction];
    mainCompositionInst.frameDuration = CMTimeMake(1,30);
    
    float widthRatio = renderWidth/SCREENW;
    float heightRatio = renderHeight/SCREENW;
    float scale = MIN(widthRatio,heightRatio);
    switch (MarkPositionStyle) {
        case MarkPosition_BottomLeft:
        {
            [self creatWaterWithComposition:mainCompositionInst waterImg:img size:CGSizeMake(renderWidth, renderHeight) position:CGPointMake(scale*img.size.width*0.5, scale*img.size.height*0.5)];
        }
            break;
        case MarkPosition_BottomRight:
        {
            [self creatWaterWithComposition:mainCompositionInst waterImg:img size:CGSizeMake(renderWidth, renderHeight) position:CGPointMake(renderWidth-scale*img.size.width*0.5, scale*img.size.height*0.5)];
        }
            break;
        case MarkPosition_TopLeft:
        {
            [self creatWaterWithComposition:mainCompositionInst waterImg:img size:CGSizeMake(renderWidth, renderHeight) position:CGPointMake(scale*img.size.width*0.5,renderHeight-scale*img.size.height*0.5)];
        }
            break;
        case MarkPosition_TopRight:
        {
            [self creatWaterWithComposition:mainCompositionInst waterImg:img size:CGSizeMake(renderWidth, renderHeight) position:CGPointMake(renderWidth-scale*img.size.width*0.5, renderHeight-scale*img.size.height*0.5)];
        }
            break;
            
        default:
        {
            [self creatWaterWithComposition:mainCompositionInst waterImg:img size:CGSizeMake(renderWidth, renderHeight) position:CGPointMake(renderWidth*0.5, renderHeight*0.5)];
        }
            break;
    }
   
//  NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
//  NSString *documentsDirectory = [paths objectAtIndex:0];
  NSString  *pathToMovie = [NSString stringWithFormat:@"%@/tt%f.mp4", NSTemporaryDirectory(),[[NSDate date] timeIntervalSince1970]];
  NSURL *compressionFileURL = [NSURL fileURLWithPath:pathToMovie];
//
  
  AVAssetExportSession *exporter =[[AVAssetExportSession alloc]initWithAsset:mixComposition presetName:AVAssetExportPresetHighestQuality];

  exporter.outputURL=compressionFileURL;
  exporter.outputFileType = AVFileTypeQuickTimeMovie;
  exporter.shouldOptimizeForNetworkUse = YES;
  exporter.videoComposition = mainCompositionInst;
    
    [exporter exportAsynchronouslyWithCompletionHandler:^{
        switch (exporter.status) {
                       case AVAssetExportSessionStatusFailed:{
       
                           
                           NSLog(@"Export Status: Fail :%@",exporter.error.localizedDescription);
       
                           break;
                       }
                       case AVAssetExportSessionStatusCancelled:{
       
                           NSLog(@"Export Status: Cancell");
       
                           break;
                       }
                       case AVAssetExportSessionStatusCompleted: {

                           [self saveVideo:compressionFileURL];
                           break;
                       }
                       case AVAssetExportSessionStatusUnknown: {
       
                           NSLog(@"Export Status: Unknown");
                           break;
                       }
                       case AVAssetExportSessionStatusExporting : {
                           
                      
                           break;
                       }
                       case AVAssetExportSessionStatusWaiting: {
       
                           NSLog(@"Export Status: Wating");
                           break;
                       }
       
                   };
    }];
}

- (void)creatWaterWithComposition:(AVMutableVideoComposition *)composition waterImg:(UIImage *)img size:(CGSize )size position:(CGPoint)position{
   //水印
    CALayer *imgLayer = [CALayer layer];
    imgLayer.contents = (id)img.CGImage;
    //    imgLayer.bounds = CGRectMake(0, 0, size.width, size.height);
    
    float widthRatio = size.width/SCREENW;
    float heightRatio = size.height/SCREENW;
    float scale = MIN(widthRatio,heightRatio);
    imgLayer.bounds = CGRectMake(0, 0, img.size.width*scale, img.size.height*scale);

    imgLayer.position = position;
    
    CALayer *overlayLayer = [CALayer layer];
    [overlayLayer addSublayer:imgLayer];
    overlayLayer.frame = CGRectMake(0, 0, size.width, size.height);
    [overlayLayer setMasksToBounds:YES];
    
    CALayer *parentLayer = [CALayer layer];
    CALayer *videoLayer = [CALayer layer];
    parentLayer.frame = CGRectMake(0, 0, size.width, size.height);
    videoLayer.frame = CGRectMake(0, 0, size.width, size.height);
    [parentLayer addSublayer:videoLayer];
    [parentLayer addSublayer:overlayLayer];

    composition.animationTool = [AVVideoCompositionCoreAnimationTool
                                 videoCompositionCoreAnimationToolWithPostProcessingAsVideoLayer:videoLayer inLayer:parentLayer];
}
@end
