# Sayısal Kontrol: Sürekli ve Ayrık Zamanlı PID Karşılaştırması (MATLAB)

Bu projede, gerçek zamanlı gömülü sistem uygulamalarında (ESP32, PIC, STM32 vb.) kontrolcü tasarımının en kritik aşaması olan **ayrıklaştırma (discretization)** süreci ve **örnekleme periyodunun ($T_s$)** sistem kararlılığı üzerindeki etkisi analiz edilmiştir.

## Metodoloji
* **Tesis Modeli (Plant):** Birinci dereceden DC motor hız transfer fonksiyonu $G(s) = \frac{2}{0.5s + 1}$, Zero-Order Hold (`ZOH`) yöntemi ile ayrıklaştırılmıştır.
* **Kontrolcü Ayrıklaştırma:** Sürekli zamanda tasarlanan PID kontrolcü ($K_p=4.5, K_i=12, K_d=0.15$), **Tustin (Bilinear)** dönüşümü kullanılarak $z$-domenine aktarılmıştır.
* **Karşılaştırma:** Sürekli zaman referans yanıtı ile $T_s = 0.01\text{ s}$ (100 Hz) ve $T_s = 0.12\text{ s}$ (8.3 Hz) örnekleme sürelerindeki basamak yanıtları incelenmiştir.

## Bulgular
* $T_s = 0.01\text{ s}$ örnekleme periyodunda ayrık kontrolcü, sürekli zaman yanıtını neredeyse birebir takip etmiştir.
* Örnekleme süresi $T_s = 0.12\text{ s}$ değerine çıkarıldığında faz gecikmesi artmış, sistemde yüksek aşım (overshoot) ve salınım meydana gelmiştir.

## Simülasyon Sonuçları
![Ayrık PID Karşılaştırma Grafiği](discrete_results.png)
