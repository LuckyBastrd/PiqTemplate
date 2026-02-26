//
//  ImageCropEditorView.swift
//  PiqTemplate
//
//  Created by Lucky on 04/12/25.
//

import SwiftUI
import Combine
import Photos
import PhotosUI

enum CropAspect: Equatable {
    case landscape
    case portrait
    
    func name() -> String {
        switch self {
        case .landscape:
            return "Landscape"
        case .portrait:
            return "Portrait"
        }
    }
    
    func size(availableWidth: CGFloat) -> CGSize {
        let width = availableWidth - 16
        
        switch self {
        case .landscape:
            return CGSize(width: width, height: 240)
        case .portrait:
            return CGSize(width: width, height: 445.5)
        }
    }
}

extension UIImage {
    
    func crop(cropSize: CGSize, offset: CGSize, scale: CGFloat) -> UIImage? {
        let widthRatio = self.size.width / cropSize.width
        let heightRatio = self.size.height / cropSize.height
        let baseScale = min(widthRatio, heightRatio)
        
        let visibleWidth = (cropSize.width / scale) * baseScale
        let visibleHeight = (cropSize.height / scale) * baseScale
        
        let imageCenterX = self.size.width / 2
        let imageCenterY = self.size.height / 2
        
        let correctedOffsetX = (offset.width / scale) * baseScale
        let correctedOffsetY = (offset.height / scale) * baseScale
        
        let newCenterX = imageCenterX - correctedOffsetX
        let newCenterY = imageCenterY - correctedOffsetY
        
        let x = newCenterX - (visibleWidth / 2)
        let y = newCenterY - (visibleHeight / 2)
        
        let cropRect = CGRect(x: x, y: y, width: visibleWidth, height: visibleHeight)
        
        guard let cgImage = self.cgImage?.cropping(to: cropRect) else {
            return nil
        }
        
        return UIImage(cgImage: cgImage, scale: self.scale, orientation: self.imageOrientation)
    }
    
}

struct MagnificationGestureView: UIViewRepresentable {
    @Binding var scale: CGFloat
    @Binding var lastScale: CGFloat
    @Binding var isGestureActive: Bool
    var onFingerCountChange: (Int) -> Void
    
    func makeCoordinator() -> Coordinator {
        Coordinator(scale: $scale, lastScale: $lastScale, isGestureActive: $isGestureActive, onFingerCountChange: onFingerCountChange)
    }
    
    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.backgroundColor = .clear
        
        let pinchGesture = UIPinchGestureRecognizer(target: context.coordinator, action: #selector(context.coordinator.handlePinch(_:)))
        pinchGesture.delegate = context.coordinator
        view.addGestureRecognizer(pinchGesture)
        
        return view
    }
    
    func updateUIView(_ uiView: UIView, context: Context) {}
    
    class Coordinator: NSObject, UIGestureRecognizerDelegate {
        @Binding var scale: CGFloat
        @Binding var lastScale: CGFloat
        @Binding var isGestureActive: Bool
        var onFingerCountChange: (Int) -> Void
        
        private var initialFingerCount: Int = 0
        private var shouldFreeze: Bool = false
        
        init(scale: Binding<CGFloat>, lastScale: Binding<CGFloat>, isGestureActive: Binding<Bool>, onFingerCountChange: @escaping (Int) -> Void) {
            _scale = scale
            _lastScale = lastScale
            _isGestureActive = isGestureActive
            self.onFingerCountChange = onFingerCountChange
        }
        
        @objc func handlePinch(_ gesture: UIPinchGestureRecognizer) {
            let currentFingerCount = gesture.numberOfTouches
            
            switch gesture.state {
            case .began:
                initialFingerCount = currentFingerCount
                shouldFreeze = false
                isGestureActive = true
                onFingerCountChange(currentFingerCount)
                
            case .changed:
                // Deteksi jika jumlah jari berkurang dari awal
                if currentFingerCount < initialFingerCount {
                    shouldFreeze = true
                }
                
                // Hanya update scale jika tidak di-freeze
                if !shouldFreeze {
                    let updateScale = gesture.scale + lastScale
                    scale = max(1, updateScale)
                }
                onFingerCountChange(currentFingerCount)
                
            case .ended, .cancelled:
                if scale < 1 {
                    withAnimation(.easeOut(duration: 0.2)) {
                        scale = 1
                        lastScale = 0
                    }
                } else {
                    lastScale = scale - 1
                }
                shouldFreeze = false
                initialFingerCount = 0
                isGestureActive = false
                onFingerCountChange(0)
                
            default:
                break
            }
        }
        
        func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldRecognizeSimultaneouslyWith otherGestureRecognizer: UIGestureRecognizer) -> Bool {
            return true
        }
    }
}

//struct ImageCropView: View {
//    
//    @ObservedObject var photoManager = PhotoManager.shared
//    
//    @State private var scale: CGFloat = 1
//    @State private var lastScale: CGFloat = 0
//    @State private var offset: CGSize = .zero
//    @State private var lastStoredOffset: CGSize = .zero
//    @GestureState private var isInteracting: Bool = false
//    @State private var isPinchGestureActive: Bool = false
//    @State private var currentFingerCount: Int = 0
//    
//    @State private var imageViewSize: CGSize = .zero
//    
//    @State private var cropped: UIImage?
//    @State private var takeSnapshot = false
//    @State private var isSnapshotting = false
//    
//    var crop: CropAspect = .landscape
//    
//    var body: some View {
//        GeometryReader { proxy in
//            VStack(spacing: 0) {
//                PolaroidFrameView(cropAspect: crop, containerWidth: proxy.size.width) {
//                    imageView(hideGrids: isSnapshotting, containerWidth: proxy.size.width)
//                }
//            }
//        }
//    }
//    
//    @ViewBuilder
//    func imageView(hideGrids: Bool = false, containerWidth: CGFloat) -> some View {
//        let cropSize = crop.size(availableWidth: containerWidth)
//        
//        GeometryReader {
//            let size = $0.size
//            if let selectedImage = photoManager.selectedImage {
//                Image(uiImage: selectedImage)
//                    .resizable()
//                    .aspectRatio(contentMode: .fill)
//                    .onAppear {
//                        imageViewSize = size
//                    }
//                    .overlay(content: {
//                        GeometryReader { proxy in
//                            let rect = proxy.frame(in: .named("CROPVIEW"))
//                            
//                            Color.clear
//                                .onChange(of: isInteracting) { newValue in
//                                    if !newValue && !isPinchGestureActive {
//                                        withAnimation(.easeInOut(duration: 0.2)) {
//                                            if rect.minX > 0 {
//                                                offset.width -= rect.minX
//                                                haptics(.medium)
//                                            }
//                                            if rect.minY > 0 {
//                                                offset.height -= rect.minY
//                                                haptics(.medium)
//                                            }
//                                            if rect.maxX < size.width {
//                                                offset.width += (size.width - rect.maxX)
//                                                haptics(.medium)
//                                            }
//                                            if rect.maxY < size.height {
//                                                offset.height += (size.height - rect.maxY)
//                                                haptics(.medium)
//                                            }
//                                        }
//                                        lastStoredOffset = offset
//                                    }
//                                }
//                                .onChange(of: isPinchGestureActive) { newValue in
//                                    if !newValue && !isInteracting {
//                                        withAnimation(.easeInOut(duration: 0.2)) {
//                                            if rect.minX > 0 {
//                                                offset.width -= rect.minX
//                                                haptics(.medium)
//                                            }
//                                            if rect.minY > 0 {
//                                                offset.height -= rect.minY
//                                                haptics(.medium)
//                                            }
//                                            if rect.maxX < size.width {
//                                                offset.width += (size.width - rect.maxX)
//                                                haptics(.medium)
//                                            }
//                                            if rect.maxY < size.height {
//                                                offset.height += (size.height - rect.maxY)
//                                                haptics(.medium)
//                                            }
//                                        }
//                                        lastStoredOffset = offset
//                                    }
//                                }
//                        }
//                    })
//                    .frame(width: size.width, height: size.height - 16)
//            }
//        }
//        .scaleEffect(scale)
//        .offset(offset)
//        .overlay(content: {
//            if !hideGrids {
//                GridView()
//            }
//        })
//        .overlay {
//            MagnificationGestureView(
//                scale: $scale,
//                lastScale: $lastScale,
//                isGestureActive: $isPinchGestureActive,
//                onFingerCountChange: { count in
//                    currentFingerCount = count
//                }
//            )
//        }
//        .frame(width: cropSize.width, height: cropSize.height - 16)
//        .clipped()
//        .coordinateSpace(name: "CROPVIEW")
//        .gesture(
//            DragGesture()
//                .updating($isInteracting) { _, out, _ in
//                    out = true
//                }
//                .onChanged({ value in
//                    // Hanya izinkan drag jika bukan sedang pinch
//                    if !isPinchGestureActive {
//                        let translation = value.translation
//                        offset = CGSize(width: translation.width + lastStoredOffset.width, height: translation.height + lastStoredOffset.height)
//                    }
//                })
//        )
//    }
//}

struct ImageCropEditorView: View {
    
    @StateObject var viewModel: ImageCropEditorViewModel
    @ObservedObject var photoManager = PhotoManager.shared
    
    // MARK: - Gesture States
    @State private var scale: CGFloat = 1
    @State private var lastScale: CGFloat = 0
    @State private var offset: CGSize = .zero
    @State private var lastStoredOffset: CGSize = .zero
    @GestureState private var isInteracting: Bool = false
    @State private var isPinchGestureActive: Bool = false
    @State private var currentFingerCount: Int = 0
    
    // MARK: - UI States
    @State private var imageViewSize: CGSize = .zero
    @State private var cropped: UIImage?
    @State private var takeSnapshot = false
    @State private var isSnapshotting = false
    
    // MARK: - Configuration
    var crop: CropAspect = .landscape
    
    // MARK: - Body
    var body: some View {
        GeometryReader { proxy in
            VStack(spacing: 0) {
                PolaroidFrameView(cropAspect: crop, containerWidth: proxy.size.width) {
                    imageView(hideGrids: isSnapshotting, containerWidth: proxy.size.width)
                        .snapshot(trigger: isSnapshotting) { image in
                            photoManager.croppedImage = image
                        }
                }
                
                TextButton(
                    text: "Capture",
                    buttonStyle: .solid
                ) {
                    viewModel.onComplete()
                    isSnapshotting = true
                }
            }
        }
    }
    
    // MARK: - Image View
    @ViewBuilder
    func imageView(hideGrids: Bool = false, containerWidth: CGFloat) -> some View {
        let cropSize = crop.size(availableWidth: containerWidth)
        
        GeometryReader { geometry in
            let size = geometry.size
            
            if let selectedImage = photoManager.selectedImage {
                imageContent(selectedImage: selectedImage, size: size)
                    .scaleEffect(scale)
                    .offset(offset)
                    .overlay {
                        if !hideGrids {
                            GridView()
                        }
                    }
                    .overlay {
                        magnificationGesture()
                    }
                    .frame(width: cropSize.width, height: cropSize.height - 16)
                    .clipped()
                    .coordinateSpace(name: "CROPVIEW")
                    .gesture(dragGesture())
            }
        }
    }
    
    // MARK: - Image Content
    @ViewBuilder
    private func imageContent(selectedImage: UIImage, size: CGSize) -> some View {
        Image(uiImage: selectedImage)
            .resizable()
            .aspectRatio(contentMode: .fill)
            .onAppear {
                imageViewSize = size
            }
            .overlay {
                boundaryTrackingOverlay(size: size)
            }
            .frame(width: size.width, height: size.height)
    }
    
    // MARK: - Boundary Tracking Overlay
    @ViewBuilder
    private func boundaryTrackingOverlay(size: CGSize) -> some View {
        GeometryReader { proxy in
            let rect = proxy.frame(in: .named("CROPVIEW"))
            
            Color.clear
                .onChange(of: isInteracting) { newValue in
                    handleBoundaryCorrection(
                        isActive: newValue,
                        rect: rect,
                        size: size,
                        checkPinch: true
                    )
                }
                .onChange(of: isPinchGestureActive) { newValue in
                    handleBoundaryCorrection(
                        isActive: newValue,
                        rect: rect,
                        size: size,
                        checkPinch: false
                    )
                }
        }
    }
    
    // MARK: - Gestures
    private func magnificationGesture() -> some View {
        MagnificationGestureView(
            scale: $scale,
            lastScale: $lastScale,
            isGestureActive: $isPinchGestureActive,
            onFingerCountChange: { count in
                currentFingerCount = count
            }
        )
    }
    
    private func dragGesture() -> some Gesture {
        DragGesture()
            .updating($isInteracting) { _, out, _ in
                out = true
            }
            .onChanged { value in
                handleDragChange(value)
            }
    }
    
    // MARK: - Gesture Handlers
    private func handleDragChange(_ value: DragGesture.Value) {
        // Hanya izinkan drag jika bukan sedang pinch
        guard !isPinchGestureActive else { return }
        
        let translation = value.translation
        offset = CGSize(
            width: translation.width + lastStoredOffset.width,
            height: translation.height + lastStoredOffset.height
        )
    }
    
    private func handleBoundaryCorrection(
        isActive: Bool,
        rect: CGRect,
        size: CGSize,
        checkPinch: Bool
    ) {
        // Hanya koreksi boundary ketika gesture selesai
        let shouldCorrect = checkPinch ? 
            !isActive && !isPinchGestureActive : 
            !isActive && !isInteracting
        
        guard shouldCorrect else { return }
        
        withAnimation(.easeInOut(duration: 0.2)) {
            correctBoundaries(rect: rect, size: size)
        }
        lastStoredOffset = offset
    }
    
    private func correctBoundaries(rect: CGRect, size: CGSize) {
        if rect.minX > 0 {
            offset.width -= rect.minX
            haptics(.medium)
        }
        if rect.minY > 0 {
            offset.height -= rect.minY
            haptics(.medium)
        }
        if rect.maxX < size.width {
            offset.width += (size.width - rect.maxX)
            haptics(.medium)
        }
        if rect.maxY < size.height {
            offset.height += (size.height - rect.maxY)
            haptics(.medium)
        }
    }
}

struct GridView: View {
    var body: some View {
        ZStack {
            HStack(spacing: 0) {
                ForEach(0..<2, id: \.self) { _ in
                    Spacer()
                    Rectangle()
                        .fill(.black.opacity(0.7))
                        .frame(width: 1)
                }
                Spacer()
            }
            
            VStack(spacing: 0) {
                ForEach(0..<2, id: \.self) { _ in
                    Spacer()
                    Rectangle()
                        .fill(.black.opacity(0.7))
                        .frame(height: 1)
                }
                Spacer()
            }
            
            Rectangle()
                .stroke(.black.opacity(0.7), lineWidth: 1)
        }
    }
}


@available(iOS 17.0)
#Preview {
    HostingController(
        rootView: ImageCropEditorView(viewModel: .init()),
        viewModel: .init()
    )
}

fileprivate struct SnapshotModifier: ViewModifier {
    var trigger: Bool
    var onComplete: (UIImage) -> ()
    @State private var view: UIView = .init(frame: .zero)
    func body(content: Content) -> some View {
        content
            .background(ViewExtractor(view: view))
            .compositingGroup()
            .onChange(of: trigger) { _ in
                generateSnapshot()
            }
    }
    private func generateSnapshot() {
        if let superView = view.superview?.superview {
            let render = UIGraphicsImageRenderer(size: superView.bounds.size)
            let image = render.image { _ in
                superView.drawHierarchy(in: superView.bounds, afterScreenUpdates: true)
            }
            onComplete(image)
        }
    }
}

fileprivate struct ViewExtractor: UIViewRepresentable {
    var view: UIView
    func makeUIView(context: Context) -> UIView {
        view.backgroundColor = .clear
        return view
    }
    func updateUIView(_ uiView: UIView, context: Context) {
        // no process
    }
}

extension View {
    @ViewBuilder
    func snapshot(trigger: Bool, onComplete: @escaping (UIImage) -> ()) -> some View {
        self
            .modifier(SnapshotModifier(trigger: trigger, onComplete: onComplete))
    }
}
