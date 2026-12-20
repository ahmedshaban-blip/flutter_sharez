/// Portal styles, part 3.
const String portalModalStyles = '''
        
        .action-btn.primary {
            background: var(--primary);
            border: none;
        }

        .action-btn:hover {
            background: rgba(255, 255, 255, 0.1);
            border-color: var(--primary);
        }

        .action-btn.primary:hover {
            background: #4f46e5;
            box-shadow: 0 4px 12px var(--primary-glow);
            transform: translateY(-2px);
        }

        /* Preview Modal */
        #preview-modal {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.9);
            backdrop-filter: blur(12px);
            z-index: 1000;
            display: none;
            align-items: center;
            justify-content: center;
            padding: 2rem;
        }

        .modal-content {
            width: 100%;
            max-width: 1100px;
            height: 90vh;
            background: #000;
            border-radius: 24px;
            overflow: hidden;
            box-shadow: 0 0 100px rgba(0,0,0,0.8);
            position: relative;
            display: flex;
            flex-direction: column;
        }

        .modal-header {
            padding: 1.25rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #0f1e26;
            border-bottom: 1px solid var(--border);
        }

        .preview-body {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #000;
            overflow: auto;
        }

        #video-player, #image-preview, #pdf-preview {
            max-width: 100%;
            max-height: 100%;
            display: none;
        }
        
        #pdf-preview {
            width: 100%;
            height: 100%;
            border: none;
        }

        @keyframes fadeInDown {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        @keyframes fadeInLeft {
            from { opacity: 0; transform: translateX(-20px); }
            to { opacity: 1; transform: translateX(0); }
        }
        @keyframes pulse {
            0% { box-shadow: 0 0 0 0 rgba(34, 197, 94, 0.7); }
            70% { box-shadow: 0 0 0 10px rgba(34, 197, 94, 0); }
            100% { box-shadow: 0 0 0 0 rgba(34, 197, 94, 0); }
        }
''';
