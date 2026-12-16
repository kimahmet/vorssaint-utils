// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import Foundation

/// Labels for the shelf's file tools. Format names such as PNG or MP4 stay as
/// they are in every language, so the menu builds its titles from these few.
struct ShelfFileToolsStrings {
    let title: String
    let hubDescription: String
    let menuTitle: String
    let convertFormat: String
    let compress: String
    let resize: String
    let rotateLeft: String
    let rotateRight: String
    let readQRCode: String
    let noQRCode: String
    let removeBackground: String
    let noSubject: String
    let combinePDF: String
    let mergePDFs: String
    let splitPages: String
    let pagesAsImagesFormat: String
    let removeAudio: String
    let extractAudio: String
    let joinVideos: String
    let normalizeVolume: String
    let makeMono: String
    let makeStereo: String
    let archiveZIP: String
    let extractArchive: String
    let toolMissingFormat: String
    let autoEnhance: String
    let blackAndWhite: String
    let collage: String
    let snapshots: String
    let waveform: String

    static func localized(_ language: AppLanguage) -> ShelfFileToolsStrings {
        switch language {
        case .enUS: return .enUS
        case .nl: return .nl
        case .ptBR: return .ptBR
        case .tr: return .tr
        case .ru: return .ru
        case .es: return .es
        case .ca: return .ca
        case .sk: return .sk
        case .cs: return .cs
        case .de: return .de
        case .fr: return .fr
        case .it: return .it
        case .ja: return .ja
        case .ko: return .ko
        case .zhHans: return .zhHans
        case .zhTW: return .zhTW
        case .zhHK: return .zhHK
        case .uk: return .uk
        }
    }
}

extension ShelfFileToolsStrings {
    static let enUS = ShelfFileToolsStrings(
        title: "Shelf File Tools",
        hubDescription: "Convert, compress and edit shelved files from their context menu",
        menuTitle: "File Tools",
        convertFormat: "Convert to %@",
        compress: "Compress",
        resize: "Resize",
        rotateLeft: "Rotate Left",
        rotateRight: "Rotate Right",
        readQRCode: "Read QR Code",
        noQRCode: "No QR code found in this image.",
        removeBackground: "Remove Background",
        noSubject: "No subject found to separate from the background.",
        combinePDF: "Combine into PDF",
        mergePDFs: "Merge PDFs",
        splitPages: "Split into Pages",
        pagesAsImagesFormat: "Export Pages as %@",
        removeAudio: "Remove Audio",
        extractAudio: "Extract Audio",
        joinVideos: "Join Videos",
        normalizeVolume: "Normalize Volume",
        makeMono: "Convert to Mono",
        makeStereo: "Convert to Stereo",
        archiveZIP: "Create ZIP Archive",
        extractArchive: "Extract Archive",
        toolMissingFormat: "%@ is not installed on this Mac",
        autoEnhance: "Auto Enhance",
        blackAndWhite: "Black & White",
        collage: "Make Collage",
        snapshots: "Save Snapshots",
        waveform: "Waveform Image"
    )

    static let nl = ShelfFileToolsStrings(
        title: "Bestandstools op de bestandsplank",
        hubDescription: "Zet bestanden op de bestandsplank om, comprimeer en bewerk ze via hun contextmenu",
        menuTitle: "Bestandstools",
        convertFormat: "Zet om naar %@",
        compress: "Comprimeer",
        resize: "Wijzig formaat",
        rotateLeft: "Draai naar links",
        rotateRight: "Draai naar rechts",
        readQRCode: "Lees QR-code",
        noQRCode: "Geen QR-code gevonden in deze afbeelding.",
        removeBackground: "Verwijder achtergrond",
        noSubject: "Geen onderwerp gevonden om van de achtergrond te scheiden.",
        combinePDF: "Combineer tot pdf",
        mergePDFs: "Voeg pdf’s samen",
        splitPages: "Splits in pagina’s",
        pagesAsImagesFormat: "Exporteer pagina’s als %@",
        removeAudio: "Verwijder audio",
        extractAudio: "Haal audio eruit",
        joinVideos: "Voeg video’s samen",
        normalizeVolume: "Normaliseer volume",
        makeMono: "Zet om naar mono",
        makeStereo: "Zet om naar stereo",
        archiveZIP: "Maak zip-archief",
        extractArchive: "Pak archief uit",
        toolMissingFormat: "%@ is niet geïnstalleerd op deze Mac",
        autoEnhance: "Verbeter automatisch",
        blackAndWhite: "Zwart-wit",
        collage: "Maak collage",
        snapshots: "Bewaar momentopnamen",
        waveform: "Golfvormafbeelding"
    )

    static let ptBR = ShelfFileToolsStrings(
        title: "Ferramentas de arquivo na área temporária",
        hubDescription: "Converta, comprima e edite arquivos da área temporária pelo menu de contexto",
        menuTitle: "Ferramentas de arquivo",
        convertFormat: "Converter em %@",
        compress: "Comprimir",
        resize: "Redimensionar",
        rotateLeft: "Girar à esquerda",
        rotateRight: "Girar à direita",
        readQRCode: "Ler código QR",
        noQRCode: "Nenhum código QR encontrado nesta imagem.",
        removeBackground: "Remover fundo",
        noSubject: "Nenhum objeto encontrado para separar do fundo.",
        combinePDF: "Combinar em PDF",
        mergePDFs: "Mesclar PDFs",
        splitPages: "Dividir em páginas",
        pagesAsImagesFormat: "Exportar páginas como %@",
        removeAudio: "Remover áudio",
        extractAudio: "Extrair áudio",
        joinVideos: "Unir vídeos",
        normalizeVolume: "Normalizar volume",
        makeMono: "Converter para mono",
        makeStereo: "Converter para estéreo",
        archiveZIP: "Criar arquivo ZIP",
        extractArchive: "Extrair arquivo compactado",
        toolMissingFormat: "%@ não está instalado neste Mac",
        autoEnhance: "Melhorar automaticamente",
        blackAndWhite: "Preto e branco",
        collage: "Criar colagem",
        snapshots: "Salvar instantâneos",
        waveform: "Imagem da forma de onda"
    )

    static let tr = ShelfFileToolsStrings(
        title: "Raf dosya araçları",
        hubDescription: "Raftaki dosyaları bağlam menüsünden dönüştürün, sıkıştırın ve düzenleyin",
        menuTitle: "Dosya araçları",
        convertFormat: "%@ biçimine dönüştür",
        compress: "Sıkıştır",
        resize: "Yeniden boyutlandır",
        rotateLeft: "Sola döndür",
        rotateRight: "Sağa döndür",
        readQRCode: "QR kodunu oku",
        noQRCode: "Bu görüntüde QR kodu bulunamadı.",
        removeBackground: "Arka planı kaldır",
        noSubject: "Arka plandan ayrılacak bir nesne bulunamadı.",
        combinePDF: "PDF olarak birleştir",
        mergePDFs: "PDF’leri birleştir",
        splitPages: "Sayfalara böl",
        pagesAsImagesFormat: "Sayfaları %@ olarak dışa aktar",
        removeAudio: "Sesi kaldır",
        extractAudio: "Sesi ayıkla",
        joinVideos: "Videoları birleştir",
        normalizeVolume: "Ses düzeyini dengele",
        makeMono: "Mono’ya dönüştür",
        makeStereo: "Stereo’ya dönüştür",
        archiveZIP: "ZIP arşivi oluştur",
        extractArchive: "Arşivi aç",
        toolMissingFormat: "%@ bu Mac’te yüklü değil",
        autoEnhance: "Otomatik iyileştir",
        blackAndWhite: "Siyah beyaz",
        collage: "Kolaj yap",
        snapshots: "Kareleri kaydet",
        waveform: "Dalga formu görseli"
    )

    static let ru = ShelfFileToolsStrings(
        title: "Файловые инструменты полки",
        hubDescription: "Конвертируйте, сжимайте и редактируйте файлы на полке через контекстное меню",
        menuTitle: "Файловые инструменты",
        convertFormat: "Конвертировать в %@",
        compress: "Сжать",
        resize: "Изменить размер",
        rotateLeft: "Повернуть влево",
        rotateRight: "Повернуть вправо",
        readQRCode: "Прочитать QR-код",
        noQRCode: "QR-код на изображении не найден.",
        removeBackground: "Удалить фон",
        noSubject: "Не найден объект, который можно отделить от фона.",
        combinePDF: "Объединить в PDF",
        mergePDFs: "Объединить PDF",
        splitPages: "Разделить на страницы",
        pagesAsImagesFormat: "Экспортировать страницы в %@",
        removeAudio: "Удалить звук",
        extractAudio: "Извлечь звук",
        joinVideos: "Склеить видео",
        normalizeVolume: "Нормализовать громкость",
        makeMono: "Преобразовать в моно",
        makeStereo: "Преобразовать в стерео",
        archiveZIP: "Создать ZIP-архив",
        extractArchive: "Распаковать архив",
        toolMissingFormat: "%@ не установлен на этом Mac",
        autoEnhance: "Автоулучшение",
        blackAndWhite: "Чёрно-белое",
        collage: "Создать коллаж",
        snapshots: "Сохранить кадры",
        waveform: "Изображение волны"
    )

    static let es = ShelfFileToolsStrings(
        title: "Herramientas de archivo del estante",
        hubDescription: "Convierte, comprime y edita archivos del estante desde su menú contextual",
        menuTitle: "Herramientas de archivo",
        convertFormat: "Convertir a %@",
        compress: "Comprimir",
        resize: "Cambiar tamaño",
        rotateLeft: "Girar a la izquierda",
        rotateRight: "Girar a la derecha",
        readQRCode: "Leer código QR",
        noQRCode: "No se encontró ningún código QR en esta imagen.",
        removeBackground: "Quitar fondo",
        noSubject: "No se encontró ningún sujeto que separar del fondo.",
        combinePDF: "Combinar en PDF",
        mergePDFs: "Unir PDF",
        splitPages: "Dividir en páginas",
        pagesAsImagesFormat: "Exportar páginas como %@",
        removeAudio: "Quitar audio",
        extractAudio: "Extraer audio",
        joinVideos: "Unir vídeos",
        normalizeVolume: "Normalizar volumen",
        makeMono: "Convertir a mono",
        makeStereo: "Convertir a estéreo",
        archiveZIP: "Crear archivo ZIP",
        extractArchive: "Extraer archivo comprimido",
        toolMissingFormat: "%@ no está instalado en este Mac",
        autoEnhance: "Mejorar automáticamente",
        blackAndWhite: "Blanco y negro",
        collage: "Crear collage",
        snapshots: "Guardar fotogramas",
        waveform: "Imagen de forma de onda"
    )

    static let ca = ShelfFileToolsStrings(
        title: "Eines de fitxers del prestatge",
        hubDescription: "Converteix, comprimeix i edita fitxers del prestatge des del menú contextual",
        menuTitle: "Eines de fitxers",
        convertFormat: "Converteix a %@",
        compress: "Comprimeix",
        resize: "Canvia la mida",
        rotateLeft: "Gira a l’esquerra",
        rotateRight: "Gira a la dreta",
        readQRCode: "Llegeix el codi QR",
        noQRCode: "No s’ha trobat cap codi QR en aquesta imatge.",
        removeBackground: "Elimina el fons",
        noSubject: "No s’ha trobat cap subjecte per separar del fons.",
        combinePDF: "Combina en un PDF",
        mergePDFs: "Uneix els PDF",
        splitPages: "Divideix en pàgines",
        pagesAsImagesFormat: "Exporta les pàgines com a %@",
        removeAudio: "Elimina l’àudio",
        extractAudio: "Extreu l’àudio",
        joinVideos: "Uneix els vídeos",
        normalizeVolume: "Normalitza el volum",
        makeMono: "Converteix a mono",
        makeStereo: "Converteix a estèreo",
        archiveZIP: "Crea un arxiu ZIP",
        extractArchive: "Extreu l’arxiu",
        toolMissingFormat: "%@ no està instal·lat en aquest Mac",
        autoEnhance: "Millora automàticament",
        blackAndWhite: "Blanc i negre",
        collage: "Crea un collage",
        snapshots: "Desa fotogrames",
        waveform: "Imatge de la forma d’ona"
    )

    static let sk = ShelfFileToolsStrings(
        title: "Nástroje súborov na polici",
        hubDescription: "Konvertujte, komprimujte a upravujte súbory na polici z kontextovej ponuky",
        menuTitle: "Nástroje súborov",
        convertFormat: "Konvertovať na %@",
        compress: "Komprimovať",
        resize: "Zmeniť veľkosť",
        rotateLeft: "Otočiť doľava",
        rotateRight: "Otočiť doprava",
        readQRCode: "Prečítať QR kód",
        noQRCode: "V tomto obrázku sa nenašiel žiadny QR kód.",
        removeBackground: "Odstrániť pozadie",
        noSubject: "Nenašiel sa žiadny objekt, ktorý by sa dal oddeliť od pozadia.",
        combinePDF: "Spojiť do PDF",
        mergePDFs: "Zlúčiť PDF",
        splitPages: "Rozdeliť na strany",
        pagesAsImagesFormat: "Exportovať strany ako %@",
        removeAudio: "Odstrániť zvuk",
        extractAudio: "Extrahovať zvuk",
        joinVideos: "Spojiť videá",
        normalizeVolume: "Normalizovať hlasitosť",
        makeMono: "Previesť na mono",
        makeStereo: "Previesť na stereo",
        archiveZIP: "Vytvoriť archív ZIP",
        extractArchive: "Rozbaliť archív",
        toolMissingFormat: "%@ nie je v tomto Macu nainštalovaný",
        autoEnhance: "Automaticky vylepšiť",
        blackAndWhite: "Čiernobiele",
        collage: "Vytvoriť koláž",
        snapshots: "Uložiť snímky",
        waveform: "Obrázok priebehu zvuku"
    )

    static let cs = ShelfFileToolsStrings(
        title: "Nástroje souborů na polici",
        hubDescription: "Převádějte, komprimujte a upravujte soubory na polici z kontextové nabídky",
        menuTitle: "Nástroje souborů",
        convertFormat: "Převést na %@",
        compress: "Komprimovat",
        resize: "Změnit velikost",
        rotateLeft: "Otočit doleva",
        rotateRight: "Otočit doprava",
        readQRCode: "Přečíst QR kód",
        noQRCode: "V tomto obrázku nebyl nalezen žádný QR kód.",
        removeBackground: "Odstranit pozadí",
        noSubject: "Nebyl nalezen žádný objekt, který by šel oddělit od pozadí.",
        combinePDF: "Spojit do PDF",
        mergePDFs: "Sloučit PDF",
        splitPages: "Rozdělit na stránky",
        pagesAsImagesFormat: "Exportovat stránky jako %@",
        removeAudio: "Odstranit zvuk",
        extractAudio: "Extrahovat zvuk",
        joinVideos: "Spojit videa",
        normalizeVolume: "Normalizovat hlasitost",
        makeMono: "Převést na mono",
        makeStereo: "Převést na stereo",
        archiveZIP: "Vytvořit archiv ZIP",
        extractArchive: "Rozbalit archiv",
        toolMissingFormat: "%@ není v tomto Macu nainstalován",
        autoEnhance: "Automaticky vylepšit",
        blackAndWhite: "Černobílé",
        collage: "Vytvořit koláž",
        snapshots: "Uložit snímky",
        waveform: "Obrázek průběhu zvuku"
    )

    static let de = ShelfFileToolsStrings(
        title: "Dateiwerkzeuge der Ablage",
        hubDescription: "Dateien in der Ablage über ihr Kontextmenü konvertieren, komprimieren und bearbeiten",
        menuTitle: "Dateiwerkzeuge",
        convertFormat: "In %@ konvertieren",
        compress: "Komprimieren",
        resize: "Größe ändern",
        rotateLeft: "Nach links drehen",
        rotateRight: "Nach rechts drehen",
        readQRCode: "QR-Code lesen",
        noQRCode: "In diesem Bild wurde kein QR-Code gefunden.",
        removeBackground: "Hintergrund entfernen",
        noSubject: "Kein Motiv gefunden, das sich vom Hintergrund trennen lässt.",
        combinePDF: "Zu PDF zusammenfügen",
        mergePDFs: "PDFs zusammenführen",
        splitPages: "In Seiten aufteilen",
        pagesAsImagesFormat: "Seiten als %@ exportieren",
        removeAudio: "Audio entfernen",
        extractAudio: "Audio extrahieren",
        joinVideos: "Videos verbinden",
        normalizeVolume: "Lautstärke normalisieren",
        makeMono: "In Mono umwandeln",
        makeStereo: "In Stereo umwandeln",
        archiveZIP: "ZIP-Archiv erstellen",
        extractArchive: "Archiv entpacken",
        toolMissingFormat: "%@ ist auf diesem Mac nicht installiert",
        autoEnhance: "Automatisch verbessern",
        blackAndWhite: "Schwarzweiß",
        collage: "Collage erstellen",
        snapshots: "Standbilder sichern",
        waveform: "Wellenform als Bild"
    )

    static let fr = ShelfFileToolsStrings(
        title: "Outils de fichiers de l’étagère",
        hubDescription: "Convertissez, compressez et modifiez les fichiers de l’étagère depuis leur menu contextuel",
        menuTitle: "Outils de fichiers",
        convertFormat: "Convertir en %@",
        compress: "Compresser",
        resize: "Redimensionner",
        rotateLeft: "Faire pivoter à gauche",
        rotateRight: "Faire pivoter à droite",
        readQRCode: "Lire le code QR",
        noQRCode: "Aucun code QR trouvé dans cette image.",
        removeBackground: "Supprimer l’arrière-plan",
        noSubject: "Aucun sujet à séparer de l’arrière-plan n’a été trouvé.",
        combinePDF: "Combiner en PDF",
        mergePDFs: "Fusionner les PDF",
        splitPages: "Diviser en pages",
        pagesAsImagesFormat: "Exporter les pages en %@",
        removeAudio: "Supprimer l’audio",
        extractAudio: "Extraire l’audio",
        joinVideos: "Assembler les vidéos",
        normalizeVolume: "Normaliser le volume",
        makeMono: "Convertir en mono",
        makeStereo: "Convertir en stéréo",
        archiveZIP: "Créer une archive ZIP",
        extractArchive: "Extraire l’archive",
        toolMissingFormat: "%@ n’est pas installé sur ce Mac",
        autoEnhance: "Améliorer automatiquement",
        blackAndWhite: "Noir et blanc",
        collage: "Créer un collage",
        snapshots: "Enregistrer des images fixes",
        waveform: "Image de la forme d’onde"
    )

    static let it = ShelfFileToolsStrings(
        title: "Strumenti file del ripiano",
        hubDescription: "Converti, comprimi e modifica i file del ripiano dal menu contestuale",
        menuTitle: "Strumenti file",
        convertFormat: "Converti in %@",
        compress: "Comprimi",
        resize: "Ridimensiona",
        rotateLeft: "Ruota a sinistra",
        rotateRight: "Ruota a destra",
        readQRCode: "Leggi codice QR",
        noQRCode: "Nessun codice QR trovato in questa immagine.",
        removeBackground: "Rimuovi sfondo",
        noSubject: "Nessun soggetto da separare dallo sfondo.",
        combinePDF: "Combina in PDF",
        mergePDFs: "Unisci PDF",
        splitPages: "Dividi in pagine",
        pagesAsImagesFormat: "Esporta pagine come %@",
        removeAudio: "Rimuovi audio",
        extractAudio: "Estrai audio",
        joinVideos: "Unisci video",
        normalizeVolume: "Normalizza volume",
        makeMono: "Converti in mono",
        makeStereo: "Converti in stereo",
        archiveZIP: "Crea archivio ZIP",
        extractArchive: "Estrai archivio",
        toolMissingFormat: "%@ non è installato su questo Mac",
        autoEnhance: "Migliora automaticamente",
        blackAndWhite: "Bianco e nero",
        collage: "Crea collage",
        snapshots: "Salva fotogrammi",
        waveform: "Immagine della forma d’onda"
    )

    static let ja = ShelfFileToolsStrings(
        title: "シェルフのファイルツール",
        hubDescription: "シェルフのファイルをコンテキストメニューから変換、圧縮、編集します",
        menuTitle: "ファイルツール",
        convertFormat: "%@に変換",
        compress: "圧縮",
        resize: "サイズを変更",
        rotateLeft: "左に回転",
        rotateRight: "右に回転",
        readQRCode: "QRコードを読み取る",
        noQRCode: "この画像にQRコードが見つかりません。",
        removeBackground: "背景を削除",
        noSubject: "背景から切り離せる被写体が見つかりません。",
        combinePDF: "PDFに結合",
        mergePDFs: "PDFを結合",
        splitPages: "ページに分割",
        pagesAsImagesFormat: "ページを%@として書き出す",
        removeAudio: "オーディオを削除",
        extractAudio: "オーディオを抽出",
        joinVideos: "ビデオを結合",
        normalizeVolume: "音量を正規化",
        makeMono: "モノラルに変換",
        makeStereo: "ステレオに変換",
        archiveZIP: "ZIPアーカイブを作成",
        extractArchive: "アーカイブを展開",
        toolMissingFormat: "%@はこのMacにインストールされていません",
        autoEnhance: "自動補正",
        blackAndWhite: "白黒",
        collage: "コラージュを作成",
        snapshots: "スナップショットを保存",
        waveform: "波形画像"
    )

    static let ko = ShelfFileToolsStrings(
        title: "선반 파일 도구",
        hubDescription: "선반의 파일을 컨텍스트 메뉴에서 변환, 압축, 편집합니다",
        menuTitle: "파일 도구",
        convertFormat: "%@(으)로 변환",
        compress: "압축",
        resize: "크기 조절",
        rotateLeft: "왼쪽으로 회전",
        rotateRight: "오른쪽으로 회전",
        readQRCode: "QR 코드 읽기",
        noQRCode: "이 이미지에서 QR 코드를 찾을 수 없습니다.",
        removeBackground: "배경 제거",
        noSubject: "배경에서 분리할 피사체를 찾을 수 없습니다.",
        combinePDF: "PDF로 합치기",
        mergePDFs: "PDF 병합",
        splitPages: "페이지로 분할",
        pagesAsImagesFormat: "페이지를 %@(으)로 내보내기",
        removeAudio: "오디오 제거",
        extractAudio: "오디오 추출",
        joinVideos: "비디오 합치기",
        normalizeVolume: "볼륨 정규화",
        makeMono: "모노로 변환",
        makeStereo: "스테레오로 변환",
        archiveZIP: "ZIP 아카이브 만들기",
        extractArchive: "압축 풀기",
        toolMissingFormat: "이 Mac에 %@이(가) 설치되어 있지 않습니다",
        autoEnhance: "자동 보정",
        blackAndWhite: "흑백",
        collage: "콜라주 만들기",
        snapshots: "스냅샷 저장",
        waveform: "파형 이미지"
    )

    static let zhHans = ShelfFileToolsStrings(
        title: "暂存架文件工具",
        hubDescription: "通过右键菜单转换、压缩和编辑暂存架中的文件",
        menuTitle: "文件工具",
        convertFormat: "转换为 %@",
        compress: "压缩",
        resize: "调整大小",
        rotateLeft: "向左旋转",
        rotateRight: "向右旋转",
        readQRCode: "读取二维码",
        noQRCode: "此图像中未找到二维码。",
        removeBackground: "移除背景",
        noSubject: "未找到可与背景分离的主体。",
        combinePDF: "合并为 PDF",
        mergePDFs: "合并 PDF",
        splitPages: "拆分为页面",
        pagesAsImagesFormat: "将页面导出为 %@",
        removeAudio: "移除音频",
        extractAudio: "提取音频",
        joinVideos: "拼接视频",
        normalizeVolume: "标准化音量",
        makeMono: "转换为单声道",
        makeStereo: "转换为立体声",
        archiveZIP: "创建 ZIP 归档",
        extractArchive: "解压归档",
        toolMissingFormat: "此 Mac 未安装 %@",
        autoEnhance: "自动增强",
        blackAndWhite: "黑白",
        collage: "制作拼贴",
        snapshots: "存储快照",
        waveform: "波形图像"
    )

    static let zhTW = ShelfFileToolsStrings(
        title: "暫存架檔案工具",
        hubDescription: "透過右鍵選單轉換、壓縮和編輯暫存架中的檔案",
        menuTitle: "檔案工具",
        convertFormat: "轉換為 %@",
        compress: "壓縮",
        resize: "調整大小",
        rotateLeft: "向左旋轉",
        rotateRight: "向右旋轉",
        readQRCode: "讀取 QR 碼",
        noQRCode: "此影像中找不到 QR 碼。",
        removeBackground: "移除背景",
        noSubject: "找不到可與背景分離的主體。",
        combinePDF: "合併為 PDF",
        mergePDFs: "合併 PDF",
        splitPages: "分割為頁面",
        pagesAsImagesFormat: "將頁面輸出為 %@",
        removeAudio: "移除音訊",
        extractAudio: "擷取音訊",
        joinVideos: "合併影片",
        normalizeVolume: "標準化音量",
        makeMono: "轉換為單聲道",
        makeStereo: "轉換為立體聲",
        archiveZIP: "建立 ZIP 封存檔",
        extractArchive: "解壓縮封存檔",
        toolMissingFormat: "這部 Mac 未安裝 %@",
        autoEnhance: "自動增強",
        blackAndWhite: "黑白",
        collage: "製作拼貼",
        snapshots: "儲存快照",
        waveform: "波形影像"
    )

    static let zhHK = ShelfFileToolsStrings(
        title: "暫存架檔案工具",
        hubDescription: "透過右鍵選單轉換、壓縮及編輯暫存架中的檔案",
        menuTitle: "檔案工具",
        convertFormat: "轉換為 %@",
        compress: "壓縮",
        resize: "調整大小",
        rotateLeft: "向左旋轉",
        rotateRight: "向右旋轉",
        readQRCode: "讀取 QR 碼",
        noQRCode: "此影像中找不到 QR 碼。",
        removeBackground: "移除背景",
        noSubject: "找不到可與背景分離的主體。",
        combinePDF: "合併為 PDF",
        mergePDFs: "合併 PDF",
        splitPages: "分割為頁面",
        pagesAsImagesFormat: "將頁面匯出為 %@",
        removeAudio: "移除音訊",
        extractAudio: "擷取音訊",
        joinVideos: "合併影片",
        normalizeVolume: "標準化音量",
        makeMono: "轉換為單聲道",
        makeStereo: "轉換為立體聲",
        archiveZIP: "建立 ZIP 壓縮檔",
        extractArchive: "解壓縮封存檔",
        toolMissingFormat: "這部 Mac 未安裝 %@",
        autoEnhance: "自動增強",
        blackAndWhite: "黑白",
        collage: "製作拼貼",
        snapshots: "儲存快照",
        waveform: "波形影像"
    )

    static let uk = ShelfFileToolsStrings(
        title: "Файлові інструменти полиці",
        hubDescription: "Конвертуйте, стискайте та редагуйте файли на полиці з контекстного меню",
        menuTitle: "Файлові інструменти",
        convertFormat: "Конвертувати в %@",
        compress: "Стиснути",
        resize: "Змінити розмір",
        rotateLeft: "Повернути ліворуч",
        rotateRight: "Повернути праворуч",
        readQRCode: "Прочитати QR-код",
        noQRCode: "QR-код на цьому зображенні не знайдено.",
        removeBackground: "Видалити фон",
        noSubject: "Не знайдено об’єкта, який можна відокремити від фону.",
        combinePDF: "Об’єднати в PDF",
        mergePDFs: "Об’єднати PDF",
        splitPages: "Розділити на сторінки",
        pagesAsImagesFormat: "Експортувати сторінки як %@",
        removeAudio: "Видалити звук",
        extractAudio: "Витягти звук",
        joinVideos: "Склеїти відео",
        normalizeVolume: "Нормалізувати гучність",
        makeMono: "Перетворити на моно",
        makeStereo: "Перетворити на стерео",
        archiveZIP: "Створити ZIP-архів",
        extractArchive: "Розпакувати архів",
        toolMissingFormat: "%@ не встановлено на цьому Mac",
        autoEnhance: "Автопокращення",
        blackAndWhite: "Чорно-біле",
        collage: "Створити колаж",
        snapshots: "Зберегти кадри",
        waveform: "Зображення хвилі"
    )
}
