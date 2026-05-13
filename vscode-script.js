document.addEventListener('DOMContentLoaded', function() {
    // Part 1: Command palette blur effect (your existing code)
    const checkElement = setInterval(() => {
        const commandDialog = document.querySelector(".quick-input-widget");
        if (commandDialog) {
            // Apply the blur effect immediately if the command dialog is visible
            if (commandDialog.style.display !== "none") {
                runMyScript();
            }
            // Create a DOM observer to 'listen' for changes in element's attribute
            const observer = new MutationObserver((mutations) => {
                mutations.forEach((mutation) => {
                    if (mutation.type === 'attributes' && mutation.attributeName === 'style') {
                        if (commandDialog.style.display === 'none') {
                            handleEscape();
                        } else {
                            // If the command palette is in the DOM but not hidden, show the backdrop blur
                            runMyScript();
                        }
                    }
                });
            });

            observer.observe(commandDialog, { attributes: true });

            // Clear the interval once the observer is set
            clearInterval(checkElement);
        } else {
            console.log("Command dialog not found yet. Retrying...");
        }
    }, 500); // Check every 500ms

    // Execute when command palette was launched
    document.addEventListener('keydown', function(event) {
        if ((event.metaKey || event.ctrlKey) && event.key === 'p') {
            event.preventDefault();
            runMyScript();
        } else if (event.key === 'Escape' || event.key === 'Esc') {
            event.preventDefault();
            handleEscape();
        }
    });

    // Ensure the escape key event listener is at the document level
    document.addEventListener('keydown', function(event) {
        if (event.key === 'Escape' || event.key === 'Esc') {
            handleEscape();
        }
    }, true);

    function runMyScript() {
        const targetDiv = document.querySelector(".monaco-workbench");

        // Remove existing element if it already exists
        const existingElement = document.getElementById("command-blur");
        if (existingElement) {
            existingElement.remove();
        }

        // Create and configure the new element
        const newElement = document.createElement("div");
        newElement.setAttribute('id', 'command-blur');
        newElement.classList.add('command-blur-layer');

        newElement.addEventListener('click', function() {
            newElement.remove();
        });

        // Append the new element as a child of the targetDiv
        targetDiv.appendChild(newElement);
    }

    // Remove the backdrop blur from the DOM when esc key is pressed
    function handleEscape() {
        const element = document.getElementById("command-blur");
        if (element) {
            element.click();
        }
    }

    // Part 2: Add tab effects and animations

    // Add styles for animations and effects
    const styleElement = document.createElement('style');
    styleElement.textContent = `
        :root {
            --vscode-accent: #00bba7;
            --vscode-accent-muted: #005f5a;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-5px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @keyframes fadeOut {
            from { opacity: 1; transform: translateY(0); }
            to { opacity: 0; transform: translateY(-5px); }
        }

        @keyframes tabPulse {
            0% { box-shadow: 0 2px 8px rgba(0, 0, 0, 0.25); }
            50% { box-shadow: 0 2px 12px color-mix(in srgb, var(--vscode-accent) 40%, transparent); }
            100% { box-shadow: 0 2px 8px rgba(0, 0, 0, 0.25); }
        }

        @keyframes indicatorPulse {
            0% { width: 30%; }
            50% { width: 40%; }
            100% { width: 30%; }
        }

        @keyframes commandBlurIn {
            from { opacity: 0; backdrop-filter: blur(0); }
            to { opacity: 1; backdrop-filter: blur(8px); }
        }

        .command-blur-layer {
            animation: commandBlurIn 0.18s ease-out;
        }

        /* Smooth tab transitions */
        .tab {
            animation: fadeIn 0.25s ease-out;
            transition: all 0.2s ease !important;
        }

        /* Tab opening animation */
        .tab.opening {
            animation: fadeIn 0.3s ease-out;
        }

        /* Tab closing animation */
        .tab.closing {
            animation: fadeOut 0.2s ease-in;
        }

        /* Active tab highlighting */
        .tab.active::after, .tab.selected::after {
            transition: all 0.3s ease !important;
        }

        /* Tab hover effect enhancement */
        .tab:hover:not(.active):not(.selected) {
            transform: translateY(-1px);
        }

        /* Smooth scrolling for editor */
        .monaco-scrollable-element {
            scroll-behavior: smooth;
        }
    `;

    // Append animations to head
    document.head.appendChild(styleElement);

    // Check for editor and apply tab effects
    const checkEditor = setInterval(() => {
        const editor = document.querySelector('.monaco-workbench');
        if (editor) {
            // Apply smooth scrolling to editor elements
            const scrollContainers = editor.querySelectorAll('.monaco-scrollable-element');
            scrollContainers.forEach(container => {
                if ('scrollBehavior' in document.documentElement.style) {
                    container.style.scrollBehavior = 'smooth';
                }
            });

            // Add tab observer to apply animations to newly created tabs
            const tabsContainer = editor.querySelector('.tabs-container');
            if (tabsContainer) {
                const tabObserver = new MutationObserver((mutations) => {
                    mutations.forEach(mutation => {
                        if (mutation.type === 'childList' && mutation.addedNodes.length > 0) {
                            mutation.addedNodes.forEach(node => {
                                if (node.classList && node.classList.contains('tab')) {
                                    node.classList.add('opening');
                                    setTimeout(() => {
                                        node.classList.remove('opening');
                                    }, 300);
                                }
                            });
                        }
                    });
                });

                tabObserver.observe(tabsContainer, {
                    childList: true,
                    subtree: true
                });

                // Add pulse effect to active tab
                setInterval(() => {
                    const activeTab = editor.querySelector('.tab.active');
                    if (activeTab) {
                        // Pulse the tab shadow
                        activeTab.style.animation = 'tabPulse 3s infinite';

                        // Pulse the indicator line
                        const indicator = activeTab.querySelector('.tab.active::after');
                        if (indicator) {
                            indicator.style.animation = 'indicatorPulse 3s infinite';
                        }
                    }
                }, 500);

                // Add click effect to tabs
                tabsContainer.addEventListener('click', (e) => {
                    const clickedTab = e.target.closest('.tab');
                    if (clickedTab) {
                        // Create ripple effect
                        const ripple = document.createElement('div');
                        ripple.style.cssText = `
                            position: absolute;
                            background: color-mix(in srgb, var(--vscode-accent) 18%, transparent);
                            border-radius: 50%;
                            transform: scale(0);
                            animation: ripple 0.6s linear;
                            pointer-events: none;
                        `;

                        // Calculate position
                        const rect = clickedTab.getBoundingClientRect();
                        const size = Math.max(rect.width, rect.height);
                        const x = e.clientX - rect.left - size / 2;
                        const y = e.clientY - rect.top - size / 2;

                        ripple.style.width = ripple.style.height = `${size}px`;
                        ripple.style.left = `${x}px`;
                        ripple.style.top = `${y}px`;

                        clickedTab.appendChild(ripple);

                        setTimeout(() => {
                            ripple.remove();
                        }, 600);
                    }
                });
            }

            // Add additional ripple effect style
            const rippleStyle = document.createElement('style');
            rippleStyle.textContent = `
                @keyframes ripple {
                    to {
                        transform: scale(4);
                        opacity: 0;
                    }
                }
            `;
            document.head.appendChild(rippleStyle);

            clearInterval(checkEditor);
        }
    }, 500);
});
