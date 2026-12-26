//
//  KakaoMapCoordinator.swift
//  Map
//
//  Created by 송하민 on 8/14/24.
//

import AppFoundation
import Foundation
import CoreLocation

import Domain
import UIComponent

import KakaoMapsSDK

public class KakaoMapCoordinator: NSObject, MapControllerDelegate, KakaoMapEventDelegate {
  
  // MARK: - private property
  
  private let parent: KakaoMapView
  private let firstMapCenterPoint: MapPoint
  
  private var isFirstEntry: Bool = true
  private var isMapReady: Bool = false
  private var pendingCameraUpdate: (() -> Void)?
  private var kakaoMap: KakaoMap?
  /// resetEngine 뒤에는 prepareEngine 을 다시 불러야 엔진을 쓸 수 있다 (카카오 가이드).
  private var needsPrepare: Bool = false
  /// dismantleUIView 이후. updateUIView 가 0.5초 뒤로 미뤄 둔 작업이 엔진을 다시 켜지 않게 막는다.
  private(set) var isTornDown: Bool = false
  
  // MARK: - public property
  
  public var controller: KMController?
  
  
  // MARK: - life cycle
  
  public init(
    parent: KakaoMapView,
    longitude: Double,
    latitude: Double
  ) {
    self.parent = parent
    self.firstMapCenterPoint = MapPoint(longitude: longitude, latitude: latitude)
    
    super.init()
  }
  
  public func createController(_ view: KMViewContainer) {
    controller = KMController(viewContainer: view)
    controller?.delegate = self
    controller?.prepareEngine()
  }
  
  /// 지도를 그린다. 앞서 stopEngine 으로 리셋했으면 prepareEngine 부터 다시 해서 addViews 가 다시 불리게 한다.
  func startEngine() {
    if needsPrepare {
      needsPrepare = false
      controller?.prepareEngine()
    }
    controller?.activateEngine()
  }
  
  /// 엔진을 멈추고 리소스를 놓는다.
  /// resetEngine 은 SDK 가 만든 KakaoMap·POI 를 모두 지우므로 들고 있던 kakaoMap 도 버린다.
  /// 리셋된 kakaoMap 으로 카메라를 옮기면 SDK 가 "Not initialized" 예외를 던져 앱이 죽는다.
  func stopEngine() {
    guard !needsPrepare else { return }
    controller?.pauseEngine()
    controller?.resetEngine()
    needsPrepare = true
    isMapReady = false
    kakaoMap = nil
    pendingCameraUpdate = nil
  }
  
  /// 뷰가 내려갈 때 부른다. 이후로는 엔진을 다시 켜지 않는다.
  func tearDown() {
    stopEngine()
    isTornDown = true
  }
  
  @objc public func addViews() {
    let defaultPosition: MapPoint = self.firstMapCenterPoint // 초기 좌표
    let mapviewInfo: MapviewInfo = MapviewInfo(viewName: "mapview", viewInfoName: "map", defaultPosition: defaultPosition)
    
    controller?.addView(mapviewInfo)
  }
  
  public func addViewSucceeded(_ viewName: String, viewInfoName: String) {
    self.isMapReady = true
    self.kakaoMap = self.controller?.getView(viewName) as? KakaoMap
    self.setup()
  }

  
  // MARK: - private method
  
  private func setup() {
    if let pendingCameraUpdate {
      pendingCameraUpdate()
      self.pendingCameraUpdate = nil
    }
    self.kakaoMap?.eventDelegate = self
    self.createLabelLayer()
    self.createCenterPoiStyle()
    self.addCenterPoi()
  }
  
  private func createLabelLayer() {
    guard let kakaoMap else { return }
    let manager = kakaoMap.getLabelManager()
    let layerOption = LabelLayerOptions(
      layerID: "PoiLayer",
      competitionType: .none,
      competitionUnit: .symbolFirst,
      orderType: .rank,
      zOrder: 10
    )
    let _ = manager.addLabelLayer(option: layerOption)
  }
  
  private func createCenterPoiStyle() {
    guard let kakaoMap else { return }
    let manager = kakaoMap.getLabelManager()
    
    let symbolImage = UIImage(named: "Place", in: Bundle.module, compatibleWith: nil)

    let icon = PoiIconStyle(
      symbol: symbolImage,
      anchorPoint: CGPoint(x: 0.5, y: 1.0),  // 핀 바닥이 좌표에 닿도록
      badges: []
    )


    let perLevel = PerLevelPoiStyle(iconStyle: icon, level: 0)

    let style = PoiStyle(
      styleID: "CenterPoiStyle",
      styles: [perLevel]
    )

    manager.addPoiStyle(style)
  }
  
  private func addCenterPoi() {
    guard let kakaoMap else { return }
    let manager = kakaoMap.getLabelManager()
    guard let layer = manager.getLabelLayer(layerID: "PoiLayer") else { return }

    let option = PoiOptions(styleID: "CenterPoiStyle")
    option.rank = 0

    let poi = layer.addPoi(option: option, at: self.firstMapCenterPoint)
    poi?.show() // 표출
  }
  
  // MARK: - public method
  
  public func setCameraFirst(location: CLLocationCoordinate2D) {
    guard isFirstEntry else { return }
    let updateCamera = {
      guard let kakaoMap = self.kakaoMap else { return }
      let firstMapPoint = MapPoint(longitude: location.longitude, latitude: location.latitude)
      let cameraUpdate = CameraUpdate.make(target: firstMapPoint, mapView: kakaoMap)
      kakaoMap.moveCamera(cameraUpdate)
    }
    if isMapReady {
      updateCamera()
      self.isFirstEntry = false
    } else {
      self.pendingCameraUpdate = updateCamera
    }
  }
 
}

