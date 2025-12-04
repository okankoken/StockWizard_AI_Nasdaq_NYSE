# 📈 StockWizard_AI - Nasdaq/NYSE

Nasdaq ve NYSE hisseleri için **veri toplama → hesaplama → görselleştirme → sohbet** zinciri sunan uçtan uca bir mini platform. Yahoo Finance API'den veri çeker, SQLite ile saklar, Gemini AI ile Türkçe finans asistanı sunar ve Streamlit arayüzü ile görselleştirir.

## 🚀 Kullanılan Teknolojiler

- **Yahoo Finance API**: US hisse senedi verileri
- **SQLite**: Hafif veritabanı çözümü
- **Gemini AI**: Google'ın LLM modeli (Türkçe asistan)
- **Streamlit**: Web UI framework
- **FastAPI**: Backend API framework
- **Google CSE**: Haber arama motoru

## 📁 Proje Dizini

```
StockWizard_AI_Nasdaq_NYSE/
├── backend/
│   └── ai_server.py                    # FastAPI backend server
├── data/
│   ├── movers.db                       # SQLite veritabanı (oluşturulacak)
│   └── symbols_us.txt                  # US hisse sembolleri
├── fetch/
│   ├── compute.py                      # Getiri hesaplamaları
│   └── prices.py                       # Fiyat verisi çekme
├── ui/
│   ├── app.py                          # Streamlit uygulaması
│   └── news.py                         # Haber arama modülü
├── run.sh                              # Başlatma scripti
├── setup.sh                            # Kurulum scripti
├── requirements.txt                    # Bağımlılıklar
└── .env.example                        # Ortam değişkenleri örneği
```

## ⚙️ Kurulum

1.  **Kurulum Scriptini Çalıştırın:**
    ```bash
    bash setup.sh
    ```

2.  **.env Dosyasını Düzenleyin:**
    `.env` dosyasını açın ve API anahtarlarınızı girin:
    - `GOOGLE_API_KEY`: Gemini API anahtarı
    - `GOOGLE_CSE_KEY`: Google Custom Search API anahtarı
    - `GOOGLE_CSE_ID`: Search Engine ID

3.  **Çalıştırın:**
    ```bash
    bash run.sh
    ```

## 🚀 Sistem Akışı

1.  **Veri Toplama**: `fetch/prices.py` ile `data/symbols_us.txt` listesindeki hisselerin verileri çekilir.
2.  **Hesaplama**: `fetch/compute.py` ile getiriler ve istatistikler hesaplanır.
3.  **Backend**: `backend/ai_server.py` ile AI servisi başlatılır.
4.  **UI**: `ui/app.py` ile Streamlit arayüzü açılır.

## ⚠️ Yasal Uyarı
Bu proje yatırım tavsiyesi değildir.
