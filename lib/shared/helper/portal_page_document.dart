import 'package:flutter_sharez/data/model/server_info.dart';
import 'package:flutter_sharez/i18n/strings.g.dart';
import 'package:flutter_sharez/shared/helper/portal_base_styles.dart';
import 'package:flutter_sharez/shared/helper/portal_card_styles.dart';
import 'package:flutter_sharez/shared/helper/portal_modal_styles.dart';

/// The page shell the browser gets at `/web`: head, styles, the device info
/// sidebar and the empty grid the script fills in.
String portalPageDocument({required ServerInfo serverInfo, required Translations t}) {
  final locale = t.$meta.locale;
  final dir = locale.languageCode == 'ar' ? 'rtl' : 'ltr';
  return """<!DOCTYPE html>
<html lang="${locale.languageCode}" dir="$dir">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${t.portalTitle}</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700&family=Space+Grotesk:wght@500;600;700&family=JetBrains+Mono:wght@400;500&display=swap" rel="stylesheet">
    <style>
    $portalBaseStyles
    $portalCardStyles
    $portalModalStyles
    </style>
</head>
<body>
    <div class="container">
        <header>
            <div class="logo">
                <i class="fa-solid fa-cloud-arrow-up"></i>
                Quvlox Share
            </div>
            <div class="server-badge">
                <div class="status-dot"></div>
                ${t.portalSharingNow(device: serverInfo.deviceName)}
            </div>
        </header>

        <div class="main-grid">
            <aside class="sidebar">
                <div class="card">
                    <div class="card-title">
                        <i class="fa-solid fa-circle-info"></i>
                        ${t.portalDeviceInfo}
                    </div>
                    <div class="info-row">
                        <span class="info-label">${t.portalAddress}</span>
                        <span class="info-value">${serverInfo.ip}:${serverInfo.port}</span>
                    </div>
                    <div class="info-row">
                        <span class="info-label">${t.osLable}</span>
                        <span class="info-value">${serverInfo.os}</span>
                    </div>
                    <div class="info-row">
                        <span class="info-label">${t.portalHostname}</span>
                        <span class="info-value">${serverInfo.host}</span>
                    </div>
                </div>

                <div class="card" style="margin-top: 1.5rem; background: linear-gradient(135deg, rgba(99, 102, 241, 0.1), rgba(168, 85, 247, 0.1)); border-color: var(--primary);">
                    <p style="font-size: 0.85rem; color: var(--text-dim); line-height: 1.5;">
                        <i class="fa-solid fa-bolt" style="color: #fbbf24; margin-right: 0.5rem;"></i>
                        ${t.portalSecureNote}
                    </p>
                </div>
            </aside>

            <main class="file-grid" id="file-container">
                <!-- Skeleton loader -->
                <div class="file-card shimmer" style="height: 300px;"></div>
                <div class="file-card shimmer" style="height: 300px; opacity: 0.5;"></div>
                <div class="file-card shimmer" style="height: 300px; opacity: 0.3;"></div>
            </main>
        </div>
    </div>""";
}
