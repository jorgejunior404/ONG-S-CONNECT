# 🐾 ONGs Connect — MVP

> Conectando ONGs de proteção animal com doadores, adotantes e voluntários.

---

## 📁 Estrutura de Pastas

```
lib/
├── main.dart                        # Entry point
│
├── core/                            # Núcleo — independente de feature
│   ├── constants/
│   │   └── app_constants.dart       # URLs, chaves, listas
│   ├── theme/
│   │   └── app_theme.dart           # Material Design 3 — roxo/preto
│   ├── utils/
│   │   └── app_router.dart          # go_router — todas as rotas
│   └── widgets/
│       ├── main_scaffold.dart       # Scaffold + BottomNavigationBar
│       └── app_widgets.dart         # GradientButton, AnimalCard, AppTextField, InfoChip…
│
├── features/                        # Feature-first
│   ├── auth/
│   │   └── presentation/screens/
│   │       ├── login_screen.dart
│   │       └── register_screen.dart
│   │
│   ├── animals/
│   │   └── presentation/screens/
│   │       ├── animals_screen.dart       # Listagem + busca + filtros
│   │       └── animal_detail_screen.dart # Detalhes + Contato + Doação
│   │
│   └── profile/
│       └── presentation/screens/
│           └── profile_screen.dart       # Perfil + edição + logout
│
└── shared/                          # Compartilhado entre features
    ├── models/
    │   ├── animal_model.dart
    │   └── user_profile_model.dart
    └── services/
        └── supabase_service.dart    # Acesso central ao Supabase

supabase/
└── schema.sql                       # Schema completo + RLS + dados de exemplo
```

---

## 🚀 Como Rodar

### 1. Pré-requisitos
- Flutter SDK ≥ 3.0.0
- Conta no [Supabase](https://supabase.com) (free tier)

### 2. Criar projeto no Supabase
1. Acesse [supabase.com](https://supabase.com) → New Project
2. Vá em **SQL Editor** → cole o conteúdo de `supabase/schema.sql` → Run
3. Vá em **Storage** → crie os buckets:
   - `animal-images` (Public)
   - `avatars` (Public)

### 3. Configurar credenciais
Abra `lib/core/constants/app_constants.dart` e substitua:

```dart
static const String supabaseUrl     = 'https://SEU_PROJETO.supabase.co';
static const String supabaseAnonKey = 'SUA_ANON_KEY_AQUI';
```

> Encontre os valores em: **Supabase → Settings → API**

### 4. Instalar dependências e rodar

```bash
flutter pub get
flutter run
```

---

## ✨ Funcionalidades do MVP

| Feature | Status |
|---|---|
| Login / Cadastro (email+senha) | ✅ |
| Recuperação de senha | ✅ |
| Listagem de animais paginada | ✅ |
| Busca por nome | ✅ |
| Filtro por espécie | ✅ |
| Pull-to-refresh | ✅ |
| Scroll infinito | ✅ |
| Detalhes do animal | ✅ |
| Galeria de fotos (swipe) | ✅ |
| Botão de contato (WhatsApp) | ✅ |
| Botão de doação (link externo) | ✅ |
| Perfil do usuário | ✅ |
| Edição de perfil | ✅ |
| Loading shimmer | ✅ |
| Tratamento de erros | ✅ |
| Tema escuro roxo/preto | ✅ |

---

## 🗄️ Banco de Dados (Supabase)

### Tabelas
- **profiles** — Perfis de usuários (sincronizado com auth.users via trigger)
- **ngos** — Organizações parceiras
- **animals** — Animais disponíveis
- **donations** — Registro de doações (estrutura pronta)

### Segurança (RLS)
- Animais e ONGs são públicos (qualquer um lê)
- Perfis: usuário lê/edita apenas o próprio
- Doações: usuário vê apenas as suas

---

## 🔮 Próximos Passos

### Curto prazo
- [ ] Upload de avatar do usuário (Supabase Storage)
- [ ] Favoritar animais (tabela `favorites`)
- [ ] Notificações push (Supabase Realtime)
- [ ] Tela de cadastro de animal (para admins de ONG)

### Médio prazo
- [ ] Autenticação social (Google, Apple)
- [ ] Sistema de agendamento de visitas
- [ ] Chat interno ONG ↔ adotante
- [ ] Integração com gateway de pagamento (PIX nativo)
- [ ] Filtros avançados (raça, porte, cidade)

### Longo prazo
- [ ] App para ONGs (dashboard de gestão)
- [ ] Mapa de animais por localização
- [ ] Sistema de avaliação pós-adoção
- [ ] Relatórios e métricas para ONGs

---

## 🛠️ Stack

| Camada | Tecnologia |
|---|---|
| Frontend | Flutter 3 + Material Design 3 |
| Backend | Supabase (Auth + Database + Storage) |
| Navegação | go_router |
| Estado | StatefulWidget (pronto para Riverpod) |
| Imagens | cached_network_image + shimmer |
| HTTP externo | url_launcher |
| Fontes | Google Fonts (Plus Jakarta Sans) |

---

## 📝 Notas de Arquitetura

- **Feature-first**: cada feature é isolada em sua própria pasta
- **Serviço centralizado**: `SupabaseService` é o único ponto de acesso ao backend
- **Componentes reutilizáveis**: `app_widgets.dart` contém o design system completo
- **Tipagem forte**: modelos com `fromJson/toJson` e `copyWith`
- **Sem over-engineering**: sem Bloc/Cubit no MVP — fácil de adicionar depois
