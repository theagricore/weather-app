import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';
import 'package:news_app/data/data.dart';
import 'package:weather/weather.dart';

part 'weather_bloc_event.dart';
part 'weather_bloc_state.dart';

class WeatherBlocBloc extends Bloc<WeatherBlocEvent, WeatherBlocState> {
  WeatherBlocBloc() : super(WeatherBlocInitial()) {
    on<Fetchweather>((event, emit) async {
      emit(WeatherBlocLoadingState());
      try {
        WeatherFactory wf = WeatherFactory(
          API_KEY,
          language: Language.ENGLISH,
        );

        Weather weather = await wf.currentWeatherByLocation(
          event.position.latitude,
          event.position.longitude,
        );
        print(
          "Weather fetched successfully: ${weather.toString()}",
        );
        emit(WeatherBlocSuccessState(weather));
      } catch (e) {
        print("Failed to fetch weather: $e");
        emit(WeatherBlocFailerState());
      }
    });
  }
  
}
