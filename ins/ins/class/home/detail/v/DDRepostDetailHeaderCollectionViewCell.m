//
//  DDRepostDetailHeaderCollectionViewCell.m
//  ins
//
//  Created by DaVinci on 2023/7/31.
//

#import "DDRepostDetailHeaderCollectionViewCell.h"
@interface DDRepostDetailHeaderCollectionViewCell()
@property(nonatomic,assign) CGFloat image_height;
@property(nonatomic,assign) CGFloat image_width;
@end
@implementation DDRepostDetailHeaderCollectionViewCell
- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.contentView.backgroundColor = [UIColor baseViewBackgroundColor];
        self.backgroundColor = [UIColor baseViewBackgroundColor];
        
        self.content_imageView = [[UIImageView alloc] init];
        self.content_imageView.contentMode = UIViewContentModeScaleAspectFit;
        [self.contentView addSubview:self.content_imageView];
        [self.content_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self.contentView);
        }];
        
        self.WaterMark_view = [[DDWaterMark_view alloc] init];
        self.WaterMark_view.hidden = YES;
        [self.contentView addSubview:self.WaterMark_view];
        [self.WaterMark_view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.contentView);
            make.bottom.equalTo(self.contentView);
            make.height.equalTo(@21);
        }];
    }
    return self;
}

-(void)fillCell:(NSString *)url{
    __weak typeof(self)weakself = self;
    
    UIImage *image = [[SDImageCache sharedImageCache] imageFromCacheForKey:url];
    if(image){
        self.content_imageView.image = image;
        [self.content_imageView layoutIfNeeded];
        float widthRatio = self.content_imageView.bounds.size.width / self.content_imageView.image.size.width;
        float heightRatio = self.content_imageView.bounds.size.height / self.content_imageView.image.size.height;
        float scale = MIN(widthRatio,heightRatio);
        float imageWidth = scale * self.content_imageView.image.size.width;
        float imageHeight = scale * self.content_imageView.image.size.height;
        self.image_width = imageWidth;
        self.image_height = imageHeight;
       [self SwitchWater_markMarkPositionStyle:self.markPositionStyle WarterMarkStyle:self.WarterMarkStyle];
    }else{
        [[SDWebImageDownloader sharedDownloader] downloadImageWithURL:[NSURL URLWithString:url] completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error, BOOL finished) {
            if(finished){
                if(!error){
                    weakself.content_imageView.image = image;
                    float widthRatio = weakself.content_imageView.bounds.size.width / weakself.content_imageView.image.size.width;
                    float heightRatio = weakself.content_imageView.bounds.size.height / weakself.content_imageView.image.size.height;
                    float scale = MIN(widthRatio,heightRatio);
                    float imageWidth = scale * weakself.content_imageView.image.size.width;
                    float imageHeight = scale * weakself.content_imageView.image.size.height;
                    weakself.image_width = imageWidth;
                    weakself.image_height = imageHeight;
                   [weakself SwitchWater_markMarkPositionStyle:weakself.markPositionStyle WarterMarkStyle:weakself.WarterMarkStyle];
                }
            }
        }];
    }  
}



-(void)SwitchWater_markMarkPositionStyle:(MarkPositionStyle )MarkPositionStyle WarterMarkStyle:(WarterMarkStyle )WarterMarkStyle{

    if(!self.image_width || !self.image_height){
        return;
    }
    
    switch (MarkPositionStyle) {
        case MarkPosition_BottomLeft:
        {
            self.WaterMark_view.hidden = NO;
            [self.WaterMark_view mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.left.equalTo(self.contentView).offset((SCREENW-self.image_width)*0.5);
                make.bottom.equalTo(self.contentView).offset(-(SCREENW-self.image_height)*0.5);
                make.height.equalTo(@21);
            }];
        }
            break;
        case MarkPosition_BottomRight:
        {
            self.WaterMark_view.hidden = NO;
            [self.WaterMark_view mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.right.equalTo(self.contentView).offset(-(SCREENW-self.image_width)*0.5);
                make.bottom.equalTo(self.contentView).offset(-(SCREENW-self.image_height)*0.5);
                make.height.equalTo(@21);
            }];
        }
            break;
        case MarkPosition_TopLeft:
        {
            self.WaterMark_view.hidden = NO;
            [self.WaterMark_view mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.left.equalTo(self.contentView).offset((SCREENW-self.image_width)*0.5);
                make.top.equalTo(self.contentView).offset((SCREENW-self.image_height)*0.5);
                make.height.equalTo(@21);
            }];
        }
            break;
        case MarkPosition_TopRight:
        {
            self.WaterMark_view.hidden = NO;
            [self.WaterMark_view mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.right.equalTo(self.contentView).offset(-(SCREENW-self.image_width)*0.5);
                make.top.equalTo(self.contentView).offset((SCREENW-self.image_height)*0.5);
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
@end
