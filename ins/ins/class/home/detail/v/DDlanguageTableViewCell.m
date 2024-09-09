//
//  DDlanguageTableViewCell.m
//  ins
//
//  Created by DaVinci on 2023/8/22.
//

#import "DDlanguageTableViewCell.h"

@implementation DDlanguageTableViewCell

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
        self.contentView.backgroundColor = [UIColor baseViewBackgroundColor];
        self.backgroundColor = [UIColor baseViewBackgroundColor];
        self.content_view = [[UIView alloc] init];
        self.content_view.backgroundColor = [UIColor colorWithHexString:@"#131313"];
        self.content_view.sui_cornerRadius = 10;
        [self.contentView addSubview:self.content_view];
        [self.content_view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.contentView);
            make.left.equalTo(self.contentView).offset(20);
            make.right.equalTo(self.contentView).offset(-20);
            make.height.equalTo(@64);
        }];
        self.icon_imageView = [[UIImageView alloc] init];
        [self.content_view addSubview:self.icon_imageView];
        [self.icon_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.content_view);
            make.left.equalTo(self.content_view).offset(14);
            make.size.mas_equalTo(CGSizeMake(32, 32));
        }];
        self.title_label = [[UILabel alloc] init];
        self.title_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.title_label.font = [UIFont fontWithName:@"Poppins-Regular" size:19];
        [self.content_view addSubview:self.title_label];
        [self.title_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.content_view);
            make.left.equalTo(self.icon_imageView.mas_right).offset(15);
        }];
        
        self.arrow_imageView = [[UIImageView alloc] init];
        self.arrow_imageView.image = [UIImage imageNamed:@"language_arrow"];
        self.arrow_imageView.hidden = YES;
        [self.content_view addSubview:self.arrow_imageView];
        [self.arrow_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.content_view);
            make.right.equalTo(self.content_view).offset(-18);
            make.size.mas_equalTo(CGSizeMake(30, 30));
        }];
    }
    
    
    return self;
}
@end
