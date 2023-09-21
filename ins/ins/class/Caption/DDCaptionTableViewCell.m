//
//  DDCaptionTableViewCell.m
//  ins
//
//  Created by DaVinci on 2023/8/14.
//

#import "DDCaptionTableViewCell.h"

@implementation DDCaptionTableViewCell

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
        
        self.conten_view = [[UIView alloc] init];
        self.conten_view.backgroundColor = [[UIColor  colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        self.conten_view.sui_cornerRadius = 10;
        [self.contentView addSubview:self.conten_view];
        [self.conten_view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.contentView).offset(20);
            make.right.equalTo(self.contentView).offset(-20);
            make.top.equalTo(self.contentView);
            make.bottom.equalTo(self.contentView).offset(-10);
        }];
        self.captioin_copy_imageView = [[UIImageView alloc] init];
        self.captioin_copy_imageView.image = [UIImage imageNamed:@"copy_caption"];
        [self.conten_view addSubview:self.captioin_copy_imageView];
        [self.captioin_copy_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.equalTo(self.conten_view).offset(-16);
            make.centerY.equalTo(self.conten_view);
            make.size.mas_equalTo(CGSizeMake(20, 20));
        }];
        
        
        
        self.title_label = [[UILabel alloc] init];
        self.title_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.title_label.font = [UIFont fontWithName:@"Poppins-Regular" size:12];
        self.title_label.numberOfLines = 0;
        [self.conten_view addSubview:self.title_label];
        [self.title_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.conten_view).offset(16);
            make.right.equalTo(self.captioin_copy_imageView.mas_left).offset(-16);
            make.top.equalTo(self.conten_view).offset(10);
            make.bottom.equalTo(self.conten_view).offset(-10);
        }];
        
    }
    return self;
}
@end
