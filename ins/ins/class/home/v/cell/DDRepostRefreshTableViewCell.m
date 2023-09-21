//
//  DDRepostRefreshTableViewCell.m
//  ins
//
//  Created by DaVinci on 2023/7/28.
//

#import "DDRepostRefreshTableViewCell.h"

@implementation DDRepostRefreshTableViewCell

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
        
        UIView *view1= [[UIView alloc] init];
        view1.sui_cornerRadius = 10;
        view1.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        [self.contentView addSubview:view1];
        [view1 mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.contentView).offset(21);
            make.top.equalTo(self.contentView).offset(18);
            make.size.mas_equalTo(CGSizeMake(92, 92));
        }];
        UIView *view2= [[UIView alloc] init];
        view2.sui_cornerRadius = 4;
        view2.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        [self.contentView addSubview:view2];
        [view2 mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(view1.mas_right).offset(15);
            make.right.equalTo(self.contentView).offset(-90);
            make.top.equalTo(view1);
            make.height.mas_equalTo(18);
        }];
        UIView *view3= [[UIView alloc] init];
        view3.sui_cornerRadius = 3;
        view3.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        [self.contentView addSubview:view3];
        [view3 mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(view1.mas_right).offset(15);
            make.right.equalTo(self.contentView).offset(-20);
            make.top.equalTo(view2.mas_bottom).offset(15);
            make.height.mas_equalTo(13);
        }];
        
        
        UIView *view4= [[UIView alloc] init];
        view4.sui_cornerRadius = 3;
        view4.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        [self.contentView addSubview:view4];
        [view4 mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(view1.mas_right).offset(15);
            make.right.equalTo(self.contentView).offset(-150);
            make.top.equalTo(view3.mas_bottom).offset(10);
            make.height.mas_equalTo(13);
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
        
        self.refresh_imageView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"repost_loading_refresh"]];
        [self.contentView addSubview:self.refresh_imageView];
        [self.refresh_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.equalTo(self.contentView).offset(-18);
            make.right.equalTo(self.contentView).offset(-18);
            make.size.mas_equalTo(CGSizeMake(22, 22));
        }];
        self.refresh_Label = [[UILabel alloc] init];
        self.refresh_Label.textColor =[[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.4];
        self.refresh_Label.text = @"Processing";
        self.refresh_Label.font = [UIFont fontWithName:@"Poppins-Regular" size:15];
        [self.contentView addSubview:self.refresh_Label];
        [self.refresh_Label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.refresh_imageView);
            make.right.equalTo(self.refresh_imageView.mas_left).offset(-5);
        }];
        
//        CABasicAnimation *animation = [CABasicAnimation animationWithKeyPath:@"transform.rotation.z"];
//        animation.fromValue = [NSNumber numberWithFloat:0.f];
//        animation.toValue = [NSNumber numberWithFloat: M_PI *2];
//        animation.duration = 2;
//        animation.autoreverses = NO;
//        animation.removedOnCompletion = NO;
//        animation.fillMode = kCAFillModeForwards;
//        animation.repeatCount = MAXFLOAT;
//        [self.refresh_imageView.layer addAnimation:animation forKey:@"ProcessingAnimatiom"];
    }
    return self;
}
@end
