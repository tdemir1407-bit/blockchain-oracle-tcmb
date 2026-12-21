# blockchain-oracle-tcmb
Blockchain tabanlı TCMB döviz kuru Oracle sistemi ve SQLite deneysel karşılaştırması.
# Blockchain Tabanlı Döviz Kuru Oracle Sistemi

## Projenin Amacı

Bu proje, Türkiye Cumhuriyet Merkez Bankası (TCMB)
tarafından yayımlanan USD ve EUR döviz satış kurlarının
Oracle mekanizması aracılığıyla blockchain ağına
aktarılması, yönetilmesi ve denetlenmesi amacıyla
geliştirilmiştir.

## Kullanılan Teknolojiler

- Python
- Solidity 0.8.20
- Web3.py
- EthereumTesterProvider
- Google Colab
- Gradio
- Pandas
- TCMB XML Servisi
- SQLite

## Uygulamanın Özellikleri

- TCMB üzerinden USD ve EUR kurlarının alınması
- Son yayımlanan kur verisinin kullanılması
- Blockchain üzerinde kur verilerinin saklanması
- Kullanıcı adı ve şifre ile giriş
- Rol bazlı yetkilendirme
- Kur ekleme, güncelleme ve silme
- TCMB kurlarının buton üzerinden güncellenmesi
- Başarılı ve başarısız blockchain işlem
  girişimlerinin kayıt altına alınması
- İşlem geçmişinin görüntülenmesi

## Sistem Mimarisi

TCMB XML → Python Oracle → Web3.py →
Solidity V4 Akıllı Sözleşme → Gradio Arayüzü

## Kullanıcı Yetkileri

| Kullanıcı | Rol |
|---|---|
| tdemir | Yönetici |
| test | Salt okunur |
| test1 | Salt okunur |
| test2 | Salt okunur |

## Deneysel Karşılaştırma

Geliştirilen blockchain uygulaması SQLite
veritabanı ile karşılaştırılmıştır.

| Metrik | Blockchain | SQLite |
|---|---:|---:|
| Ortalama okuma süresi | 28.0393 ms | 0.0373 ms |
| Ortalama yazma süresi | 185.2428 ms | 13.8100 ms |
| Denetim sorgulama süresi | 12760.8659 ms | 5.0185 ms |
| Yetkisiz işlem engelleme | Başarılı | Başarılı |

Okuma ve yazma deneyleri 100 tekrar üzerinden
gerçekleştirilmiştir. Denetim geçmişi sorgulaması
200 kayıt üzerinden tek ölçümle gerçekleştirilmiştir.

Ayrıca denetim kayıtlarının değiştirilebilirliği
incelenmiştir.

## Sınırlamalar

Uygulama yerel EthereumTester test ağı üzerinde
çalışmaktadır. Deney sonuçları gerçek dağıtık
blockchain ağlarının genel performansını temsil
etmemektedir.

SQLite yetki kontrolü uygulama katmanında,
blockchain yetki kontrolü ise uygulama ve
akıllı sözleşme katmanlarında gerçekleştirilmektedir.

## Veri Kaynağı

https://www.tcmb.gov.tr/kurlar/today.xml

## Proje Sahibi

Tuğba Demir

Fenerbahçe Üniversitesi

2026
