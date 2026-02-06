//
//  ViewController.m
//  TestDescription
//
//  Created by Mikhail Pashnyov on 25.10.2019.
//  Copyright © 2019 Mikhail Pashnyov. All rights reserved.
//

#import "ViewController.h"
#import <TestLibical/ical.h>
#import "TestDescription-Swift.h"

@interface ViewController ()
@property UITextView *textView;
@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.textView = [[UITextView alloc] initWithFrame:self.view.bounds textContainer:nil];
    [self.view addSubview:self.textView];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    self.textView.frame = UIEdgeInsetsInsetRect(self.view.bounds, self.view.safeAreaInsets);
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];

    DescriptionFormatter *maker = [[DescriptionFormatter alloc] init];
    self.textView.text = [maker descriptionOf:@"FREQ=WEEKLY;INTERVAL=1;BYDAY=MO,SU;"];
}

@end
