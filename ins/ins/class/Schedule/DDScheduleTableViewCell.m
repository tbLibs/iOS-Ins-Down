//
//  DDScheduleTableViewCell.m
//  ins
//
//  Created by DaVinci on 2023/8/15.
//

#import "DDScheduleTableViewCell.h"
@interface DDScheduleTableViewCell()
@property(nonatomic, strong) UIImageView *content_imageView;
//@property(nonatomic, strong) UIImageView *avatar_imageView;
@property(nonatomic, strong) UILabel *name_Label;
@property(nonatomic, strong) UILabel *content_Label;
@end
@implementation DDScheduleTableViewCell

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
        
//        self.avatar_imageView =[[UIImageView alloc] init];
//        self.avatar_imageView.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
//        self.avatar_imageView.sui_cornerRadius = 13;
//        [self.contentView addSubview:self.avatar_imageView];
//        [self.avatar_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.top.equalTo(self.content_imageView);
//            make.left.equalTo(self.content_imageView.mas_right).offset(15);
//            make.size.mas_equalTo(CGSizeMake(26, 26));
//        }];
        
        self.name_Label = [[UILabel alloc] init];
        self.name_Label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.name_Label.font = [UIFont fontWithName:@"Poppins-Regular" size:15];
        [self.contentView addSubview:self.name_Label];
        [self.name_Label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.content_imageView);
            make.left.equalTo(self.content_imageView.mas_right).offset(15);
        }];
        
        self.content_Label = [[UILabel alloc] init];
        self.content_Label.textColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.5];
        self.content_Label.font = [UIFont fontWithName:@"Poppins-Regular" size:12];
        self.content_Label.numberOfLines = 0;
        [self.contentView addSubview:self.content_Label];
        [self.content_Label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.content_imageView.mas_right).offset(15);
            make.right.equalTo(self.contentView).offset(-21);
            make.top.equalTo(self.name_Label.mas_bottom).offset(15);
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
        
    }
    return self;
}

-(void)fillCell:(DDRepostModel *)model{
    
    if(model.display_resources.count > 0){
        DDRepostdisplayRecourceModel *dispalyModel = model.display_resources.firstObject;
        [self.content_imageView sd_setImageWithURL:[NSURL URLWithString:dispalyModel.src] placeholderImage:[UIImage imageNamed:@"placeholder"]];
    }else{
        self.content_imageView.image = [UIImage imageNamed:@"placeholder"];
    }
   
     NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
    [dateFormatter setDateFormat:@"MMM,dd,YYYY HH:mm"]; // 设置时间格式
       // 将NSDate转换为时间字符串
    NSString *timeString = [dateFormatter stringFromDate:model.scheduleTime];
    self.name_Label.text = timeString;
    self.content_Label.text = model.contentText;
    
    
}
@end
