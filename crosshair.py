from PyQt5 import QtWidgets, QtCore, QtGui
import sys, os

def resource_path(relative_path):
    if hasattr(sys, '_MEIPASS'):
        return os.path.join(sys._MEIPASS, relative_path)
    return os.path.join(os.path.dirname(__file__), relative_path)   

class Crosshair(QtWidgets.QWidget):
    def __init__(self):
        super().__init__()
        self.setWindowFlags(
            QtCore.Qt.FramelessWindowHint |
            QtCore.Qt.WindowStaysOnTopHint |
            QtCore.Qt.Tool |
            QtCore.Qt.WindowTransparentForInput
        )
        self.setAttribute(QtCore.Qt.WA_TranslucentBackground)
        self.showFullScreen()
        self.offset_y = 12
    
    def paintEvent(self, event):
        painter = QtGui.QPainter(self)
        pen = QtGui.QPen(QtCore.Qt.red, 2)   # cor e espessura da linha
        painter.setPen(pen)
        cx = self.width() // 2
        cy = (self.height() // 2) + self.offset_y

        radius = 15  # raio do círculo

        # círculo central
        painter.drawEllipse(QtCore.QPoint(cx, cy), radius, radius)

        # linha vertical abaixo do círculo
        painter.drawLine(cx, cy + radius, cx, cy + 120)

        # ponto no centro do círculo
        painter.setBrush(QtCore.Qt.red)  # preenche o ponto
        painter.drawEllipse(QtCore.QPoint(cx, cy), 2, 2)  # pequeno círculo no centro

class CrosshairTray(QtWidgets.QSystemTrayIcon):
    def __init__(self, crosshair):
        icon_path = resource_path(os.path.join("assets", "icons", "crosshair.png"))
        icon = QtGui.QIcon(icon_path)

        if icon.isNull():
            icon = QtWidgets.QApplication.style().standardIcon(QtWidgets.QStyle.SP_ComputerIcon)

        super().__init__(icon, QtWidgets.QApplication.instance())  # parent = QtWidgets.QApplication.instance()

        self.setToolTip("Crosshair")
        self.setVisible(True)

        menu = QtWidgets.QMenu()
        toggle_action = menu.addAction("Ativar/Desativar Crosshair")
        toggle_action.triggered.connect(lambda: crosshair.setVisible(not crosshair.isVisible()))
        quit_action = menu.addAction("Sair")
        quit_action.triggered.connect(QtWidgets.QApplication.instance().quit)

        self.setContextMenu(menu)

if __name__ == "__main__":
    app = QtWidgets.QApplication(sys.argv)
    app.setQuitOnLastWindowClosed(False)

    if not QtWidgets.QSystemTrayIcon.isSystemTrayAvailable():
        QtWidgets.QMessageBox.critical(None, "Erro", "System tray não está disponível.")
        sys.exit(1)

    crosshair = Crosshair()
    tray = CrosshairTray(crosshair)

    sys.exit(app.exec_())