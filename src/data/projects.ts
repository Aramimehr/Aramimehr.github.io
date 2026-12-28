export const projects = [
  {
    id: 1,
    title: "Reddit Temporal Sentiment Analysis",
    category: "NLP / DATA ANALYSIS",
    status: "COMPLETED EXPERIMENT",
    summary: "I collected and analyzed 33,822 Reddit comments from six city communities to see how sentiment and writing patterns change throughout the day.",
    description:
      "A configurable Python pipeline for collecting Reddit comments, classifying sentiment with a pretrained RoBERTa model, and examining hourly activity patterns across six city-based communities. The experiment analyzed 33,822 comments from London, Toronto, New York, Berlin, Paris, and Tokyo (November 1–7, 2025). The night-versus-day comparison did not support a universal increase in negative sentiment at night. Exploratory analysis also found that four communities had their highest average comment length between 02:00 and 04:00 local time. Word-count findings are exploratory and were not tested for statistical significance.",
    technologies: [
      "Python",
      "Pandas",
      "Hugging Face Transformers",
      "RoBERTa",
      "SciPy",
      "Scikit-learn",
      "Matplotlib",
      "Arctic Shift"
    ],
    github: "https://github.com/Aramimehr/reddit-sentiment-analysis",
    demo: ""
  },
  {
    id: 2,
    title: "Offline AI Translator",
    category: "DESKTOP AI / MACHINE TRANSLATION",
    status: "DEVELOPED",
    summary: "A Windows translation utility I built to translate selected text with a keyboard shortcut, without sending it to a translation API.",
    description:
      "A privacy-focused Windows desktop translator that translates selected text through a configurable global keyboard shortcut and displays the result in a lightweight overlay. It runs translation locally after model setup, using Meta's NLLB-200 Distilled 600M model with CTranslate2 INT8 inference for CPU efficiency. The application includes language selection and swapping, system-tray integration, persistent preferences, and an overlay workflow that avoids sending text to external translation APIs.",
    technologies: [
      "Python",
      "PySide6",
      "NLLB-200",
      "CTranslate2",
      "Transformers",
      "SentencePiece",
      "Pyperclip",
      "PyInstaller"
    ],
    github: "https://github.com/Aramimehr/Offline-Translator",
    demo: ""
  },
  {
    id: 3,
    title: "PDF OCR to DOCX",
    category: "DOCUMENT PROCESSING / OCR",
    status: "DEVELOPED",
    summary: "A small tool for turning scanned PDFs into editable Word documents. It supports English and Persian text.",
    description:
      "A lightweight Python utility that converts scanned PDF pages into images, extracts text using Tesseract OCR, and exports the recognized content into an editable Word document. It supports English and Persian through Tesseract language data and allows processing a selected page range.",
    technologies: [
      "Python",
      "Tesseract OCR",
      "PyTesseract",
      "pdf2image",
      "Pillow",
      "python-docx"
    ],
    github: "https://github.com/Aramimehr/pdf-ocr-docx",
    demo: ""
  }
];

