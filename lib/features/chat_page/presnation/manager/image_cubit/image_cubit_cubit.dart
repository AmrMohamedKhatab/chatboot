import 'package:bloc/bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meta/meta.dart';
part 'image_cubit_state.dart';

class ImageCubit extends Cubit<ImageCubitState> {
  late XFile image_file = XFile("");
  bool isImage = false;
  ImageCubit() : super(ImageCubitInitial());

  void getImage() async {
    ImagePicker imagePicker = ImagePicker();
    XFile? file = await imagePicker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      emit(ImageCubitLoading());
      isImage = true;
      image_file = file;
      emit(ImageCubitLoaded());
    }
  }

  void closeImage() {
    isImage = false;
    image_file = XFile("");
  }
}
