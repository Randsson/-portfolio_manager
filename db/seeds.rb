# Seeds para Portfolio Manager - Dados de desenvolvimento
# Execute com: bin/rails db:seed

puts "🌱 Iniciando seeds do Portfolio Manager..."

# Limpar dados existentes (apenas em desenvolvimento)
if Rails.env.development?
  puts "🧹 Limpando dados existentes..."
  Experience.destroy_all
  Project.destroy_all
  Skill.destroy_all
  User.destroy_all
end

# Criar usuários de teste
puts "👥 Criando usuários..."

users = [
  {
    name: "Ana Silva",
    email: "ana.silva@email.com",
    password: "123456",
    bio: "Desenvolvedora Full Stack apaixonada por Ruby on Rails e React. Especialista em criar aplicações web modernas e escaláveis."
  },
  {
    name: "Carlos Santos",
    email: "carlos.santos@email.com",
    password: "123456",
    bio: "Desenvolvedor Frontend com foco em JavaScript, TypeScript e frameworks modernos. Amante de UX/UI design."
  },
  {
    name: "Maria Oliveira",
    email: "maria.oliveira@email.com",
    password: "123456",
    bio: "Desenvolvedora Mobile especializada em React Native e Flutter. Criando apps que fazem a diferença na vida das pessoas."
  },
  {
    name: "João Costa",
    email: "joao.costa@email.com",
    password: "123456",
    bio: "Desenvolvedor Backend com expertise em Node.js, Python e arquiteturas de microserviços. Focado em performance e escalabilidade."
  },
  {
    name: "Fernanda Lima",
    email: "fernanda.lima@email.com",
    password: "123456",
    bio: "Desenvolvedora DevOps e Cloud Engineer. Especialista em AWS, Docker, Kubernetes e automação de processos de CI/CD."
  }
]

created_users = users.map do |user_data|
  User.create!(user_data)
end

# Anexar avatares aos usuários
puts "📸 Anexando avatares..."

avatar_files = {
  created_users[0] => "public/avatars/ana.jpg",
  created_users[1] => "public/avatars/carlos.jpg", 
  created_users[2] => "public/avatars/maria.jpg",
  created_users[3] => "public/avatars/joao.jpg",
  created_users[4] => "public/avatars/fernanda.jpg"
}

avatar_files.each do |user, file_path|
  if File.exist?(file_path)
    user.avatar.attach(
      io: File.open(file_path),
      filename: File.basename(file_path),
      content_type: 'image/jpeg'
    )
  end
end

puts "✅ #{created_users.count} usuários criados"

# Criar habilidades para cada usuário
puts "🎯 Criando habilidades..."

skills_data = [
  # Ana Silva - Full Stack
  { user: created_users[0], name: "Ruby on Rails", level: 5 },
  { user: created_users[0], name: "React", level: 4 },
  { user: created_users[0], name: "JavaScript", level: 5 },
  { user: created_users[0], name: "PostgreSQL", level: 4 },
  { user: created_users[0], name: "Docker", level: 3 },
  { user: created_users[0], name: "Git", level: 5 },
  
  # Carlos Santos - Frontend
  { user: created_users[1], name: "JavaScript", level: 5 },
  { user: created_users[1], name: "TypeScript", level: 5 },
  { user: created_users[1], name: "React", level: 5 },
  { user: created_users[1], name: "Vue.js", level: 4 },
  { user: created_users[1], name: "CSS/SCSS", level: 5 },
  { user: created_users[1], name: "Figma", level: 4 },
  
  # Maria Oliveira - Mobile
  { user: created_users[2], name: "React Native", level: 5 },
  { user: created_users[2], name: "Flutter", level: 4 },
  { user: created_users[2], name: "Dart", level: 4 },
  { user: created_users[2], name: "JavaScript", level: 4 },
  { user: created_users[2], name: "Firebase", level: 3 },
  { user: created_users[2], name: "App Store", level: 4 },
  
  # João Costa - Backend
  { user: created_users[3], name: "Node.js", level: 5 },
  { user: created_users[3], name: "Python", level: 4 },
  { user: created_users[3], name: "MongoDB", level: 4 },
  { user: created_users[3], name: "Redis", level: 3 },
  { user: created_users[3], name: "AWS", level: 4 },
  { user: created_users[3], name: "Docker", level: 5 },
  
  # Fernanda Lima - DevOps
  { user: created_users[4], name: "AWS", level: 5 },
  { user: created_users[4], name: "Docker", level: 5 },
  { user: created_users[4], name: "Kubernetes", level: 4 },
  { user: created_users[4], name: "Terraform", level: 4 },
  { user: created_users[4], name: "Jenkins", level: 3 },
  { user: created_users[4], name: "Linux", level: 5 }
]

skills_data.each do |skill_data|
  Skill.create!(skill_data)
end

puts "✅ #{skills_data.count} habilidades criadas"

# Criar experiências profissionais
puts "💼 Criando experiências profissionais..."

experiences_data = [
  # Ana Silva
  {
    user: created_users[0],
    company: "TechCorp Solutions",
    position: "Desenvolvedora Full Stack Sênior",
    start_date: Date.new(2022, 3, 1),
    end_date: nil,
    current: true,
    description: "Lidero o desenvolvimento de aplicações web complexas usando Ruby on Rails e React. Responsável por arquitetar soluções escaláveis e mentorar desenvolvedores júnior."
  },
  {
    user: created_users[0],
    company: "StartupXYZ",
    position: "Desenvolvedora Full Stack",
    start_date: Date.new(2020, 6, 1),
    end_date: Date.new(2022, 2, 28),
    current: false,
    description: "Desenvolvi e mantive aplicações web do zero, trabalhando com equipe ágil e implementando boas práticas de desenvolvimento."
  },
  
  # Carlos Santos
  {
    user: created_users[1],
    company: "DesignTech Agency",
    position: "Desenvolvedor Frontend Sênior",
    start_date: Date.new(2021, 9, 1),
    end_date: nil,
    current: true,
    description: "Especialista em criar interfaces de usuário modernas e responsivas. Trabalho com React, TypeScript e colaboro diretamente com designers para implementar designs pixel-perfect."
  },
  {
    user: created_users[1],
    company: "WebStudio Pro",
    position: "Desenvolvedor Frontend",
    start_date: Date.new(2019, 1, 1),
    end_date: Date.new(2021, 8, 31),
    current: false,
    description: "Desenvolvi sites e aplicações web para diversos clientes, sempre focando na experiência do usuário e performance."
  },
  
  # Maria Oliveira
  {
    user: created_users[2],
    company: "MobileFirst Inc",
    position: "Desenvolvedora Mobile Sênior",
    start_date: Date.new(2021, 4, 1),
    end_date: nil,
    current: true,
    description: "Lidero o desenvolvimento de aplicativos móveis nativos e híbridos. Especialista em React Native e Flutter, com foco em performance e UX mobile."
  },
  {
    user: created_users[2],
    company: "AppCraft",
    position: "Desenvolvedora Mobile",
    start_date: Date.new(2019, 8, 1),
    end_date: Date.new(2021, 3, 31),
    current: false,
    description: "Desenvolvi aplicativos móveis para iOS e Android, trabalhando com equipes multidisciplinares e seguindo metodologias ágeis."
  },
  
  # João Costa
  {
    user: created_users[3],
    company: "CloudScale Systems",
    position: "Arquiteto de Software Sênior",
    start_date: Date.new(2020, 1, 1),
    end_date: nil,
    current: true,
    description: "Arquiteto soluções de backend escaláveis usando Node.js e Python. Responsável por definir arquiteturas de microserviços e otimizar performance de APIs."
  },
  {
    user: created_users[3],
    company: "DataFlow Corp",
    position: "Desenvolvedor Backend",
    start_date: Date.new(2018, 3, 1),
    end_date: Date.new(2019, 12, 31),
    current: false,
    description: "Desenvolvi APIs RESTful e integrações com bancos de dados. Trabalhei com Node.js, MongoDB e implementei sistemas de cache com Redis."
  },
  
  # Fernanda Lima
  {
    user: created_users[4],
    company: "CloudOps Solutions",
    position: "DevOps Engineer Sênior",
    start_date: Date.new(2021, 1, 1),
    end_date: nil,
    current: true,
    description: "Lidero a implementação de pipelines de CI/CD e infraestrutura como código. Especialista em AWS, Docker e Kubernetes, garantindo alta disponibilidade e escalabilidade."
  },
  {
    user: created_users[4],
    company: "TechInfra Ltd",
    position: "DevOps Engineer",
    start_date: Date.new(2019, 6, 1),
    end_date: Date.new(2020, 12, 31),
    current: false,
    description: "Implementei e mantive infraestrutura cloud, automatizei processos de deploy e monitorei performance de aplicações em produção."
  }
]

experiences_data.each do |exp_data|
  Experience.create!(exp_data)
end

puts "✅ #{experiences_data.count} experiências criadas"

# Criar projetos para cada usuário
puts "🚀 Criando projetos..."

projects_data = [
  # Ana Silva - Projetos
  {
    user: created_users[0],
    title: "E-commerce Platform",
    description: "Plataforma completa de e-commerce desenvolvida com Ruby on Rails e React. Inclui sistema de pagamentos, gestão de estoque, painel administrativo e API RESTful. Implementei funcionalidades como carrinho de compras, sistema de avaliações e relatórios de vendas.",
    technologies: "Ruby on Rails, React, PostgreSQL, Redis, Stripe API, Docker",
    github_url: "https://github.com/ana-silva/ecommerce-platform",
    live_url: "https://ecommerce-demo.herokuapp.com",
    image: "https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=400&h=300&fit=crop"
  },
  {
    user: created_users[0],
    title: "Task Management App",
    description: "Aplicação web para gerenciamento de tarefas com funcionalidades avançadas como drag-and-drop, filtros, categorias e colaboração em tempo real. Desenvolvida com Rails API e React frontend.",
    technologies: "Ruby on Rails, React, WebSocket, PostgreSQL, Tailwind CSS",
    github_url: "https://github.com/ana-silva/task-manager",
    live_url: "https://taskmanager-demo.netlify.app",
    image: "https://images.unsplash.com/photo-1611224923853-80b023f02d71?w=400&h=300&fit=crop"
  },
  {
    user: created_users[0],
    title: "Blog Platform",
    description: "Sistema de blog completo com editor WYSIWYG, sistema de comentários, categorias e tags. Inclui funcionalidades de SEO, cache e otimização de imagens.",
    technologies: "Ruby on Rails, JavaScript, PostgreSQL, Active Storage, Cloudinary",
    github_url: "https://github.com/ana-silva/blog-platform",
    live_url: "https://blog-demo.herokuapp.com",
    image: "https://images.unsplash.com/photo-1486312338219-ce68d2c6f44d?w=400&h=300&fit=crop"
  },
  
  # Carlos Santos - Projetos
  {
    user: created_users[1],
    title: "Weather Dashboard",
    description: "Dashboard interativo de previsão do tempo com visualizações em tempo real, mapas interativos e alertas personalizados. Desenvolvido com React e integração com APIs meteorológicas.",
    technologies: "React, TypeScript, Chart.js, OpenWeather API, Mapbox, Styled Components",
    github_url: "https://github.com/carlos-santos/weather-dashboard",
    live_url: "https://weather-dashboard-demo.vercel.app",
    image: "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?w=400&h=300&fit=crop"
  },
  {
    user: created_users[1],
    title: "Portfolio Website",
    description: "Website portfólio responsivo e moderno com animações CSS, modo escuro e otimização para SEO. Inclui seções de projetos, habilidades e contato com formulário funcional.",
    technologies: "React, TypeScript, Framer Motion, Styled Components, Netlify Forms",
    github_url: "https://github.com/carlos-santos/portfolio-website",
    live_url: "https://carlos-santos-portfolio.netlify.app",
    image: "https://images.unsplash.com/photo-1467232004584-a241de8bcf5d?w=400&h=300&fit=crop"
  },
  {
    user: created_users[1],
    title: "E-commerce Frontend",
    description: "Interface frontend moderna para e-commerce com carrinho de compras, filtros avançados, busca em tempo real e checkout responsivo. Desenvolvido com Vue.js e integração com API REST.",
    technologies: "Vue.js, JavaScript, Vuex, Axios, Bootstrap, Stripe Elements",
    github_url: "https://github.com/carlos-santos/ecommerce-frontend",
    live_url: "https://ecommerce-frontend-demo.netlify.app",
    image: "https://images.unsplash.com/photo-1556742111-a301076d9d18?w=400&h=300&fit=crop"
  },
  
  # Maria Oliveira - Projetos
  {
    user: created_users[2],
    title: "Fitness Tracker App",
    description: "Aplicativo móvel para acompanhamento de exercícios e dieta com funcionalidades como tracking de calorias, planos de treino personalizados e sincronização com dispositivos wearables.",
    technologies: "React Native, Redux, Firebase, Chart.js, AsyncStorage",
    github_url: "https://github.com/maria-oliveira/fitness-tracker",
    live_url: "https://play.google.com/store/apps/details?id=com.fitness.tracker",
    image: "https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=400&h=300&fit=crop"
  },
  {
    user: created_users[2],
    title: "Food Delivery App",
    description: "Aplicativo de delivery de comida com geolocalização, pagamentos integrados, sistema de avaliações e tracking de pedidos em tempo real. Disponível para iOS e Android.",
    technologies: "Flutter, Dart, Firebase, Google Maps API, Stripe, Push Notifications",
    github_url: "https://github.com/maria-oliveira/food-delivery-app",
    live_url: "https://apps.apple.com/app/food-delivery-demo/id123456789",
    image: "https://images.unsplash.com/photo-1565299624946-b28f40a0ca4b?w=400&h=300&fit=crop"
  },
  {
    user: created_users[2],
    title: "Social Media App",
    description: "Rede social móvel com funcionalidades de posts, stories, chat em tempo real e sistema de notificações push. Desenvolvido com React Native e backend Node.js.",
    technologies: "React Native, Node.js, Socket.io, MongoDB, AWS S3, Push Notifications",
    github_url: "https://github.com/maria-oliveira/social-media-app",
    live_url: "https://play.google.com/store/apps/details?id=com.social.media",
    image: "https://images.unsplash.com/photo-1611162616475-46b635cb6868?w=400&h=300&fit=crop"
  },
  
  # João Costa - Projetos
  {
    user: created_users[3],
    title: "API Gateway Service",
    description: "Gateway de API escalável desenvolvido em Node.js com funcionalidades de rate limiting, autenticação JWT, logging distribuído e load balancing. Suporta milhares de requisições por segundo.",
    technologies: "Node.js, Express, Redis, Docker, Kubernetes, Prometheus, Grafana",
    github_url: "https://github.com/joao-costa/api-gateway",
    live_url: "https://api-gateway-demo.herokuapp.com/docs",
    image: "https://images.unsplash.com/photo-1558494949-ef010cbdcc31?w=400&h=300&fit=crop"
  },
  {
    user: created_users[3],
    title: "Real-time Chat System",
    description: "Sistema de chat em tempo real com salas privadas, grupos, compartilhamento de arquivos e notificações. Desenvolvido com WebSockets e arquitetura de microserviços.",
    technologies: "Node.js, Socket.io, MongoDB, Redis, Docker, Nginx, JWT",
    github_url: "https://github.com/joao-costa/realtime-chat",
    live_url: "https://chat-demo.herokuapp.com",
    image: "https://images.unsplash.com/photo-1577563908411-5077b6dc7624?w=400&h=300&fit=crop"
  },
  {
    user: created_users[3],
    title: "Data Analytics Platform",
    description: "Plataforma de análise de dados com dashboards interativos, processamento de big data e machine learning. Inclui ETL pipelines e visualizações em tempo real.",
    technologies: "Python, FastAPI, Pandas, NumPy, PostgreSQL, Apache Kafka, Docker",
    github_url: "https://github.com/joao-costa/data-analytics-platform",
    live_url: "https://analytics-demo.herokuapp.com",
    image: "https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=400&h=300&fit=crop"
  },
  
  # Fernanda Lima - Projetos
  {
    user: created_users[4],
    title: "Kubernetes Cluster Setup",
    description: "Infraestrutura completa de Kubernetes com autoscaling, monitoring e CI/CD pipelines. Inclui configuração de ingress, secrets management e backup automatizado.",
    technologies: "Kubernetes, Docker, Helm, Prometheus, Grafana, Jenkins, AWS EKS",
    github_url: "https://github.com/fernanda-lima/k8s-cluster-setup",
    live_url: "https://k8s-demo.aws.amazon.com",
    image: "https://images.unsplash.com/photo-1558494949-ef010cbdcc31?w=400&h=300&fit=crop"
  },
  {
    user: created_users[4],
    title: "Infrastructure as Code",
    description: "Repositório de infraestrutura como código usando Terraform para provisionamento automatizado de recursos AWS. Inclui módulos reutilizáveis e documentação completa.",
    technologies: "Terraform, AWS, CloudFormation, Ansible, GitLab CI, Terragrunt",
    github_url: "https://github.com/fernanda-lima/terraform-aws-infrastructure",
    live_url: "https://infrastructure-docs.netlify.app",
    image: "https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400&h=300&fit=crop"
  },
  {
    user: created_users[4],
    title: "Monitoring Dashboard",
    description: "Dashboard de monitoramento completo com métricas de aplicações, infraestrutura e logs. Inclui alertas automáticos e visualizações customizáveis.",
    technologies: "Grafana, Prometheus, ELK Stack, Docker, AWS CloudWatch, Slack Integration",
    github_url: "https://github.com/fernanda-lima/monitoring-dashboard",
    live_url: "https://monitoring-demo.grafana.net",
    image: "https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=400&h=300&fit=crop"
  }
]

projects_data.each do |project_data|
  Project.create!(project_data)
end

puts "✅ #{projects_data.count} projetos criados"

puts "\n🎉 Seeds concluídos com sucesso!"
puts "📊 Resumo dos dados criados:"
puts "   👥 #{User.count} usuários"
puts "   🎯 #{Skill.count} habilidades"
puts "   💼 #{Experience.count} experiências"
puts "   🚀 #{Project.count} projetos"
puts "\n🔑 Credenciais de login:"
puts "   Email: ana.silva@email.com | Senha: 123456"
puts "   Email: carlos.santos@email.com | Senha: 123456"
puts "   Email: maria.oliveira@email.com | Senha: 123456"
puts "   Email: joao.costa@email.com | Senha: 123456"
puts "   Email: fernanda.lima@email.com | Senha: 123456"
