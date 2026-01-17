# Drawly

## Архитектура

```
core/providers/ **Управление состоянием провайдеры**
core/services/  **Сервисы**
core/utils/     **Утилиты**  
сore/theme/     **Тема и стили**
core/widgets/   **Компоненты**
features/auth/  **Экран входа**
features/registration/   **Экран регистрации**
features/main/           **Галерея изображений**
features/painter/        **Холст рисования**
features/splash/         **Splash Screen**
```

## Технологии

### firebase_core - инициализация Firebase
### firebase_auth - аутентификация email/password
### cloud_firestore - хранение изображений и метаданных

### Provider - управление состоянием

### flutter_svg - векторные иконки
### shimmer - скелетоны загрузки
### image_painter - холст для рисования

### image_picker - импорт из галереи
### share_plus - нативный Share
### image_gallery_saver - сохранение в галерею
### flutter_local_notifications - локальные уведомления
### connectivity_plus - проверка интернета
