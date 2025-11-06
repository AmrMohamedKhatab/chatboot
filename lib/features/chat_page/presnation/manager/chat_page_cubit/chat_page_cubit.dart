import 'package:GuiAssistant/features/chat_page/presnation/manager/chat_page_cubit/chat_page_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatPageCubit extends Cubit<ChatPageState> {
  bool TextIsEmpty = true;
  ChatPageCubit() : super(ChatPageInitial());

  void sendMessage() {
    emit(ChatPageLoading()); //
    Future.delayed(const Duration(seconds: 2), () {
      TextIsEmpty = false;
      emit(ChatPageLoaded());
    });
  }
}
