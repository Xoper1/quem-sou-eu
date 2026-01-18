class AppConfig {
  // URL do servidor backend
  // Para desenvolvimento local na mesma rede:
  // static const String serverUrl = 'http://192.168.100.110:3000';
  
  // Para desenvolvimento local (localhost):
  // static const String serverUrl = 'http://localhost:3000';
  
  // Para acesso remoto via ngrok (atualize com sua URL):
  // static const String serverUrl = 'https://abc123.ngrok.io';
  
  // Para acesso remoto via localtunnel:
  // static const String serverUrl = 'https://random-name.loca.lt';
  
  // Para produção (deploy na nuvem):
  // static const String serverUrl = 'https://seu-projeto.up.railway.app';
  // static const String serverUrl = 'https://seu-projeto.onrender.com';
  // static const String serverUrl = 'https://seu-projeto.vercel.app';
  
  // ⚠️ ATUALIZE ESTA URL CONFORME SUA NECESSIDADE:
  static const String serverUrl = 'http://192.168.100.110:3000';
  
  // Tempo de timeout para conexão (em segundos)
  static const int connectionTimeout = 30;
}