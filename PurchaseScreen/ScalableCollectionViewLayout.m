#import "ScalableCollectionViewLayout.h"

@implementation ScalableCollectionViewLayout

- (instancetype)init {
    self = [super init];
    if (self) {
        _activeDistance = 200.0;
        _zoomFactor = 0.2;
    }
    return self;
}

- (void)prepareLayout {
    [super prepareLayout];
    UICollectionView *collectionView = self.collectionView;
    
    // Center of the collection view
    CGFloat centerX = CGRectGetMidX(collectionView.bounds);
    
    // Iterate through all items to apply transforms
    for (UICollectionViewCell *cell in collectionView.visibleCells) {
        CGFloat offsetX = fabs(cell.center.x - centerX);
        
        // Calculate scale based on distance from center
        CGFloat normalizedOffset = offsetX / self.activeDistance;
        CGFloat scale = 1.0 - fmin(normalizedOffset, 1.0) * self.zoomFactor;
        
        [UIView animateWithDuration:0.2 animations:^{
            cell.transform = CGAffineTransformMakeScale(scale, scale);
        }];
    }
}

- (BOOL)shouldInvalidateLayoutForBoundsChange:(CGRect)newBounds {
    // Ensure layout updates as user scrolls
    return YES;
}

@end
