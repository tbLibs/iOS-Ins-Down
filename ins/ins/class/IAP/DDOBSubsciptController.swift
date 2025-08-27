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
        btn.setTitle("Terms of Use", for: .normal)
        btn.titleLabel?.font = .systemFont(ofSize: 10.zoom())
        btn.setTitleColor(UIColor(hex: "#7A7A7A"), for: .normal)
    }
    
    let lineView = UIView().then { view in
        view.backgroundColor = UIColor(hex: "#D9D9D9")?.withAlphaComponent(0.5)
    }
    
    let pricacyBtn = UIButton(type: .custom).then { btn in
        btn.setTitle("Privacy Policy", for: .normal)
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
    
    /// 周订阅的view
    let weekView = UIView()
    let weekLeftBtn = UIButton(type: .custom)
    let weekOneLabel = UILabel()
    let weekTwoLabel = UILabel()
    let weekPriceLabel = UILabel()
    let weekTipLabel = UILabel()
    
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
        banner.register(UINib(nibName: "DDOBPageCell", bundle: nil), forCellWithReuseIdentifier: "DDOBPageCell")
        return banner
    }()
//    
//    // 懒加载滚动图片浏下标
//    lazy var pagerControl:FSPageControl = {
//        let pageControl = FSPageControl()
//        // 设置下标的个数
//        pageControl.numberOfPages = 5
//        // 设置下标位置
//        pageControl.contentHorizontalAlignment = .center
//        pageControl.itemSpacing = 15
//        pageControl.setImage(UIImage(named: "guide_page_normal"), for: .normal)
//        pageControl.setImage(UIImage(named: "guide_page_select"), for: .selected)
//        return pageControl
//        
//    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        commonInit()
        addSubscript()
        initData()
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
        restoreBtn.setTitle("Restore", for: .normal)
        restoreBtn.setTitleColor(UIColor.white.withAlphaComponent(0.4), for: .normal)
        restoreBtn.titleLabel?.font = .systemFont(ofSize: 15.zoom())
        restoreBtn.snp.makeConstraints { make in
            make.right.equalToSuperview().inset(28.zoom())
            make.height.equalTo(44)
            make.top.equalTo(view.safeAreaLayoutGuide)
        }
        
        let topLabel = UILabel()
        topLabel.text = "Unlock All Features"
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
        bottomTipLabel.text = "Billed $4.99/week, free trial for 3 days. Request a refund if you're not 100% satisfied."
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
        continueBtn.setTitle("Start free trial", for: .normal)
        continueBtn.setTitle("Continue", for: .selected)
        continueBtn.setTitleColor(.white, for: .normal)
        continueBtn.setTitleColor(.white, for: .selected)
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
        monthPriceLabel.text = "$7.99"
        monthPriceLabel.textColor = .white
        monthPriceLabel.font = .systemFont(ofSize: 15.zoom(), weight: .semibold)
        monthPriceLabel.textAlignment = .right
        monthPriceLabel.snp.makeConstraints { make in
            make.right.equalToSuperview().inset(16.zoom())
            make.centerY.equalToSuperview()
            make.width.greaterThanOrEqualTo(48.zoom())
        }
        
        monthView.addSubview(monthOneLabel)
        monthOneLabel.text = "Monthly Access"
        monthOneLabel.font = .systemFont(ofSize: 14.zoom(), weight: .semibold)
        monthOneLabel.textColor = .white
        monthOneLabel.snp.makeConstraints { make in
            make.left.equalTo(monthLeftBtn.snp.right).inset(-15.zoom())
            make.right.equalTo(monthPriceLabel.snp.left)
            make.top.equalToSuperview().inset(10.zoom())
            make.height.equalTo(21.zoom())
        }
        
        monthView.addSubview(monthTwoLabel)
        monthTwoLabel.text = "Unlimited time"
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
        weekTipLabel.text = "Most popular"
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
        weekPriceLabel.text = "$4.99"
        weekPriceLabel.textColor = .white
        weekPriceLabel.font = .systemFont(ofSize: 15.zoom(), weight: .semibold)
        weekPriceLabel.textAlignment = .right
        weekPriceLabel.snp.makeConstraints { make in
            make.right.equalToSuperview().inset(16.zoom())
            make.centerY.equalToSuperview()
            make.width.greaterThanOrEqualTo(48.zoom())
        }
        
        weekView.addSubview(weekOneLabel)
        weekOneLabel.text = "3-Day Free Trial"
        weekOneLabel.font = .systemFont(ofSize: 14.zoom(), weight: .semibold)
        weekOneLabel.textColor = .white
        weekOneLabel.snp.makeConstraints { make in
            make.left.equalTo(weekLeftBtn.snp.right).inset(-15.zoom())
            make.right.equalTo(weekPriceLabel.snp.left)
            make.top.equalToSuperview().inset(10.zoom())
            make.height.equalTo(21.zoom())
        }
        
        weekView.addSubview(weekTwoLabel)
        weekTwoLabel.text = "then $4.99/week"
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
        
        selectView = weekView
        
    }
    
    func initData() {
        dataSource = [
            DDOBSubsciptModel(imageName: "ob_page_0", titleString: "Profile Visitors", contentString: "Find out who visited your profile"),
            DDOBSubsciptModel(imageName: "ob_page_0", titleString: "Profile Visitors1", contentString: "Find out who visited your profile1"),
            DDOBSubsciptModel(imageName: "ob_page_0", titleString: "Profile Visitors2", contentString: "Find out who visited your profile2"),
            DDOBSubsciptModel(imageName: "ob_page_0", titleString: "Profile Visitors3", contentString: "Find out who visited your profile3"),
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
            }.disposed(by: disposeBag)
        
        // 点击周订阅
        weekView.rx
            .tapGesture()
            .when(.recognized)
            .withUnretained(self)
            .subscribe { owner, tap in
                owner.selectView = owner.weekView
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
            
            bottomTipLabel.text = "Get full access for only $7.99/month. Cancel anytime."
            continueBtn.isSelected = true
        } else {
            monthView.layer.borderColor = UIColor.clear.cgColor
            monthView.layer.borderWidth = 0
            monthLeftBtn.isSelected = false
            
            weekView.layer.borderColor = UIColor.white.cgColor
            weekView.layer.borderWidth = 1.2
            weekLeftBtn.isSelected = true
            
            weekTipLabel.isHidden = false
            
            bottomTipLabel.text = "Billed $1.99/week, free trial for 3 days. Request a refund if you're not 100% satisfied."
            continueBtn.isSelected = false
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
}



