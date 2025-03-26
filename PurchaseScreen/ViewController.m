#import "ViewController.h"

@interface ViewController () {
    NSArray *_listItems;
}

@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UIStackView *listStackView;
@property (nonatomic, strong) UICollectionView *collectionView;
@property (nonatomic, strong) UIButton *continueButton;
@property (nonatomic, strong) UIStackView *statsStackView;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    _listItems = @[
        @{@"icon": @"star", @"text": @"Lorem ipsum dolor sit."},
        @{@"icon": @"bell.fill", @"text": @"Eiusmod tempor incididunt."},
        @{@"icon": @"cloud.fill", @"text": @"Minim veniam, quis nostrud."},
        @{@"icon": @"gearshape", @"text": @"Irure dolor in reprehenderit."},
        @{@"icon": @"moon.fill", @"text": @"Sint occaecat cupidatat non."},
        @{@"icon": @"heart.fill", @"text": @"Curabitur pretium tincidunt lacus."},
        @{@"icon": @"paperplane.fill", @"text": @"Vivamus vel nulla eget."}
    ];
    
    [self setupView];
}

- (void)setupView {
    self.view.backgroundColor = [UIColor whiteColor];
    
    // Title Label
    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.text = @"Upgrade Your Subscription";
    self.titleLabel.font = [UIFont systemFontOfSize:24 weight:UIFontWeightBold];
    self.titleLabel.textAlignment = NSTextAlignmentLeft;
    self.titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:self.titleLabel];
    
    // Stack View
    self.listStackView = [[UIStackView alloc] init];
    self.listStackView.axis = UILayoutConstraintAxisVertical;
    self.listStackView.spacing = 40;
    self.listStackView.alignment = UIStackViewAlignmentLeading;
    self.listStackView.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:self.listStackView];
    [self.listStackView setContentHuggingPriority:UILayoutPriorityDefaultHigh forAxis:UILayoutConstraintAxisVertical];
    [self.listStackView setContentCompressionResistancePriority:UILayoutPriorityDefaultHigh forAxis:UILayoutConstraintAxisVertical];
    
    // Create Upgrade Items
    [self createUpgradeItems];
    
    // Collection View Layout
    ScalableCollectionViewLayout *layout = [[ScalableCollectionViewLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.minimumInteritemSpacing = 10;
    layout.minimumLineSpacing = 10;
    layout.sectionInset = UIEdgeInsetsMake(0, 16, 0, 16);
    layout.itemSize = CGSizeMake(150, 200);
    
    // Collection View
    self.collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    self.collectionView.backgroundColor = [UIColor clearColor];
    self.collectionView.showsHorizontalScrollIndicator = NO;
    self.collectionView.dataSource = self;
    self.collectionView.delegate = self;
    [self.collectionView registerClass:[PricingPlanCell class] forCellWithReuseIdentifier:PricingPlanCell.identifier];
    self.collectionView.translatesAutoresizingMaskIntoConstraints = NO;
    [self.collectionView setContentHuggingPriority:UILayoutPriorityDefaultLow forAxis:UILayoutConstraintAxisVertical];
    [self.collectionView setContentCompressionResistancePriority:UILayoutPriorityDefaultLow forAxis:UILayoutConstraintAxisVertical];

    // Continue Button
    self.continueButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [self.continueButton setTitle:@"Continue" forState:UIControlStateNormal];
    [self.continueButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    self.continueButton.titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightSemibold];
    self.continueButton.backgroundColor = [UIColor systemBlueColor];
    self.continueButton.layer.cornerRadius = 25;
    self.continueButton.translatesAutoresizingMaskIntoConstraints = NO;
    [self.continueButton addTarget:self action:@selector(continueButtonTapped:) forControlEvents:UIControlEventTouchUpInside];
    
    // Stats Stack View
    self.statsStackView = [[UIStackView alloc] init];
    self.statsStackView.axis = UILayoutConstraintAxisHorizontal;
    self.statsStackView.distribution = UIStackViewDistributionEqualSpacing;
    self.statsStackView.spacing = 20;
    self.statsStackView.translatesAutoresizingMaskIntoConstraints = NO;
    
    UILabel *usersLabel = [[UILabel alloc] init];
    usersLabel.text = @"Thousands of users";
    usersLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightMedium];
    usersLabel.textColor = [UIColor darkGrayColor];
    
    UILabel *ratingLabel = [[UILabel alloc] init];
    ratingLabel.text = @"High ratings in app stores";
    ratingLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightMedium];
    ratingLabel.textColor = [UIColor darkGrayColor];
    
    [self.statsStackView addArrangedSubview:usersLabel];
    [self.statsStackView addArrangedSubview:ratingLabel];
    
    // Add subviews
    [self.view addSubview:self.collectionView];
    [self.view addSubview:self.continueButton];
    [self.view addSubview:self.statsStackView];
    
    // Constraints
    [NSLayoutConstraint activateConstraints:@[
        // Title Label Constraints
        [self.titleLabel.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor constant:20],
        [self.titleLabel.leadingAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.leadingAnchor constant:20],
        [self.titleLabel.trailingAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.trailingAnchor constant:-20],
        
        // Stack View Constraints
        [self.listStackView.topAnchor constraintEqualToAnchor:self.titleLabel.bottomAnchor constant:20],
        [self.listStackView.leadingAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.leadingAnchor constant:20],
        [self.listStackView.trailingAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.trailingAnchor constant:-20],
        
        // Collection View Constraints
        [self.collectionView.topAnchor constraintEqualToAnchor:self.listStackView.bottomAnchor],
        [self.collectionView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.collectionView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.collectionView.bottomAnchor constraintEqualToAnchor:self.continueButton.topAnchor constant:-20],

        // Continue Button Constraints
        [self.continueButton.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:20],
        [self.continueButton.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-20],
        [self.continueButton.bottomAnchor constraintEqualToAnchor:self.statsStackView.topAnchor constant:-20],
        [self.continueButton.heightAnchor constraintEqualToConstant:50],
        
        // Stats Stack View Constraints
        [self.statsStackView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:20],
        [self.statsStackView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-20],
        [self.statsStackView.bottomAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.bottomAnchor constant:-20],
    ]];
}

- (void)createUpgradeItems {
    for (NSDictionary *item in _listItems) {
        UIView *itemView = [self createUpgradeItemViewWithIcon:item[@"icon"] text:item[@"text"]];
        [self.listStackView addArrangedSubview:itemView];
    }
}

- (UIView *)createUpgradeItemViewWithIcon:(NSString *)iconName text:(NSString *)text {
    UIView *containerView = [[UIView alloc] init];
    containerView.translatesAutoresizingMaskIntoConstraints = NO;
    [containerView setContentHuggingPriority:UILayoutPriorityDefaultLow forAxis:UILayoutConstraintAxisVertical];
    [containerView setContentCompressionResistancePriority:UILayoutPriorityDefaultHigh forAxis:UILayoutConstraintAxisVertical];
    [containerView.heightAnchor constraintEqualToConstant:10].active = YES;

    UIImageView *iconImageView = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:iconName]];
    iconImageView.translatesAutoresizingMaskIntoConstraints = NO;
    iconImageView.tintColor = [UIColor systemBlueColor];
    iconImageView.contentMode = UIViewContentModeScaleAspectFit;
    [iconImageView setContentHuggingPriority:UILayoutPriorityDefaultHigh forAxis:UILayoutConstraintAxisVertical];
    [iconImageView setContentCompressionResistancePriority:UILayoutPriorityDefaultHigh forAxis:UILayoutConstraintAxisVertical];

    UILabel *textLabel = [[UILabel alloc] init];
    textLabel.translatesAutoresizingMaskIntoConstraints = NO;
    textLabel.text = text;
    textLabel.font = [UIFont systemFontOfSize:16];
    [textLabel setContentHuggingPriority:UILayoutPriorityDefaultHigh forAxis:UILayoutConstraintAxisVertical];
    [textLabel setContentCompressionResistancePriority:UILayoutPriorityDefaultHigh forAxis:UILayoutConstraintAxisVertical];

    [containerView addSubview:iconImageView];
    [containerView addSubview:textLabel];
  
    [NSLayoutConstraint activateConstraints:@[
        [iconImageView.leadingAnchor constraintEqualToAnchor:containerView.leadingAnchor],
        [iconImageView.centerYAnchor constraintEqualToAnchor:containerView.centerYAnchor],
        [iconImageView.widthAnchor constraintEqualToConstant:24],
        [iconImageView.heightAnchor constraintEqualToConstant:24],
        
        [textLabel.leadingAnchor constraintEqualToAnchor:iconImageView.trailingAnchor constant:12],
        [textLabel.centerYAnchor constraintEqualToAnchor:containerView.centerYAnchor],
        [textLabel.trailingAnchor constraintEqualToAnchor:containerView.trailingAnchor],
    ]];
    
    return containerView;
}

#pragma mark - UICollectionViewDataSource

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return 5; // Example number of items
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    PricingPlanCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:PricingPlanCell.identifier forIndexPath:indexPath];
    cell.backgroundColor = [[UIColor systemBlueColor] colorWithAlphaComponent:0.2];
    cell.layer.cornerRadius = 10;
    return cell;
}

#pragma mark - UICollectionViewDelegateFlowLayout

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath {
    return CGSizeMake(200, 200);
}

- (CGFloat)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout minimumInteritemSpacingForSectionAtIndex:(NSInteger)section {
    return 10;
}

- (UIEdgeInsets)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout insetForSectionAtIndex:(NSInteger)section {
    return UIEdgeInsetsMake(0, 20, 0, 20);
}

#pragma mark - Button Action

- (void)continueButtonTapped:(UIButton *)sender {
    // Handle continue button tap
    NSLog(@"Continue button tapped");
}

@end
