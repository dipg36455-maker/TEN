    <div class="disclaimer-box">
        <p>
            <span class="disclaimer-icon">⚠️</span>
            <span>This analysis is for general skin care awareness only and is not medical advice. Consult a dermatologist for professional skin care.</span>
        </p>
    </div>

    <main>
        <section class="upload-area" id="upload-area">
            <div class="upload-icon">📷</div>
            <h2>Upload Skin Photo</h2>
            <p class="upload-text">Choose a clear, well-lit photo of your face or skin area</p>
            
            <label for="file-input" class="upload-btn">Choose Image</label>
            <input type="file" id="file-input" accept="image/*">
            <p style="margin-top: 10px; color: #95a5a6;">or drag and drop here</p>
            
            <div class="image-preview" id="image-preview">
                <img class="preview-img" id="preview-img" src="" alt="Preview">
            </div>
            
            <button class="analyze-btn" id="analyze-btn">Analyze Skin</button>
        </section>

        <div class="loading" id="loading">
            <div class="spinner"></div>
            <p>Simulating AI analysis...</p>
        </div>

        <section class="results" id="results">
            <div class="result-card">
                <h3 class="result-title">
                    <span>📋</span> Skin Type Analysis
                </h3>
                <div class="skin-type-badge" id="skin-type">Normal</div>
                <p id="skin-desc">Your skin appears balanced with moderate hydration and oil production.</p>
            </div>

            <div class="result-card">
                <h3 class="result-title">
                    <span>🔍</span> Observed Characteristics
                </h3>
                <div class="characteristics" id="characteristics">
                    <!-- Filled by JavaScript -->
                </div>
            </div>

            <div class="result-card">
                <h3 class="result-title">
                    <span>💡</span> General Skincare Suggestions
                </h3>
                <ul class="suggestions-list" id="suggestions">
                    <!-- Filled by JavaScript -->
                </ul>
            </div>

            <div class="disclaimer-box" style="margin-top: 20px;">
                <p>
                    <span class="disclaimer-icon">💡</span>
                    <span>These are general suggestions. Individual skin needs vary. Always patch test new products.</span>
                </p>
            </div>

            <div style="text-align: center; margin-top: 30px;">
                <button class="reset-btn" id="reset-btn">Scan Another Photo</button>
            </div>
        </section>
    </main>

    <footer>
        <p>AI Skin Scan Demo • Educational Purpose Only</p>
        <p style="margin-top: 5px; font-size: 0.85rem;">Results are simulated based on sample patterns</p>
    </footer>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const fileInput = document.getElementById('file-input');
        const uploadArea = document.getElementById('upload-area');
        const previewContainer = document.getElementById('image-preview');
        const previewImg = document.getElementById('preview-img');
        const analyzeBtn = document.getElementById('analyze-btn');
        const loading = document.getElementById('loading');
        const resultsSection = document.getElementById('results');
        const skinTypeElement = document.getElementById('skin-type');
        const skinDescElement = document.getElementById('skin-desc');
        const characteristicsElement = document.getElementById('characteristics');
        const suggestionsElement = document.getElementById('suggestions');
        const resetBtn = document.getElementById('reset-btn');

        // Skin type data for simulation
        const skinTypes = [
            {
                type: "Normal",
                desc: "Your skin appears balanced with moderate hydration and oil production.",
                characteristics: ["Good hydration balance", "Minimal visible pores", "Even skin tone", "Smooth texture"]
            },
            {
                type: "Oily",
                desc: "Your skin shows increased oil production, particularly in the T-zone area.",
                characteristics: ["Shiny appearance", "Visible pores", "Prone to excess oil", "Thick skin texture"]
            },
            {
                type: "Dry",
                desc: "Your skin appears to need more hydration and shows signs of moisture loss.",
                characteristics: ["Flaky patches", "Tight feeling", "Dull appearance", "Fine lines more visible"]
            },
            {
                type: "Combination",
                desc: "Your skin shows different characteristics in different areas (oily T-zone, dry cheeks).",
                characteristics: ["Oily T-zone", "Dry cheeks", "Mixed pore visibility", "Uneven texture"]
            }
        ];

        // Skincare suggestions based on skin type
        const suggestions = {
            "Normal": [
                { icon: "🧼", text: "Gentle cleanser twice daily" },
                { icon: "💧", text: "Lightweight moisturizer with SPF 30+" },
                { icon: "🌙", text: "Night cream with antioxidants" }
            ],
            "Oily": [
                { icon: "🧼", text: "Oil-free, foaming cleanser" },
                { icon: "💧", text: "Oil-free, non-comedogenic moisturizer" },
                { icon: "☀️", text: "Mattifying sunscreen SPF 30+" }
            ],
            "Dry": [
                { icon: "🧼", text: "Creamy, hydrating cleanser" },
                { icon: "💧", text: "Rich moisturizer with ceramides" },
                { icon: "☀️", text: "Moisturizing sunscreen SPF 30+" }
            ],
            "Combination": [
                { icon: "🧼", text: "Balancing gel cleanser" },
                { icon: "💧", text: "Light moisturizer, heavier on dry areas" },
                { icon: "☀️", text: "Non-comedogenic sunscreen SPF 30+" }
            ]
        };

        // Additional characteristics for variety
        const allCharacteristics = [
            { name: "Dryness Level", icon: "💧", classes: "char-1" },
            { name: "Oiliness", icon: "🛢️", classes: "char-2" },
            { name: "Uneven Tone", icon: "🎨", classes: "char-3" },
            { name: "Pore Visibility", icon: "🔍", classes: "char-4" }
        ];

        // Drag and drop functionality
        uploadArea.addEventListener('dragover', (e) => {
            e.preventDefault();
            uploadArea.classList.add('drag-over');
        });

        uploadArea.addEventListener('dragleave', () => {
            uploadArea.classList.remove('drag-over');
        });

        uploadArea.addEventListener('drop', (e) => {
            e.preventDefault();
            uploadArea.classList.remove('drag-over');
            
            if (e.dataTransfer.files.length) {
                handleImageUpload(e.dataTransfer.files[0]);
            }
        });

        // File input change
        fileInput.addEventListener('change', () => {
            if (fileInput.files && fileInput.files[0]) {
                handleImageUpload(fileInput.files[0]);
            }
        });

        // Handle image upload
        function handleImageUpload(file) {
            if (!file.type.match('image.*')) {
                alert('Please select an image file (JPEG, PNG, etc.)');
                return;
            }

            const reader = new FileReader();
            
            reader.onload = function(e) {
                previewImg.src = e.target.result;
                previewContainer.style.display = 'block';
                analyzeBtn.style.display = 'inline-block';
                
                // Scroll to analyze button on mobile
                if (window.innerWidth < 768) {
                    analyzeBtn.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
                }
            };
            
            reader.readAsDataURL(file);
        }

        // Analyze button click
        analyzeBtn.addEventListener('click', () => {
            if (!previewImg.src) {
                alert('Please upload an image first');
                return;
            }

            // Show loading
            loading.style.display = 'block';
            analyzeBtn.style.display = 'none';

            // Simulate AI processing (2 seconds delay)
            setTimeout(() => {
                loading.style.display = 'none';
                
                // Randomly select a skin type for demo
                const randomIndex = Math.floor(Math.random() * skinTypes.length);
                const selectedType = skinTypes[randomIndex];
                
                // Update skin type display
                skinTypeElement.textContent = selectedType.type;
                skinTypeElement.className = 'skin-type-badge skin-type-' + selectedType.type.toLowerCase();
                skinDescElement.textContent = selectedType.desc;
                
                // Update characteristics
                characteristicsElement.innerHTML = '';
                allCharacteristics.forEach((char, index) => {
                    const randomLevel = Math.floor(Math.random() * 5) + 1; // 1-5
                    const charDiv = document.createElement('div');
                    charDiv.className = 'char-item';
                    charDiv.innerHTML = `
                        <div class="char-icon ${char.classes}">${char.icon}</div>
                        <div>
                            <strong>${char.name}</strong>
                            <div style="margin-top: 5px; color: #7f8c8d;">
                                Level: ${'★'.repeat(randomLevel)}${'☆'.repeat(5-randomLevel)}
                            </div>
                        </div>
                    `;
                    characteristicsElement.appendChild(charDiv);
                });
                
                // Update suggestions
                suggestionsElement.innerHTML = '';
                suggestions[selectedType.type].forEach(item => {
                    const li = document.createElement('li');
                    li.innerHTML = `<span class="suggest-icon">${item.icon}</span> ${item.text}`;
                    suggestionsElement.appendChild(li);
                });
                
                // Show results
                resultsSection.style.display = 'block';
                resultsSection.scrollIntoView({ behavior: 'smooth' });
            }, 2000);
        });

        // Reset button
        resetBtn.addEventListener('click', () => {
            // Reset everything
            previewImg.src = '';
            previewContainer.style.display = 'none';
            analyzeBtn.style.display = 'none';
            resultsSection.style.display = 'none';
            fileInput.value = '';
            
            // Scroll to top
            window.scrollTo({ top: 0, behavior: 'smooth' });
        });

        // Initialize with sample data for preview (optional)
        // Uncomment next line to pre-load a sample skin type on page load
        // skinTypeElement.className = 'skin-type-badge skin-type-normal';
    });
</script> TEN.APP
