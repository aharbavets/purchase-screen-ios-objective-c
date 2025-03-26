#import "PricingPlanCell.h"

@interface PricingPlanCell ()

@property (nonatomic, strong) UIView *containerView;
@property (nonatomic, strong) UIStackView *labelStackView;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *subtitleLabel;
@property (nonatomic, strong) UILabel *priceLabel;
@property (nonatomic, strong) UILabel *detailLabel;

@end

@implementation PricingPlanCell

+ (NSString *)identifier {
    return @"PricingPlanCell";
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self setupViews];
    }
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
        [self setupViews];
    }
    return self;
}

- (void)setupViews {
    // Container View
    self.containerView = [[UIView alloc] init];
    self.containerView.backgroundColor = [UIColor systemBackgroundColor];
    self.containerView.layer.cornerRadius = 12;
    self.containerView.layer.shadowColor = [UIColor blackColor].CGColor;
    self.containerView.layer.shadowOffset = CGSizeMake(0, 2);
    self.containerView.layer.shadowRadius = 4;
    self.containerView.layer.shadowOpacity = 0.1;
    self.containerView.layer.masksToBounds = NO;
    [self.contentView addSubview:self.containerView];
    
    // Label Stack View
    self.labelStackView = [[UIStackView alloc] init];
    self.labelStackView.axis = UILayoutConstraintAxisVertical;
    self.labelStackView.alignment = UIStackViewAlignmentCenter;
    self.labelStackView.distribution = UIStackViewDistributionEqualSpacing;
    self.labelStackView.spacing = 4;
    [self.containerView addSubview:self.labelStackView];
    
    // Labels
    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.text = @"Basic";
    self.titleLabel.font = [UIFont systemFontOfSize:18 weight:UIFontWeightSemibold];
    self.titleLabel.textAlignment = NSTextAlignmentCenter;
    
    self.subtitleLabel = [[UILabel alloc] init];
    self.subtitleLabel.text = @"All Platforms";
    self.subtitleLabel.font = [UIFont systemFontOfSize:14 weight:UIFontWeightRegular];
    self.subtitleLabel.textColor = [UIColor secondaryLabelColor];
    self.subtitleLabel.textAlignment = NSTextAlignmentCenter;
    
    self.priceLabel = [[UILabel alloc] init];
    self.priceLabel.text = @"$4";
    self.priceLabel.font = [UIFont systemFontOfSize:24 weight:UIFontWeightBold];
    self.priceLabel.textAlignment = NSTextAlignmentCenter;
    
    self.detailLabel = [[UILabel alloc] init];
    self.detailLabel.text = @"$4.00/month";
    self.detailLabel.font = [UIFont systemFontOfSize:14 weight:UIFontWeightRegular];
    self.detailLabel.textColor = [UIColor secondaryLabelColor];
    self.detailLabel.textAlignment = NSTextAlignmentCenter;
    
    [self.labelStackView addArrangedSubview:self.titleLabel];
    [self.labelStackView addArrangedSubview:self.subtitleLabel];
    [self.labelStackView addArrangedSubview:self.priceLabel];
    [self.labelStackView addArrangedSubview:self.detailLabel];
    
    // Auto Layout Setup
    self.containerView.translatesAutoresizingMaskIntoConstraints = NO;
    self.labelStackView.translatesAutoresizingMaskIntoConstraints = NO;
    
    [NSLayoutConstraint activateConstraints:@[
        // Container View Constraints
        [self.containerView.topAnchor constraintEqualToAnchor:self.contentView.topAnchor],
        [self.containerView.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor],
        [self.containerView.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor],
        [self.containerView.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor],
        
        // Stack View Constraints
        [self.labelStackView.topAnchor constraintEqualToAnchor:self.containerView.topAnchor constant:16],
        [self.labelStackView.leadingAnchor constraintEqualToAnchor:self.containerView.leadingAnchor constant:16],
        [self.labelStackView.trailingAnchor constraintEqualToAnchor:self.containerView.trailingAnchor constant:-16],
        [self.labelStackView.bottomAnchor constraintEqualToAnchor:self.containerView.bottomAnchor constant:-16]
    ]];
}

- (void)configureWithTitle:(NSString *)title 
                   subtitle:(NSString *)subtitle 
                      price:(NSString *)price 
                     detail:(NSString *)detail {
    self.titleLabel.text = title;
    self.subtitleLabel.text = subtitle;
    self.priceLabel.text = price;
    self.detailLabel.text = detail;
}

@end
