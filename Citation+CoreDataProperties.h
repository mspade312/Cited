//
//  Citation+CoreDataProperties.h
//  Cited
//
//  Created by Michael Spade on 6/30/19.
//  Copyright © 2019 Spade Apps, LLC. All rights reserved.
//
//

#import "Citation+CoreDataClass.h"


NS_ASSUME_NONNULL_BEGIN

@interface Citation (CoreDataProperties)

+ (NSFetchRequest<Citation *> *)fetchRequest;

@property (nullable, nonatomic, copy) NSString *author;
@property (nullable, nonatomic, copy) NSString *date;
@property (nullable, nonatomic, copy) NSString *format;
@property (nullable, nonatomic, copy) NSString *name;
@property (nullable, nonatomic, retain) NSAttributedString *text;
@property (nullable, nonatomic, copy) NSString *type;

@end

NS_ASSUME_NONNULL_END
