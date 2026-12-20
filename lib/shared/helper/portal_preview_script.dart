/// The portal script's first half: element handles, the byte formatter, file
/// type detection, and the preview modal's open and close.
const String portalPreviewScript = """    <script>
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
        }""";
