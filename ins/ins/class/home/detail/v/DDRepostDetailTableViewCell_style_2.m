//
//  DDRepostDetailTableViewCell_style_2.m
//  ins
//
//  Created by DaVinci on 2023/7/31.
//

#import "DDRepostDetailTableViewCell_style_2.h"

@implementation DDRepostDetailTableViewCell_style_2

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
        self.backgroundColor = [UIColor baseViewBackgroundColor];
        self.contentView.backgroundColor = [UIColor baseViewBackgroundColor];
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.describe_imageView = [[UIImageView alloc] init];
        self.describe_imageView.image =[UIImage imageNamed:@"repostDetaill_MoreSettings"];
        [self.contentView addSubview:self.describe_imageView];
        [self.describe_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.contentView);
            make.right.equalTo(self.contentView).offset(-16);
            make.size.mas_equalTo(CGSizeMake(15, 15));
        }];
        self.title_label = [[UILabel alloc] init];
        self.title_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.title_label.font = [UIFont fontWithName:@"Poppins-Medium" size:18];
        self.title_label.text = STRING(@"RepostVideo_Detail_Editandrevisecopywriting");
        self.title_label.adjustsFontSizeToFitWidth = YES;
        [self.contentView addSubview:self.title_label];
        [self.title_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.contentView).offset(12);
            make.left.equalTo(self.contentView).offset(21);
            make.right.equalTo(self.contentView).offset(-36);
        }];
        
        self.content_label = [[UILabel alloc] init];
        self.content_label.textColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.5];
        self.content_label.font = [UIFont fontWithName:@"Poppins-Regular" size:12];
        self.content_label.text = STRING(@"RepostVideo_Detail_clicktoentertomodify");
        self.content_label.numberOfLines = 0;
        [self.contentView addSubview:self.content_label];
        [self.content_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.title_label.mas_bottom).offset(4);
            make.left.equalTo(self.contentView).offset(21);
            make.right.equalTo(self.describe_imageView.mas_left).offset(-26);
        }];
        
       
        
    }
    
    
    return self;
}
@end
