#import <UIKit/UIKit.h>

@interface PricingPlanCell : UICollectionViewCell

@property (class, nonatomic, readonly) NSString *identifier;

- (void)configureWithTitle:(NSString *)title 
                   subtitle:(NSString *)subtitle 
                      price:(NSString *)price 
                     detail:(NSString *)detail;

@end
