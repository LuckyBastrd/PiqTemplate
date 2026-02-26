//
//  ArchiveCoordinator.swift
//  PiqTemplate
//
//  Created by Lucky on 20/11/25.
//

import UIKit

class ArchiveCoordinator: BaseCoordinator<NavigationController> {

    private weak var sideMenuController: SideMenuController?

    init(
        presenter: NavigationController,
        sideMenuController: SideMenuController?
    ) {
        self.sideMenuController = sideMenuController
        super.init(presenter: presenter)
    }

    override func start() {
        super.start()

        showArchiveScreen()
    }

}

// MARK: - Showing Screens
extension ArchiveCoordinator {

    func showArchiveScreen() {
        let viewModel = ArchiveViewModel()
        viewModel.navDelegate = self

        let view = ArchiveView(viewModel: viewModel)

        let controller = ArchiveHostingController(rootView: view, viewModel: viewModel)

        presenter.setViewControllers([controller], animated: true)
    }

}

// MARK: - ArchiveNavDelegate
extension ArchiveCoordinator: ArchiveNavDelegate {

    func onArchiveSideMenuTapped() {
        sideMenuController?.openSideMenu()
    }

}
