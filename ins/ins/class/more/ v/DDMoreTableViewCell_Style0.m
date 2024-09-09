//
//  DDMoreTableViewCell_Style0.m
//  ins
//
//  Created by DaVinci on 2023/10/9.
//

#import "DDMoreTableViewCell_Style0.h"
#import "DDMoreTableViewCell_Style0_iconView.h"
@interface DDMoreTableViewCell_Style0()
@property(nonatomic,strong)DDMoreTableViewCell_Style0_iconView *Hastags_iconView;
@property(nonatomic,strong)DDMoreTableViewCell_Style0_iconView *Schedule_iconView;
@property(nonatomic,strong)DDMoreTableViewCell_Style0_iconView *AIcaption_iconView;
@end
@implementation DDMoreTableViewCell_Style0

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
        
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = [UIColor baseNavBackgroundColor];
        self.contentView.backgroundColor =[UIColor baseViewBackgroundColor];
        
        
        self.Hastags_iconView = [[DDMoreTableViewCell_Style0_iconView alloc] init];
        self.Hastags_iconView.Title_label.text = STRING(@"Hashtags_Hashtags");
        self.Hastags_iconView.icon_ImageView.image = [UIImage imageNamed:@"home_icon_hastags"];
        [self.contentView addSubview:self.Hastags_iconView];
        [self.Hastags_iconView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.top.bottom.equalTo(self.contentView);
            make.width.equalTo(@(SCREENW/3));
        }];

        self.Schedule_iconView = [[DDMoreTableViewCell_Style0_iconView alloc] init];
        self.Schedule_iconView.Title_label.text = STRING(@"Schedule_Schedule");
        self.Schedule_iconView.icon_ImageView.image = [UIImage imageNamed:@"home_icon_schedule"];
        [self.contentView addSubview:self.Schedule_iconView];
        [self.Schedule_iconView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.bottom.equalTo(self.contentView);
            make.centerX.equalTo(self.contentView);
            make.width.equalTo(@(SCREENW/3));
        }];
        self.AIcaption_iconView = [[DDMoreTableViewCell_Style0_iconView alloc] init];
        self.AIcaption_iconView.Title_label.text = STRING(@"AICaption_AICaption");
        self.AIcaption_iconView.icon_ImageView.image = [UIImage imageNamed:@"home_icon_aicaption"];
        [self.contentView addSubview:self.AIcaption_iconView];
        [self.AIcaption_iconView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.top.bottom.equalTo(self.contentView);
            make.width.equalTo(@(SCREENW/3));
        }];
        
        __weak typeof(self)weakself = self;
        [self.Hastags_iconView sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
            if(weakself.callBack){
                weakself.callBack(@"Hastags");
            }
        }];
        [self.Schedule_iconView sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
            if(weakself.callBack){
                weakself.callBack(@"Schedule");
            }
        }];
        [self.AIcaption_iconView sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
            if(weakself.callBack){
                weakself.callBack(@"AI caption");
            }
        }];
    }
    return self;
}
@end
