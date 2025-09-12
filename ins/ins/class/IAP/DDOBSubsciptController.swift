//
//  DDOBSubsciptController.swift
//  ins
//
//  Created by 陶博 on 2025/8/26.
//

import UIKit
import FSPagerView
import SnapKit
import UIAdapter
import Then
import RxGesture
import RxSwift
import Toast
import SafariServices
import TBBasicLib

struct DDOBSubsciptModel {
    
    /// 图片名称
    var imageName = ""
    
    /// 标题
    var titleString = ""
    
    /// 内容
    var contentString = ""
}


class DDOBSubsciptController: DDViewController {
    
    let disposeBag = DisposeBag()
    
    /// 返回的btn
    let backBtn = UIButton(type: .custom)
    
    /// 恢复内购的btn
    let restoreBtn = UIButton(type: .custom)
    
    var dataSource: [DDOBSubsciptModel] = [DDOBSubsciptModel]()
    
    let termsBtn = UIButton(type: .custom).then { btn in
        btn.setTitle("Terms of Use".local(), for: .normal)
        btn.titleLabel?.font = .systemFont(ofSize: 10.zoom())
        btn.setTitleColor(UIColor(hex: "#7A7A7A"), for: .normal)
    }
    
    let lineView = UIView().then { view in
        view.backgroundColor = UIColor(hex: "#D9D9D9")?.withAlphaComponent(0.5)
    }
    
    let pricacyBtn = UIButton(type: .custom).then { btn in
        btn.setTitle("Privacy Policy".local(), for: .normal)
        btn.titleLabel?.font = .systemFont(ofSize: 10.zoom())
        btn.setTitleColor(UIColor(hex: "#7A7A7A"), for: .normal)
    }
    
    /// 底部提示的label
    let bottomTipLabel = UILabel()
    
    /// 继续的btn
    let continueBtn = UIButton(type: .custom)
    
    /// 月订阅的view
    let monthView = UIView()
    let monthLeftBtn = UIButton(type: .custom)
    let monthOneLabel = UILabel()
    let monthTwoLabel = UILabel()
    let monthPriceLabel = UILabel()
    var monthBottomString = ""
    
    
    /// 周订阅的view
    let weekView = UIView()
    let weekLeftBtn = UIButton(type: .custom)
    let weekOneLabel = UILabel()
    let weekTwoLabel = UILabel()
    let weekPriceLabel = UILabel()
    let weekTipLabel = UILabel()
    var weekBottomString = ""
    
    /// 选中的view
    var selectView: UIView = UIView() {
        didSet {
            setSelectView()
        }
    }
    
    lazy var bannerView = {
        var banner = FSPagerView()
        banner.delegate = self
        banner.dataSource = self
        banner.isInfinite = true
        banner.automaticSlidingInterval = 4
        banner.register(UINib(nibName: "DDOBPageCell", bundle: nil), forCellWithReuseIdentifier: "DDOBPageCell")
        return banner
    }()
    
    // 懒加载滚动图片浏下标
    lazy var pagerControl:FSPageControl = {
        let pageControl = FSPageControl()
        // 设置下标的个数
        pageControl.numberOfPages = dataSource.count
        // 设置下标位置
        pageControl.contentHorizontalAlignment = .center
        pageControl.itemSpacing = 8
        pageControl.interitemSpacing = 10
        pageControl.setFillColor(.white, for: .selected)
        pageControl.setFillColor(.white.withAlphaComponent(0.4), for: .normal)
        return pageControl
        
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initData()
        commonInit()
        addSubscript()
        getProductPrice()
        
        DDBurialPoint.shared.pageName("insios_paywall_inapp")
        DDBurialPoint.shared.burialPoint("insios_sub", parameters: ["action": "enter_paywall",
                                                                    "source": "inapp"])
    }
    
    func commonInit() {
        
        let bgImageView = UIImageView(image: UIImage(resource: .obBgCommonPay))
        bgImageView.isUserInteractionEnabled = true
        view.addSubview(bgImageView)
        bgImageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        view.addSubview(backBtn)
        backBtn.setImage(UIImage(resource: .obIcPayClose), for: .normal)
        backBtn.snp.makeConstraints { make in
            make.left.equalToSuperview().inset(16.zoom())
            make.top.equalTo(view.safeAreaLayoutGuide)
            make.size.equalTo(CGSize(width: 44.zoom(), height: 44))
        }
        
        view.addSubview(restoreBtn)
        restoreBtn.setTitle("Restore".local(), for: .normal)
        restoreBtn.setTitleColor(UIColor.white.withAlphaComponent(0.4), for: .normal)
        restoreBtn.titleLabel?.font = .systemFont(ofSize: 15.zoom())
        restoreBtn.snp.makeConstraints { make in
            make.right.equalToSuperview().inset(28.zoom())
            make.height.equalTo(44)
            make.top.equalTo(view.safeAreaLayoutGuide)
        }
        
        let topLabel = UILabel()
        topLabel.text = "Unlock All Features".local()
        topLabel.textColor = .white
        topLabel.font = .systemFont(ofSize: 30.zoom(), weight: .semibold)
        topLabel.textAlignment = .center
        view.addSubview(topLabel)
        topLabel.snp.makeConstraints { make in
            make.left.right.equalToSuperview()
            make.top.equalTo(view.safeAreaLayoutGuide).inset(60.zoom())
        }
        
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.distribution = .fillEqually
        stackView.alignment = .fill
        view.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.bottom.equalTo(view.safeAreaLayoutGuide).inset(8.zoom())
            make.left.right.equalToSuperview()
            make.height.equalTo(20.zoom())
        }
        
        stackView.addArrangedSubview(termsBtn)
        stackView.addArrangedSubview(pricacyBtn)
        
        stackView.addSubview(lineView)
        lineView.center = CGPoint(x: KWidth/2, y: 10.zoom())
        lineView.bounds = CGRect(x: 0, y: 0, width: 1, height: 8)
        
        view.addSubview(bottomTipLabel)
        bottomTipLabel.font = .systemFont(ofSize: 11.zoom())
        bottomTipLabel.textColor = .white
        bottomTipLabel.numberOfLines = 0
        bottomTipLabel.textAlignment = .center
        
        bottomTipLabel.snp.makeConstraints { make in
            make.left.right.equalToSuperview().inset(24.zoom())
            make.bottom.equalTo(stackView.snp.top).inset(-8.zoom())
            make.height.greaterThanOrEqualTo(34.zoom())
        }
        
        view.addSubview(continueBtn)
        continueBtn.addCornerRadius(16)
        continueBtn.setTitle("Continue".local(), for: .normal)
        continueBtn.titleLabel?.font = .systemFont(ofSize: 15.zoom(), weight: .semibold)
        continueBtn.backgroundColor = UIColor(hex: "#0A84FF")
        continueBtn.isSelected = false
        continueBtn.snp.makeConstraints { make in
            make.left.right.equalToSuperview().inset(24.zoom())
            make.bottom.equalTo(bottomTipLabel.snp.top).inset(-17.zoom())
            make.height.equalTo(54.zoom())
        }
        
        view.addSubview(monthView)
        monthView.addCornerRadius(14)
        monthView.backgroundColor = .clear
        monthView.layer.borderColor = UIColor.white.cgColor
        monthView.layer.borderWidth = 1.2
        monthView.snp.makeConstraints { make in
            make.left.right.equalToSuperview().inset(24.zoom())
            make.height.equalTo(58.zoom())
            make.bottom.equalTo(continueBtn.snp.top).inset(-10.zoom())
        }
        monthView.addSubview(monthLeftBtn)
        monthLeftBtn.setImage(UIImage(resource: .obIcPayCardUnselected), for: .normal)
        monthLeftBtn.setImage(UIImage(resource: .obIcPayCardSelected), for: .selected)
        monthLeftBtn.snp.makeConstraints { make in
            make.left.equalToSuperview().inset(16.zoom())
            make.size.equalTo(CGSize(width: 18.zoom(), height: 18.zoom()))
            make.centerY.equalToSuperview()
        }
        
        monthView.addSubview(monthPriceLabel)
        monthPriceLabel.textColor = .white
        monthPriceLabel.font = .systemFont(ofSize: 15.zoom(), weight: .semibold)
        monthPriceLabel.textAlignment = .right
        monthPriceLabel.snp.makeConstraints { make in
            make.right.equalToSuperview().inset(16.zoom())
            make.centerY.equalToSuperview()
            make.width.greaterThanOrEqualTo(48.zoom())
        }
        
        monthView.addSubview(monthOneLabel)
        monthOneLabel.text = "Monthly Access".local()
        monthOneLabel.font = .systemFont(ofSize: 14.zoom(), weight: .semibold)
        monthOneLabel.textColor = .white
        monthOneLabel.snp.makeConstraints { make in
            make.left.equalTo(monthLeftBtn.snp.right).inset(-15.zoom())
            make.right.equalTo(monthPriceLabel.snp.left)
            make.top.equalToSuperview().inset(10.zoom())
            make.height.equalTo(21.zoom())
        }
        
        monthView.addSubview(monthTwoLabel)
        monthTwoLabel.text = "Unlimited time".local()
        monthTwoLabel.font = .systemFont(ofSize: 11.zoom())
        monthTwoLabel.textColor = .white
        monthTwoLabel.snp.makeConstraints { make in
            make.left.equalTo(monthLeftBtn.snp.right).inset(-15.zoom())
            make.right.equalTo(monthPriceLabel.snp.left)
            make.bottom.equalToSuperview().inset(10.zoom())
            make.height.equalTo(17.zoom())
        }
        
        view.addSubview(weekView)
        weekView.backgroundColor = .clear
        weekView.addCornerRadius(14)
        weekView.layer.borderColor = UIColor.white.cgColor
        weekView.layer.borderWidth = 1.2
        weekView.snp.makeConstraints { make in
            make.left.right.equalToSuperview().inset(24.zoom())
            make.height.equalTo(58.zoom())
            make.bottom.equalTo(monthView.snp.top).inset(-10.zoom())
        }
        
        
        weekTipLabel.textAlignment = .center
        weekTipLabel.text = "Most popular".local()
        weekTipLabel.backgroundColor = UIColor(hex: "#FFDB00")
        weekTipLabel.textColor = UIColor.black
        weekTipLabel.font = .systemFont(ofSize: 9.zoom(), weight: .bold)
        weekTipLabel.addCornerRadius(5)
        view.addSubview(weekTipLabel)
        weekTipLabel.snp.makeConstraints { make in
            make.top.equalTo(weekView.snp.top).inset(-9.zoom())
            make.right.equalToSuperview().inset(38.zoom())
            make.height.equalTo(18.zoom())
            make.width.equalTo(72.zoom())
        }
        
        weekView.addSubview(weekLeftBtn)
        weekLeftBtn.setImage(UIImage(resource: .obIcPayCardUnselected), for: .normal)
        weekLeftBtn.setImage(UIImage(resource: .obIcPayCardSelected), for: .selected)
        weekLeftBtn.snp.makeConstraints { make in
            make.left.equalToSuperview().inset(16.zoom())
            make.size.equalTo(CGSize(width: 18.zoom(), height: 18.zoom()))
            make.centerY.equalToSuperview()
        }
        
        weekView.addSubview(weekPriceLabel)
        weekPriceLabel.textColor = .white
        weekPriceLabel.font = .systemFont(ofSize: 15.zoom(), weight: .semibold)
        weekPriceLabel.textAlignment = .right
        weekPriceLabel.snp.makeConstraints { make in
            make.right.equalToSuperview().inset(16.zoom())
            make.centerY.equalToSuperview()
            make.width.greaterThanOrEqualTo(48.zoom())
        }
        
        weekView.addSubview(weekOneLabel)
        weekOneLabel.text = "3-Day Free Trial".local()
        weekOneLabel.font = .systemFont(ofSize: 14.zoom(), weight: .semibold)
        weekOneLabel.textColor = .white
        weekOneLabel.snp.makeConstraints { make in
            make.left.equalTo(weekLeftBtn.snp.right).inset(-15.zoom())
            make.right.equalTo(weekPriceLabel.snp.left)
            make.top.equalToSuperview().inset(10.zoom())
            make.height.equalTo(21.zoom())
        }
        
        weekView.addSubview(weekTwoLabel)
        weekTwoLabel.font = .systemFont(ofSize: 11.zoom())
        weekTwoLabel.textColor = .white
        weekTwoLabel.snp.makeConstraints { make in
            make.left.equalTo(weekLeftBtn.snp.right).inset(-15.zoom())
            make.right.equalTo(weekPriceLabel.snp.left)
            make.bottom.equalToSuperview().inset(10.zoom())
            make.height.equalTo(17.zoom())
        }
        
        view.addSubview(bannerView)
        bannerView.snp.makeConstraints { make in
            make.top.equalTo(topLabel.snp.bottom)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(weekView.snp.top)
        }
        
        
        
        view.addSubview(pagerControl)
        if UIScreen.main.bounds.width > 375 {
            pagerControl.snp.makeConstraints { make in
                make.left.right.equalToSuperview()
                make.bottom.equalTo(weekView.snp.top).inset(-87.zoom())
                make.height.equalTo(8)
            }
        } else {
            pagerControl.snp.makeConstraints { make in
                make.left.right.equalToSuperview()
                make.top.equalTo(bannerView.snp.bottom).inset(25.zoom())
                make.height.equalTo(8)
            }
        }
        
        
        selectView = monthView
        
    }
    
    func initData() {
        dataSource = [
            DDOBSubsciptModel(imageName: "image_pro_1", titleString: "Profile Visitors".local(), contentString: "Find out who visited your profile".local()),
            DDOBSubsciptModel(imageName: "image_pro_2", titleString: "Mass Unfollow".local(), contentString: "Quickly unfollow users that don’t follow you back".local()),
            DDOBSubsciptModel(imageName: "image_pro_3", titleString: "Watch Stories Secretly".local(), contentString: "Don’t get caught anymore".local()),
            DDOBSubsciptModel(imageName: "image_pro_4", titleString: "Engagement Insights".local(), contentString: "See your best and worst followers".local()),
            DDOBSubsciptModel(imageName: "image_pro_5", titleString: "Analysis charts".local(), contentString: "Visualize how your audience is changing".local()),
            DDOBSubsciptModel(imageName: "image_pro_6", titleString: "Posts and Stories Analysis".local(), contentString: "Analyze and improve your content with us".local()),
            DDOBSubsciptModel(imageName: "image_pro_7", titleString: "See Who Blocked You".local(), contentString: "Find out who don’t want to interact with you".local()),
            DDOBSubsciptModel(imageName: "image_pro_8", titleString: "No Ads".local(), contentString: "Enjoy the app without ads.".local()),
        ]
    }
    
    func addSubscript() {
        // 点击月订阅
        monthView.rx
            .tapGesture()
            .when(.recognized)
            .withUnretained(self)
            .subscribe { owner, _ in
                owner.selectView = owner.monthView
                owner.startBuy()
            }.disposed(by: disposeBag)
        
        // 点击周订阅
        weekView.rx
            .tapGesture()
            .when(.recognized)
            .withUnretained(self)
            .subscribe { owner, tap in
                owner.selectView = owner.weekView
                owner.startBuy()
            }.disposed(by: disposeBag)
        
        backBtn.rx
            .tap
            .withUnretained(self)
            .subscribe { owner, _ in
                owner.dismiss()
            }.disposed(by: disposeBag)
        // 恢复订阅
        restoreBtn.rx
            .tap
            .withUnretained(self)
            .subscribe { owner, _ in
                owner.restore()
            }.disposed(by: disposeBag)
        // 开始内购
        continueBtn.rx
            .tap
            .withUnretained(self)
            .subscribe { owner, _ in
                owner.startBuy()
            }.disposed(by: disposeBag)
        
        termsBtn.rx
            .tap
            .withUnretained(self)
            .subscribe { owner, _ in
                let url = URL(string: "https://www.seamobitech.com/about/repost_tos.html")
                let safariViewController = SFSafariViewController(url: url!)
                owner.present(safariViewController, animated: true)
            }.disposed(by: disposeBag)
        
        pricacyBtn.rx
            .tap
            .withUnretained(self)
            .subscribe { owner, _ in
                let url = URL(string: "https://www.seamobitech.com/about/repost_privacy.html")
                let safariViewController = SFSafariViewController(url: url!)
                owner.present(safariViewController, animated: true)
            }.disposed(by: disposeBag)
    }
    
    func setSelectView() {
        if selectView == monthView {
            monthView.layer.borderColor = UIColor.white.cgColor
            monthView.layer.borderWidth = 1.2
            monthLeftBtn.isSelected = true
            
            weekView.layer.borderColor = UIColor.clear.cgColor
            weekView.layer.borderWidth = 0
            weekLeftBtn.isSelected = false
            
            weekTipLabel.isHidden = true
            
            bottomTipLabel.text = monthBottomString
            continueBtn.isSelected = true
            
            continueBtn.setTitle("Continue".local(), for: .normal)
        } else {
            monthView.layer.borderColor = UIColor.clear.cgColor
            monthView.layer.borderWidth = 0
            monthLeftBtn.isSelected = false
            
            weekView.layer.borderColor = UIColor.white.cgColor
            weekView.layer.borderWidth = 1.2
            weekLeftBtn.isSelected = true
            
            weekTipLabel.isHidden = false
            
            bottomTipLabel.text = weekBottomString
            continueBtn.isSelected = false
            
            continueBtn.setTitle("Start free trial".local(), for: .normal)
        }
    }
    
    /// 获取产品价格
    func getProductPrice() {
        view.makeToastActivity(.center)
        
        DDIAPTool.shareInstance().requestProduct()
        DDIAPTool.shareInstance().productsRequest = {
            
            let products = DDIAPTool.shareInstance().products
            for product in products {
                DispatchQueue.main.async { [weak self] in
                    guard let self = self else { return }
                    self.view.hideToastActivity()
                    let localePrice = DYFStore.default().localizedPrice(of: product)
                    if product.productIdentifier == weekly4_99 {
                        // 周
                        weekPriceLabel.text = localePrice
                        weekTwoLabel.text = "then".local() + "\(localePrice ?? "")" + "/" + "week".local()
                        weekBottomString = "Billed".local() + "\(localePrice ?? "")" + "/" + "week".local() + "," + "free trial for 3 days. Request a refund if you're not 100% satisfied.".local()
                        bottomTipLabel.text = weekBottomString
                    } else if product.productIdentifier == monthly7_99 {
                        // 月
                        monthPriceLabel.text = localePrice
                        monthBottomString = "Get full access for only".local() + "\(localePrice ?? "")" + "/" + "month".local() + "." + "Cancel anytime.".local()
                    }
                }
            }
        }
    }
    
    /// 恢复订阅
    func restore() {
        view.makeToastActivity(.center)
        XYStore.default().restoreTransactions { transactions in
            DDIAPTool.shareInstance().checkPurchaseStatus()
            DispatchQueue.main.asyncAfter(deadline: .now()+2) {
                DispatchQueue.main.async {  [weak self] in
                    guard let self = self else { return }
                    self.view.hideToastActivity()
                    if DDVipTool.isVip {
                        NotificationCenter.default.post(name: NSNotification.Name(rawValue: kUserIapSuccess), object: nil)
                        self.dismiss()
                    }
                }
            }
        } failure: { [weak self] _ in
            self?.view.hideToastActivity()
        }
    }
    
    /// 开始内购
    func startBuy() {
        var productId = ""
        if selectView == monthView {
            productId = monthly7_99
        } else {
            productId = weekly4_99
        }
        
        DDBurialPoint.shared.burialPoint("insios_sub", parameters: ["action": "click_sub",
                                                                    "source": "inapp",
                                                                    "type": selectView == monthView ? "month" : "week",
                                                                    "product_id": productId])
        
        view.makeToastActivity(.center)
        XYStore.default().addPayment(productId) { [weak self] transaction in
            guard let self = self else { return }
            DDBurialPoint.shared.burialPoint("insios_sub", parameters: ["action": "sub_success",
                                                                        "source": "inapp",
                                                                        "type": selectView == monthView ? "month" : "week",
                                                                        "product_id": productId])
            DDIAPTool.shareInstance().checkPurchaseStatus()
            DispatchQueue.main.asyncAfter(deadline: .now()+2) {
                DispatchQueue.main.async {
                    self.view.hideToastActivity()
                    if DDVipTool.isVip {
                        SKPaymentQueue.default().finishTransaction(transaction!)
                        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "USER_IAP_Success"), object: nil)
                        self.dismiss()
                    }
                }
            }
        } failure: { [weak self] transaction, error in
            self?.view.hideToastActivity()
        }
        
    }
}


extension DDOBSubsciptController: FSPagerViewDelegate, FSPagerViewDataSource {
    func numberOfItems(in pagerView: FSPagerView) -> Int {
        return dataSource.count
    }
    func pagerView(_ pagerView: FSPagerView, cellForItemAt index: Int) -> FSPagerViewCell {
        let model = dataSource[index]
        let cell = pagerView.dequeueReusableCell(withReuseIdentifier: "DDOBPageCell", at: index) as? DDOBPageCell
        cell?.mainImageView.image = UIImage(named: model.imageName)
        cell?.titleLb.text = model.titleString
        cell?.contentLb.text = model.contentString
        return cell ?? FSPagerViewCell()
    }
    func pagerView(_ pagerView: FSPagerView, willDisplay cell: FSPagerViewCell, forItemAt index: Int) {
        pagerControl.currentPage = index
    }
}



