import 'package:file_picker/file_picker.dart';
import 'package:flutter_sharez/data/model/server_info.dart';
import 'package:flutter_sharez/shared/helper/portal_base_styles.dart';
import 'package:flutter_sharez/shared/helper/portal_card_styles.dart';
import 'package:flutter_sharez/shared/helper/portal_modal_styles.dart';

String htmlFiles(
    {required List<PlatformFile> files, required ServerInfo serverInfo}) {
  return """
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quvlox Share - Portal</title>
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
                ${serverInfo.deviceName} is sharing
            </div>
        </header>

        <div class="main-grid">
            <aside class="sidebar">
                <div class="card">
                    <div class="card-title">
                        <i class="fa-solid fa-circle-info"></i>
                        Device Info
                    </div>
                    <div class="info-row">
                        <span class="info-label">Address</span>
                        <span class="info-value">${serverInfo.ip}:${serverInfo.port}</span>
                    </div>
                    <div class="info-row">
                        <span class="info-label">OS</span>
                        <span class="info-value">${serverInfo.os}</span>
                    </div>
                    <div class="info-row">
                        <span class="info-label">Hostname</span>
                        <span class="info-value">${serverInfo.host}</span>
                    </div>
                </div>

                <div class="card" style="margin-top: 1.5rem; background: linear-gradient(135deg, rgba(99, 102, 241, 0.1), rgba(168, 85, 247, 0.1)); border-color: var(--primary);">
                    <p style="font-size: 0.85rem; color: var(--text-dim); line-height: 1.5;">
                        <i class="fa-solid fa-bolt" style="color: #fbbf24; margin-right: 0.5rem;"></i>
                        Secure peer-to-peer sharing enabled. Files are served directly from the device.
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
    </div>

    <!-- Preview Modal -->
    <div id="preview-modal" onclick="closePreview(event)">
        <div class="modal-content" onclick="event.stopPropagation()">
            <div class="modal-header">
                <h3 id="preview-title" style="font-size: 1.1rem; color: #fff;">File Name</h3>
                <button onclick="closePreview()" style="background:none; border:none; color:#fff; cursor:pointer; font-size:1.5rem; transition: opacity 0.2s;" onmouseover="this.style.opacity=0.7" onmouseout="this.style.opacity=1">
                    <i class="fa-solid fa-circle-xmark"></i>
                </button>
            </div>
            <div class="preview-body">
                <video id="video-player" controls preload="metadata" playsinline>
                    Your browser does not support the video tag.
                </video>
                <img id="image-preview" src="" alt="Preview">
                <iframe id="pdf-preview" src=""></iframe>
            </div>
        </div>
    </div>

    <script>
        const fileContainer = document.getElementById('file-container');
        const modal = document.getElementById('preview-modal');
        const videoPlayer = document.getElementById('video-player');
        const imagePreview = document.getElementById('image-preview');
        const pdfPreview = document.getElementById('pdf-preview');
        const previewTitle = document.getElementById('preview-title');
        
        function formatBytes(bytes, decimals = 2) {
            if (!+bytes) return '0 Bytes';
            const k = 1024;
            const dm = decimals < 0 ? 0 : decimals;
            const sizes = ['Bytes', 'KB', 'MB', 'GB', 'TB'];
            const i = Math.floor(Math.log(bytes) / Math.log(k));
            return `\${parseFloat((bytes / Math.pow(k, i)).toFixed(dm))} \${sizes[i]}`;
        }

        function getFileType(filename) {
            const ext = filename.split('.').pop().toLowerCase();
            if (['mp4', 'mkv', 'mov', 'webm', 'avi'].includes(ext)) return 'video';
            if (['jpg', 'jpeg', 'png', 'gif', 'webp', 'svg'].includes(ext)) return 'image';
            if (['pdf'].includes(ext)) return 'pdf';
            return 'other';
        }

        function getFileIcon(filename) {
            const ext = filename.split('.').pop().toLowerCase();
            const icons = {
                pdf: 'fa-file-pdf',
                jpg: 'fa-file-image',
                jpeg: 'fa-file-image',
                png: 'fa-file-image',
                webp: 'fa-file-image',
                mp4: 'fa-file-video',
                mkv: 'fa-file-video',
                mov: 'fa-file-video',
                mp3: 'fa-file-audio',
                zip: 'fa-file-zipper',
                rar: 'fa-file-zipper',
                txt: 'fa-file-lines'
            };
            return icons[ext] || 'fa-file';
        }

        async function updateFileList() {
            try {
                const response = await fetch('/filepath');
                const data = await response.json();
                renderFiles(data.paths);
            } catch (error) {
                console.error('Failed to fetch files:', error);
            }
        }

        function openPreview(link, name) {
            const type = getFileType(name);
            previewTitle.innerText = name;
            modal.style.display = 'flex';
            
            // Generate full link relative to current host
            const fullLink = window.location.origin + link;
            
            // Hide all
            videoPlayer.style.display = 'none';
            imagePreview.style.display = 'none';
            pdfPreview.style.display = 'none';
            
            if (type === 'video') {
                videoPlayer.src = fullLink;
                videoPlayer.style.display = 'block';
                videoPlayer.load();
                videoPlayer.play().catch(e => console.log("Autoplay blocked or failed"));
            } else if (type === 'image') {
                imagePreview.src = fullLink;
                imagePreview.style.display = 'block';
            } else if (type === 'pdf') {
                // PDF native preview usually works better
                pdfPreview.src = fullLink;
                pdfPreview.style.display = 'block';
            }
        }

        function closePreview(event) {
            modal.style.display = 'none';
            videoPlayer.pause();
            videoPlayer.src = "";
            imagePreview.src = "";
            pdfPreview.src = "";
        }

        function renderFiles(files) {
            if (files.length === 0) {
                fileContainer.innerHTML = `
                    <div style="grid-column: 1/-1; text-align: center; padding: 4rem 2rem;">
                        <i class="fa-solid fa-folder-open" style="font-size: 4rem; color: var(--text-dim); opacity: 0.3;"></i>
                        <h3 style="margin-top: 1.5rem; font-size: 1.5rem;">Nothing shared yet</h3>
                        <p style="color: var(--text-dim); margin-top: 0.5rem;">Waiting for the host to add files...</p>
                    </div>
                `;
                return;
            }

            fileContainer.innerHTML = files.map(item => {
                const type = getFileType(item.file.name);
                const canPreview = type !== 'other';
                
                let previewThumb = '';
                if (type === 'image') {
                    previewThumb = `<img src="\${item.link}" loading="lazy">`;
                } else {
                    previewThumb = `<i class="fa-solid \${getFileIcon(item.file.name)} icon-overlay"></i>`;
                }

                return `
                    <div class="file-card">
                        <div class="file-preview-thumb">
                            \${previewThumb}
                        </div>
                        <div class="file-info">
                            <div class="file-name" title="\${item.file.name}">\${item.file.name}</div>
                            <div class="file-meta">\${formatBytes(item.file.size)} • \${item.file.fileExt.toUpperCase() || 'FILE'}</div>
                        </div>
                        <div class="actions">
                            \${canPreview ? `
                            <button onclick="openPreview('\${item.link}', '\${item.file.name}')" class="action-btn" title="Stream/View">
                                <i class="fa-solid fa-eye"></i>
                                View
                            </button>
                            ` : ''}
                            <a href="\${item.link}" download="\${item.file.name}" class="action-btn primary">
                                <i class="fa-solid fa-download"></i>
                                Download
                            </a>
                        </div>
                    </div>
                `;
            }).join('');
        }

        // WebSocket for real-time updates
        function connectWS() {
            const protocol = window.location.protocol === 'https:' ? 'wss:' : 'ws:';
            const ws = new WebSocket(`\${protocol}//\${window.location.host}/ws`);

            ws.onmessage = (event) => {
                const data = JSON.parse(event.data);
                if (data.type === 'update') updateFileList();
            };

            ws.onclose = () => setTimeout(connectWS, 3000);
            ws.onopen = () => updateFileList();
        }

        connectWS();
    </script>
</body>
</html>
""";
}
