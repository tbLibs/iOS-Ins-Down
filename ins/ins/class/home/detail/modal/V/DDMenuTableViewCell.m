//
//  DDMenuTableViewCell.m
//  ins
//
//  Created by DaVinci on 2023/8/3.
//

#import "DDMenuTableViewCell.h"

@implementation DDMenuTableViewCell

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
        self.contentView.backgroundColor = [UIColor colorWithHexString:@"#232323"];
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.icon_imageView =[[UIImageView alloc] init];
        [self.contentView addSubview:self.icon_imageView];
        [self.icon_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.contentView);
            make.left.equalTo(self.contentView).offset(21);
            make.size.mas_equalTo(CGSizeMake(25, 25));
        }];
        
        self.title_Label = [[UILabel alloc] init];
        self.title_Label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.title_Label.font = [UIFont fontWithName:@"Poppins-Regular" size:15];
        [self.contentView addSubview:self.title_Label];
        [self.title_Label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.icon_imageView.mas_right).offset(16);
            make.centerY.equalTo(self.contentView);
        }];
        UIView *line= [[UIView alloc] init];
        line.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        [self.contentView addSubview:line];
        [line mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.title_Label);
            make.right.equalTo(self.contentView);
            make.bottom.equalTo(self.contentView);
            make.height.mas_equalTo(1);
        }];
        self.line = line;
    }
    return self;
}
@end
