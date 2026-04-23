//
//  MyPageViewController.swift
//  Movie List
//
//  Created by Moaz on 21/04/2026.
//

import UIKit

class MyPageViewController: UIPageViewController , UIPageViewControllerDelegate , UIPageViewControllerDataSource{

    var onboaringScreen = [UIViewController]()
    var pageControll = UIPageControl()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let firstOnBoardingView = self.storyboard?.instantiateViewController(withIdentifier: "v1")
        let secondOnBoardingView = self.storyboard?.instantiateViewController(withIdentifier: "v2")
        
        onboaringScreen.append(firstOnBoardingView!)
        onboaringScreen.append(secondOnBoardingView!)
        
        
        delegate = self
        dataSource = self
        
        if let firstOnBoardingView = onboaringScreen.first {
            setViewControllers([firstOnBoardingView], direction: .forward, animated: true)
        }
        
        
        // setup indicator
        addPageControll()
        
    }
    
    func addPageControll() {
        pageControll = UIPageControl(frame: CGRect(
            x: 0,
            y: (UIScreen.main.bounds.maxY / 2) + 100,
            width: UIScreen.main.bounds.width,
            height: 40
        ))
        
        pageControll.numberOfPages = onboaringScreen.count
        pageControll.currentPage = 0
        pageControll.currentPageIndicatorTintColor = .cyan
        pageControll.pageIndicatorTintColor = .gray
        
        view.addSubview(pageControll)
    }
    
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
        guard let currentIndex = onboaringScreen.firstIndex(of: viewController) else {return nil}
        
        let previousIndex = currentIndex - 1
        
        guard previousIndex >= 0 else {return nil}
        
        return onboaringScreen[previousIndex]
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        guard let currentIndex = onboaringScreen.firstIndex(of: viewController) else {return nil}
        
        let nextIndex = currentIndex + 1
        
        guard nextIndex < onboaringScreen.count else {return nil}
        
        return onboaringScreen[nextIndex]
    }
    

    func pageViewController(_ pageViewController: UIPageViewController, didFinishAnimating finished: Bool, previousViewControllers: [UIViewController], transitionCompleted completed: Bool) {
        let pageConetentViewController = pageViewController.viewControllers![0]
        
        self.pageControll.currentPage = onboaringScreen.firstIndex(of: pageConetentViewController)!
    }

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
