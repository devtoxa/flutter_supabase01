import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_supabase01/Post_model.dart';

void main() async {
  //Flutter 프레임워크와 네이티브 플랫폼(Android, iOS 등) 간의 통신 채널을 미리 연결(초기화)하는 코드
  //runApp()이 실행되기 전에 async/await를 사용하여 비동기 작업을 먼저 처리해야 할 때는 반드시 이 코드를 맨 위
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://ckgcxnpfsrycuntpqucm.supabase.co',
    publishableKey: 'sb_publishable_nINfAJqC61-ActHjPmM7dw__dF-01qr',
  );
  runApp(const MyApp());
}

final supabase = Supabase.instance.client;

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StreamBuilder(
        stream: supabase.auth.onAuthStateChange,
        builder: ((context, snapshot) {
          final session = snapshot.data?.session;
          //로그인 세션 유무에 따라 화면 전환
          return session != null ? const BlogListPage() : const AuthPage();
        }),
      ),
    );
  }
}

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final _emailController = TextEditingController();
  final _passwordCotroller = TextEditingController();
  //회원가입
  Future<void> _signUp() async {
    try {
      await supabase.auth.signUp(
        email: _emailController.text.trim(),
        password: _passwordCotroller.text.trim(),
      );
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('회원가입완료')));
      }
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.message)));
      }
    }
  }

  //로그인
  Future<void> _signIn() async {
    try {
      await supabase.auth.signInWithPassword(
        email: _emailController.text.trim(),
        password: _passwordCotroller.text.trim(),
      );
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.message)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Blog Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: '이메일'),
            ),
            TextField(
              controller: _passwordCotroller,
              decoration: const InputDecoration(labelText: '비밀번호'),
              obscureText: true,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: _signIn, child: const Text('로그인')),
                OutlinedButton(onPressed: _signUp, child: const Text('회원가입')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

//BlogListPage

class BlogListPage extends StatefulWidget {
  const BlogListPage({super.key});

  @override
  State<BlogListPage> createState() => _BlogListPageState();
}

class _BlogListPageState extends State<BlogListPage> {
  final _blogService = BlogService();
  // 새글 추가 or 수정
  void _showPostDialog({Post? post}) {
    final isEdit = post != null;
    final titleController = TextEditingController(text: post?.title);
    final contentController = TextEditingController(text: post?.content ?? '');
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(post == null ? '새글 작성' : '글 수정'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: '제목'),
            ),
            TextField(
              controller: contentController,
              decoration: const InputDecoration(labelText: '내용'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => {Navigator.pop(context)},
            child: const Text('닫기'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (post == null) {
                await _blogService.createPost(
                  titleController.text.trim(),
                  contentController.text.trim(),
                );
              } else {}
              if (mounted) Navigator.pop(context);
              setState(() {});
            },
            child: isEdit ? const Text('Edit') : const Text('save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Supabase BLOG'),
        actions: [
          IconButton(
            onPressed: () => supabase.auth.signOut(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      // body: FutureBuilder(future: future, builder: builder),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showPostDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class BlogService() {
  Future<void> createPost(String title, String content) async {
    await supabase.from('posts2').insert({'title': title, 'content': content});
  }
}
