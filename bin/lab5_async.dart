// Future<String> fetchMessage(){
//     return Future.delayed(
//         Duration(seconds: 2),
//         ()=>'Привет из будущего',
//     );
// }

// void main(){
//     print('Начало программы');
//     fetchMessage().then(
//         (message) => print(message)
//     );
//     print('Конец main()');
// }

// Future<String> fetchMessage() async {
//     await Future.delayed(Duration(seconds: 2));
//     return 'Привет из будущего';
// }

// Future<String> fetchUser() async {
//     await Future.delayed(Duration(seconds: 1));
//     return 'Пользователь Артем';
// }

// Future<String> fetchAvatar() async {
//     await Future.delayed(Duration(seconds: 1));
//     return 'Аватар: avatar.png';
// }

// Future<void> loadProfile() async {
//     print('Загружаем профиль...');

//     String user = await fetchUser();
//     print(user);

//     String avatar = await fetchAvatar();
//     print(avatar);

//     print('Профиль загружен');
// }

// void main() async {
//     await loadProfile();
//     // print('Начало программы');

//     // print('Загружаем сообщение...');
//     // String message = await fetchMessage();
//     // print(message);

//     // print('Конец main()');
// }

Future<String> fetchData() async {
    await Future.delayed(Duration(seconds: 1));
    throw Exception(
        'Сервер недоступен'
    );
}

void main() async {
    try {
        String data = await fetchData();
        print(data);
    } catch (e) {
        print('Ошибка $e');
    }
}