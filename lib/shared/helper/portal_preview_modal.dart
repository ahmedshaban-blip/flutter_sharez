/// The hidden modal the portal opens to stream a file before downloading it.
const String portalPreviewModal = """    <!-- Preview Modal -->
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
    </div>""";
