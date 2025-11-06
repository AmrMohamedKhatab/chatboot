part of 'image_cubit_cubit.dart';

@immutable
sealed class ImageCubitState {}

final class ImageCubitInitial extends ImageCubitState {}
final class ImageCubitLoading extends ImageCubitState {}
final class ImageCubitLoaded extends ImageCubitState {

}

