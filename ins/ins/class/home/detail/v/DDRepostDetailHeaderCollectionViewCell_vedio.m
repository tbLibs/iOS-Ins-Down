//
//  DDRepostDetailHeaderCollectionViewCell_vedio.m
//  ins
//
//  Created by DaVinci on 2023/8/2.
//

#import "DDRepostDetailHeaderCollectionViewCell_vedio.h"
@interface DDRepostDetailHeaderCollectionViewCell_vedio()
@property(nonatomic, assign) AVPlayerStatus PlayerStatus;
@end

@implementation DDRepostDetailHeaderCollectionViewCell_vedio
-(void)setUrlStr:(NSString *)urlStr{
    _urlStr = urlStr;
//    NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
//    NSString *documentsDirectory = [NSString stringWithFormat:@"%@/video",[paths objectAtIndex:0]];
//    NSString  *fullPath = [NSString stringWithFormat:@"%@/%@.mp4", documentsDirectory,[_urlStr sui_base64Encode]];


    NSURL *compressionFileURL;

    NSString *fullPath = [[DDCacheTool shareInstance] fullPath:_urlStr];
    NSFileManager *fileManager = [NSFileManager defaultManager];
    BOOL isDir = NO;
    BOOL existed = [fileManager fileExistsAtPath:fullPath isDirectory:&isDir];
    if(existed){
        compressionFileURL = [NSURL fileURLWithPath:fullPath];
    }else{
        compressionFileURL = [NSURL URLWithString:_urlStr];
    }
     AVURLAsset* asset = [[AVURLAsset alloc] initWithURL:compressionFileURL options:nil];
     AVPlayerItem* item = [[AVPlayerItem alloc] initWithAsset:asset];
    [self.avPlayerVC.player.currentItem removeObserver:self forKeyPath:@"status"];
    [self.avPlayerVC.player replaceCurrentItemWithPlayerItem:item];
    [item addObserver:self forKeyPath:@"status" options:NSKeyValueObservingOptionNew context:nil];
   
}

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
      
        
        self.avPlayerVC =[[AVPlayerViewController alloc] init];
        self.avPlayerVC.allowsPictureInPicturePlayback = NO;
        self.avPlayerVC.player = [[AVPlayer alloc] initWithURL:[NSURL URLWithString:self.urlStr]];
        [self.contentView addSubview:self.avPlayerVC.view];
        [self.avPlayerVC.view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self.contentView);
        }];
        self.WaterMark_view = [[DDWaterMark_view alloc] init];
        self.WaterMark_view.hidden = YES;
        [self.avPlayerVC.contentOverlayView addSubview:self.WaterMark_view];
        [self.WaterMark_view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.avPlayerVC.contentOverlayView);
            make.bottom.equalTo(self.avPlayerVC.contentOverlayView);
            make.height.equalTo(@21);
        }];
        
        
        self.video_lplay_imageView = [[UIImageView alloc] init];
        self.video_lplay_imageView.image = [UIImage imageNamed:@"play"];
        [self.avPlayerVC.contentOverlayView  addSubview:self.video_lplay_imageView];
        [self.video_lplay_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.center.equalTo(self.avPlayerVC.contentOverlayView);
        }];
        
        [self.avPlayerVC.player addObserver:self forKeyPath:@"rate" options:NSKeyValueObservingOptionNew context:nil];
    }
    return self;
}
// KVO 方法
- (void)observeValueForKeyPath:(NSString *)keyPath ofObject:(id)object change:(NSDictionary<NSKeyValueChangeKey,id> *)change context:(void *)context {
//    AVPlayerItem *playerItem = (AVPlayerItem *)object;
    if ([keyPath isEqualToString:@"status"]) {
        AVPlayerStatus status = [[change objectForKey:@"new"] integerValue];
        self.PlayerStatus = status;
        if (status == AVPlayerStatusReadyToPlay) {
            [self SwitchWater_markMarkPositionStyle:self.markPositionStyle WarterMarkStyle:self.WarterMarkStyle];
        } else if (status == AVPlayerStatusFailed) {
            return;
        } else if (status == AVPlayerStatusUnknown){
            return;
        }
    }
    
    if (object == self.avPlayerVC.player && [keyPath isEqualToString:@"rate"]) {
        if ([change[NSKeyValueChangeNewKey] floatValue] == 0.0) {
            self.video_lplay_imageView.hidden = NO;
        } else {
            self.video_lplay_imageView.hidden = YES;
        }
    }
}


-(void)SwitchWater_markMarkPositionStyle:(MarkPositionStyle )MarkPositionStyle WarterMarkStyle:(WarterMarkStyle )WarterMarkStyle{
    if(!(self.PlayerStatus == AVPlayerStatusReadyToPlay)){
        return;
    }
    if (CGRectGetWidth(self.avPlayerVC.videoBounds) == 0 || CGRectGetHeight(self.avPlayerVC.videoBounds) == 0) {
        return;
    }
    switch (MarkPositionStyle) {
        case MarkPosition_BottomLeft:
        {
            self.WaterMark_view.hidden = NO;
            [self.WaterMark_view mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.left.equalTo(self.avPlayerVC.contentOverlayView).offset(self.avPlayerVC.videoBounds.origin.x);
                make.bottom.equalTo(self.avPlayerVC.contentOverlayView);
                make.height.equalTo(@21);
            }];
        }
            break;
        case MarkPosition_BottomRight:
        {
            self.WaterMark_view.hidden = NO;
            [self.WaterMark_view mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.right.equalTo(self.avPlayerVC.contentOverlayView).offset(-(SCREENW-self.avPlayerVC.videoBounds.size.width-self.avPlayerVC.videoBounds.origin.x));
                make.bottom.equalTo(self.avPlayerVC.contentOverlayView);
                make.height.equalTo(@21);
            }];
        }
            break;
        case MarkPosition_TopLeft:
        {
            self.WaterMark_view.hidden = NO;
            [self.WaterMark_view mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.left.equalTo(self.avPlayerVC.contentOverlayView).offset(self.avPlayerVC.videoBounds.origin.x);
                make.top.equalTo(self.avPlayerVC.contentOverlayView).offset(self.avPlayerVC.videoBounds.origin.y);
                make.height.equalTo(@21);
            }];
        }
            break;
        case MarkPosition_TopRight:
        {
            self.WaterMark_view.hidden = NO;
            [self.WaterMark_view mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.right.equalTo(self.avPlayerVC.contentOverlayView).offset(-(SCREENW-self.avPlayerVC.videoBounds.size.width-self.avPlayerVC.videoBounds.origin.x));
                make.top.equalTo(self.avPlayerVC.contentOverlayView).offset(self.avPlayerVC.videoBounds.origin.y);
                make.height.equalTo(@21);
            }];
        }
            break;
        case MarkPosition_NoWatermark:
        {
            self.WaterMark_view.hidden = YES;
        }
            break;
        default:
            break;
    }
    
    if(WarterMarkStyle == WarterMark_Light){
        self.WaterMark_view.backgroundColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.WaterMark_view.name_label.textColor = [UIColor colorWithHexString:@"#000000"];
        self.WaterMark_view.logo_imageView.image = [UIImage imageNamed:@"warterMark_logo"];
    }else{
        self.WaterMark_view.backgroundColor = [UIColor colorWithHexString:@"#000000"];
        self.WaterMark_view.name_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.WaterMark_view.logo_imageView.image = [UIImage imageNamed:@"warterMark_light_logo"];
    }
    
}
-(void)dealloc{
    [self.avPlayerVC.player.currentItem removeObserver:self forKeyPath:@"status"];
    [self.avPlayerVC.player removeObserver:self forKeyPath:@"rate"];
    // 停止播放并释放资源
    [self.avPlayerVC.player.currentItem cancelPendingSeeks];
    [self.avPlayerVC.player.currentItem.asset cancelLoading];
    [self.avPlayerVC.player pause];
    self.avPlayerVC.player = nil;
    
}
@end
