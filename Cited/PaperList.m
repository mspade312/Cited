//
//  PaperList.m
//  Cited
//
//  Created by Michael Spade on 6/30/19.
//  Copyright © 2019 Spade Apps, LLC. All rights reserved.
//

#import "PaperList.h"
#import "CustomBackground.h"
#import "TemplateCell.h"
#import "AppDelegate.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface PaperList ()<GADBannerViewDelegate>
@property(nonatomic, strong) IBOutlet DFPBannerView *bannerView;
@end

@implementation PaperList

@synthesize fetchedResultsController = __fetchedResultsController;
@synthesize managedObjectContext = __managedObjectContext;
@synthesize selectedNote;

-(void)viewDidLoad
{
    self.tableView.backgroundView = [[CustomBackground alloc] init];
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
    {
        self.tableView.rowHeight = 66.0;
    }
    else
    {
        self.tableView.rowHeight = 66.0;
    }
    self.tableView.separatorColor = [UIColor clearColor];
    [[UITableViewCell appearance] setBackgroundColor:[UIColor clearColor]];
    
    self.bannerView.adUnitID = @"ca-app-pub-2206256185891076/3163118545";
    self.bannerView.rootViewController = self;
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"2bd33bdbd700f089bdb3634aa1bed0f1" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"392ec377febe7bf0eaced69593a2fa3f" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"e0eaa99e9de9a10591e282378033144a" ];
    [self.bannerView loadRequest:[DFPRequest request]];
    self.bannerView.delegate = self;    
}

-(void)viewWillDisappear:(BOOL)animated
{
    self.bannerView.hidden = YES;
}


- (void)adViewDidReceiveAd:(GADBannerView *)bannerView
{
    self.bannerView.hidden = NO;
}

- (void)adView:(GADBannerView *)adView didFailToReceiveAdWithError:(GADRequestError *)error
{
    NSLog(@"adView:didFailToReceiveAdWithError: %@", error.localizedDescription);
    self.bannerView.hidden = YES;
}

-(void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    [self setupFetchedResultsController];
    [self.navigationController setNavigationBarHidden:NO];
    
    if([[NSUserDefaults standardUserDefaults] boolForKey:@"SpadeApps.Cited.RemoveAds"])
    {
        self.bannerView.hidden = YES;
    }
    else
    {
        self.bannerView.hidden = NO;
    }
}

- (void)setupFetchedResultsController
{
    NSString *entityName = @"Citation";
    NSFetchRequest *request = [NSFetchRequest fetchRequestWithEntityName:entityName];
    NSString *predicateString1;
    NSPredicate *predicate1;
    
    predicateString1 = @"Paper";
    predicate1 = [NSPredicate predicateWithFormat:@"type == %@", predicateString1];
    
    request.predicate = predicate1;
    
    request.sortDescriptors = [NSArray arrayWithObject:[NSSortDescriptor sortDescriptorWithKey:@"date"          ascending:YES selector:@selector(localizedCaseInsensitiveCompare:)]];
    
    
    AppDelegate* appDelegate = [AppDelegate sharedAppDelegate];
    NSManagedObjectContext* context = appDelegate.managedObjectContext;
    
    self.fetchedResultsController = [[NSFetchedResultsController alloc] initWithFetchRequest:request
                                                                        managedObjectContext:context sectionNameKeyPath:nil cacheName:nil];
    [self performFetch];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *CellIdentifier = @"Note Cell";
    TemplateCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) {
        cell = [[TemplateCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:CellIdentifier];
    }
    Citation *note = [self.fetchedResultsController objectAtIndexPath:indexPath];
    cell.nameLabel.text = note.name;
    cell.dateLabel.text = note.date;
    cell.templateCellView.layer.cornerRadius = 2;
    cell.templateCellView.layer.masksToBounds = NO;
    cell.templateCellView.layer.shadowOffset = CGSizeMake(1, 2);
    cell.templateCellView.layer.shadowColor = [UIColor blackColor].CGColor;
    cell.templateCellView.layer.shadowOpacity = 0.2;
    cell.templateCellView.layer.shadowRadius = 5;
    
    cell.accessoryType = UITableViewCellAccessoryNone;
    
    return cell;
}

- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
    if (editingStyle == UITableViewCellEditingStyleDelete) {
        [self.tableView beginUpdates];
        Citation *notesToDelete = [self.fetchedResultsController objectAtIndexPath:indexPath];
        
        AppDelegate* appDelegate = [AppDelegate sharedAppDelegate];
        NSManagedObjectContext* context = appDelegate.managedObjectContext;
        
        [context deleteObject:notesToDelete];
        [context save:nil];
        [self.tableView deleteRowsAtIndexPaths:[NSArray arrayWithObject:indexPath] withRowAnimation:UITableViewRowAnimationFade];
        [self performFetch];
        [self.tableView endUpdates];
    }
}



- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
{
    if ([segue.identifier isEqualToString:@"Add Paper"])
    {
        AddPaper *addNotesController = segue.destinationViewController;
        AppDelegate* appDelegate = [AppDelegate sharedAppDelegate];
        NSManagedObjectContext* context = appDelegate.managedObjectContext;
        addNotesController.managedObjectContext = context;
    }
    else if ([segue.identifier isEqualToString:@"Edit Paper"])
    {
        MultiCiteList *reviewNotesController = segue.destinationViewController;
        AppDelegate* appDelegate = [AppDelegate sharedAppDelegate];
        NSManagedObjectContext* context = appDelegate.managedObjectContext;
        
        reviewNotesController.managedObjectContext = context;
        NSIndexPath *indexPath = [self.tableView indexPathForSelectedRow];
        self.selectedNote = [self.fetchedResultsController objectAtIndexPath:indexPath];
        reviewNotesController.selectedName = self.selectedNote;
    }
    else {
        NSLog(@"Unidentified Segue Attempted!");
    }
}


@end
