# Proje Mimarisi

Bu proje, **feature-odaklı** bir klasörleme yaklaşımıyla kurgulanmıştır. Her bir özellik (feature) kendi içinde katmanlara ayrılarak (ör. data/domain/presentation) daha okunabilir, test edilebilir ve sürdürülebilir bir yapı hedeflenir.

## Klasör Yapısı
```
lib/
├── constants/
├── di/
├── enums/
├── features/
│   └── contacts/
│       ├── cubit/
│       ├── data/
│       ├── domain/
│       ├── presentation/
│       │   ├── contacts_screen/
│       │   ├── create_contact_screen/
│       │   ├── profile_contact_screen/
│       │   └── search_contact_screen/
│       └── usecases/
├── routing/
└── utils/

## Klasörlerin Sorumlulukları

**constants/**  
Uygulama genelinde tekrar kullanılan sabit tanımların yer aldığı klasör.

**di/** *(Dependency Injection)*  
Servisler, repository'lerin tek bir noktadan yönetilmesini sağlar.

**enums/**  
Uygulamada kullanılan enum tanımlarının bir arada tutulduğu klasör.

**features/**  
Uygulama özellik ve sayfalarına göre modüler klasör yapısı altında burada toplanır.

**features/contacts/**  
Contacts özelliğine ait tüm kodlar burada yer alır:
- **cubit/**: Ekran durum yönetimi ve iş akışını yöneten state katmanının bulunduğu klasör 
- **data/**: Uygulama özelliğine ait servislerin bulunduğu klasör
- **domain/**: Uygulama özelliğine ait modellerin bulunduğu klasör
- **usecases/**: Fonksiyonların kullanırken ihtiyacı olan bilgilerin model halleri
- **presentation/**: UI katmanı ve ekranlar

**routing/**  
Uygulamadaki sayfa geçişleri ve rota tanımları (navigation) bu alanda toplanır.

**utils/**  
Birden fazla modülde ortak ihtiyaç duyulan yardımcı fonksiyonlar, extension'lar ve tekrar kullanılabilir küçük bileşenler burada konumlanır.
