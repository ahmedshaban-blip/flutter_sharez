import 'package:flutter_sharez/shared/helper/portal_preview_script.dart';

/// The portal's browser script: previews, the file grid, and the WebSocket
/// that redraws it when the sender's file list changes.
const String portalScript = """
$portalPreviewScript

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

        connectWS();""";
