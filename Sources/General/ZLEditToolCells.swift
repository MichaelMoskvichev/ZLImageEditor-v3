//
//  ZLEditToolCells.swift
//  ZLImageEditor
//
//  Created by long on 2021/12/21.
//
//  Permission is hereby granted, free of charge, to any person obtaining a copy
//  of this software and associated documentation files (the "Software"), to deal
//  in the Software without restriction, including without limitation the rights
//  to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
//  copies of the Software, and to permit persons to whom the Software is
//  furnished to do so, subject to the following conditions:
//
//  The above copyright notice and this permission notice shall be included in
//  all copies or substantial portions of the Software.
//
//  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
//  IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
//  FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
//  AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
//  LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
//  OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
//  THE SOFTWARE.

import UIKit

// MARK: Edit tool cell

class ZLEditToolCell: UICollectionViewCell {
    var toolType: ZLImageEditorConfiguration.EditTool = .draw {
        didSet {
            switch toolType {
            case .draw:
                icon.image = .zl.getImage("zl_drawLine")
                icon.highlightedImage = .zl.getImage("zl_drawLine_selected")
                nameLabel.text = localLanguageTextValue(.draw)
                crown.image = UIImage(named: "")
            case .clip:
                icon.image = .zl.getImage("zl_clip")
                icon.highlightedImage = .zl.getImage("zl_clip")
                nameLabel.text = localLanguageTextValue(.transform)
                crown.image = UIImage(named: "")
            case .imageSticker:
                icon.image = .zl.getImage("zl_imageSticker")
                icon.highlightedImage = .zl.getImage("zl_imageSticker")
                nameLabel.text = localLanguageTextValue(.signature)
                crown.image = UIImage(named: "crown")
            case .textSticker:
                icon.image = .zl.getImage("zl_textSticker")
                icon.highlightedImage = .zl.getImage("zl_textSticker")
                nameLabel.text = localLanguageTextValue(.addText)
                crown.image = UIImage(named: "crown")
            case .mosaic:
                if #available(iOS 13.0, *) {
                    icon.image = .zl.getImage("zl_mosaic")?.withTintColor(.black, renderingMode: .alwaysOriginal)
                } else {
                    // Fallback on earlier versions
                }
                if #available(iOS 13.0, *) {
                    icon.highlightedImage = .zl.getImage("zl_mosaic_selected")?.withTintColor(UIColor(named: "customPurple") ?? UIColor.purple, renderingMode: .alwaysOriginal)
                } else {
                    // Fallback on earlier versions
                }
                nameLabel.text = localLanguageTextValue(.blur)
                crown.image = UIImage(named: "")
            case .filter:
                icon.image = .zl.getImage("zl_filter")
                icon.highlightedImage = .zl.getImage("zl_filter_selected")
                nameLabel.text = localLanguageTextValue(.filters)
                crown.image = UIImage(named: "")
            case .adjust:
                if #available(iOS 13.0, *) {
                    icon.image = .zl.getImage("zl_adjust")?.withTintColor(.black, renderingMode: .alwaysOriginal)
                } else {
                    // Fallback on earlier versions
                }
                if #available(iOS 13.0, *) {
                    icon.highlightedImage = .zl.getImage("zl_adjust_selected")?.withTintColor(UIColor(named: "customPurple") ?? UIColor.purple, renderingMode: .alwaysOriginal)
                } else {
                    // Fallback on earlier versions
                }
                nameLabel.text = localLanguageTextValue(.adjust)
                crown.image = UIImage(named: "")
            }
            if let color = UIColor.zl.toolIconHighlightedColor {
                icon.highlightedImage = icon.highlightedImage?
                    .zl.fillColor(color)
            }
        }
    }
    
    lazy var crown: UIImageView = {
        let view = UIImageView()
        view.frame = CGRect(x: (bounds.width + 14) / 2, y: -6, width: 15, height: 15)
        view.contentMode = .scaleAspectFit
        view.clipsToBounds = true
        return view
    }()
    
    lazy var icon: UIImageView = {
        let view = UIImageView()
        view.frame = CGRect(x: (bounds.width - 24) / 2, y: 4, width: 24, height: 24)
        view.contentMode = .scaleAspectFit
        view.clipsToBounds = true
        return view
    }()
    
    lazy var nameLabel: UILabel = {
        let label = UILabel()
        label.frame = CGRect(x: 0, y: bounds.height - 20, width: bounds.width, height: 24)
        label.font = .systemFont(ofSize: 10)
        label.textColor = .black
        label.textAlignment = .center
        label.numberOfLines = 2
        label.lineBreakMode = .byCharWrapping
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        contentView.addSubview(icon)
        contentView.addSubview(nameLabel)
        contentView.addSubview(crown)
    }
    
    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

// MARK: draw color cell

class ZLDrawColorCell: UICollectionViewCell {
    lazy var colorView: UIView = {
        let view = UIView()
        view.layer.cornerRadius = 10
        view.layer.masksToBounds = true
        view.layer.borderWidth = 1
        view.layer.borderColor = UIColor.darkGray.cgColor
        view.frame = CGRect(x: 0, y: 0, width: 20, height: 20)
        return view
    }()
    
    lazy var bgWhiteView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = 12
        view.layer.masksToBounds = true
        view.frame = CGRect(x: 0, y: 0, width: 24, height: 24)
        return view
    }()
    
    var color: UIColor = .clear {
        didSet {
            colorView.backgroundColor = color
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        contentView.addSubview(bgWhiteView)
        contentView.addSubview(colorView)
    }
    
    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        colorView.center = contentView.center
        bgWhiteView.center = contentView.center
    }
}

// MARK: filter cell

class ZLFilterImageCell: UICollectionViewCell {
    lazy var nameLabel: UILabel = {
        let label = UILabel()
        label.frame = CGRect(x: 0, y: bounds.height - 20, width: bounds.width, height: 20)
        label.font = .systemFont(ofSize: 12)
        label.textColor = .black
        label.textAlignment = .center
        label.adjustsFontSizeToFitWidth = true
        label.minimumScaleFactor = 0.5
        return label
    }()
    
    lazy var imageView: UIImageView = {
        let view = UIImageView()
        view.frame = CGRect(x: 0, y: 0, width: bounds.width, height: bounds.width)
        view.contentMode = .scaleAspectFill
        view.clipsToBounds = true
        return view
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        contentView.addSubview(nameLabel)
        contentView.addSubview(imageView)
    }
    
    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

// MARK: adjust tool cell

class ZLAdjustToolCell: UICollectionViewCell {
    lazy var nameLabel: UILabel = {
        let label = UILabel()
        label.frame = CGRect(x: 0, y: bounds.height - 30, width: bounds.width + 18, height: 30)
        label.font = .systemFont(ofSize: 12)
        label.textColor = .black
        label.textAlignment = .center
        label.numberOfLines = 2
        label.lineBreakMode = .byCharWrapping
        label.adjustsFontSizeToFitWidth = true
        label.minimumScaleFactor = 0.5
        return label
    }()
    
    lazy var imageView: UIImageView = {
        let view = UIImageView()
        view.frame = CGRect(x: (bounds.width - 12) / 2, y: 0, width: 30, height: 30)
        view.contentMode = .scaleAspectFill
        view.clipsToBounds = true
        return view
    }()
    
    var adjustTool: ZLImageEditorConfiguration.AdjustTool = .brightness {
        didSet {
            switch adjustTool {
            case .brightness:
                if #available(iOS 13.0, *) {
                    imageView.image = .zl.getImage("zl_brightness")?.withTintColor(.black, renderingMode: .alwaysOriginal)
                } else {
                    // Fallback on earlier versions
                }
                if #available(iOS 11.0, *) {
                    if #available(iOS 13.0, *) {
                        imageView.highlightedImage = .zl.getImage("zl_brightness_selected")?.withTintColor(UIColor(named: "customPurple") ?? .purple, renderingMode: .alwaysOriginal)
                    } else {
                        // Fallback on earlier versions
                    }
                } else {
                    // Fallback on earlier versions
                }
                nameLabel.text = localLanguageTextValue(.brightness)
            case .contrast:
                if #available(iOS 13.0, *) {
                    imageView.image = .zl.getImage("zl_contrast")?.withTintColor(.black, renderingMode: .alwaysOriginal)
                } else {
                    // Fallback on earlier versions
                }
                if #available(iOS 13.0, *) {
                    imageView.highlightedImage = .zl.getImage("zl_contrast_selected")?.withTintColor(UIColor(named: "customPurple") ?? .purple, renderingMode: .alwaysOriginal)
                } else {
                    // Fallback on earlier versions
                }
                nameLabel.text = localLanguageTextValue(.contrast)
            case .saturation:
                if #available(iOS 13.0, *) {
                    imageView.image = .zl.getImage("zl_saturation")?.withTintColor(.black, renderingMode: .alwaysOriginal)
                } else {
                    // Fallback on earlier versions
                }
                if #available(iOS 13.0, *) {
                    imageView.highlightedImage = .zl.getImage("zl_saturation_selected")?.withTintColor(UIColor(named: "customPurple") ?? .purple, renderingMode: .alwaysOriginal)
                } else {
                    // Fallback on earlier versions
                }
                nameLabel.text = localLanguageTextValue(.saturation)
            }
            if let color = UIColor.zl.toolIconHighlightedColor {
                imageView.highlightedImage = imageView.highlightedImage?
                    .zl.fillColor(color)
            }
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        contentView.addSubview(nameLabel)
        contentView.addSubview(imageView)
    }
    
    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
