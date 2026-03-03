import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:creator_platform/domain/entities/creator_entity.dart';
import 'package:creator_platform/domain/repositories/creator_repository.dart';

// Events
abstract class CreatorEvent extends Equatable {
  const CreatorEvent();
  
  @override
  List<Object?> get props => [];
}

class LoadCreator extends CreatorEvent {
  final String creatorId;
  
  const LoadCreator(this.creatorId);
  
  @override
  List<Object?> get props => [creatorId];
}

class FollowCreator extends CreatorEvent {
  final String creatorId;
  
  const FollowCreator(this.creatorId);
  
  @override
  List<Object?> get props => [creatorId];
}

class RequestFollowCreator extends CreatorEvent {
  final String creatorId;
  
  const RequestFollowCreator(this.creatorId);
  
  @override
  List<Object?> get props => [creatorId];
}

class SearchCreatorsRequested extends CreatorEvent {
  final String query;
  
  const SearchCreatorsRequested(this.query);
  
  @override
  List<Object?> get props => [query];
}

// States
abstract class CreatorState extends Equatable {
  const CreatorState();
  
  @override
  List<Object?> get props => [];
}

class CreatorInitial extends CreatorState {}

class CreatorLoading extends CreatorState {}

class CreatorLoaded extends CreatorState {
  final CreatorEntity creator;
  
  const CreatorLoaded(this.creator);
  
  @override
  List<Object?> get props => [creator];
}

class CreatorError extends CreatorState {
  final String message;
  
  const CreatorError(this.message);
  
  @override
  List<Object?> get props => [message];
}

class CreatorSearchResults extends CreatorState {
  final List<CreatorEntity> creators;
  
  const CreatorSearchResults(this.creators);
  
  @override
  List<Object?> get props => [creators];
}

// BLoC
class CreatorBloc extends Bloc<CreatorEvent, CreatorState> {
  final CreatorRepository repository;
  
  CreatorBloc(this.repository) : super(CreatorInitial()) {
    on<LoadCreator>(_onLoadCreator);
    on<FollowCreator>(_onFollowCreator);
    on<RequestFollowCreator>(_onRequestFollowCreator);
    on<SearchCreatorsRequested>(_onSearchCreatorsRequested);
  }
  
  Future<void> _onLoadCreator(LoadCreator event, Emitter<CreatorState> emit) async {
    emit(CreatorLoading());
    try {
      final creator = await repository.getCreator(event.creatorId);
      emit(CreatorLoaded(creator));
    } catch (e) {
      emit(CreatorError(e.toString()));
    }
  }
  
  Future<void> _onFollowCreator(FollowCreator event, Emitter<CreatorState> emit) async {
    try {
      await repository.followCreator(event.creatorId);
      // Recharger le créateur pour mettre à jour les stats
      add(LoadCreator(event.creatorId));
    } catch (e) {
      emit(CreatorError(e.toString()));
    }
  }
  
  Future<void> _onRequestFollowCreator(RequestFollowCreator event, Emitter<CreatorState> emit) async {
    try {
      await repository.requestFollowCreator(event.creatorId);
      // Notification sera envoyée au créateur
    } catch (e) {
      emit(CreatorError(e.toString()));
    }
  }
  
  Future<void> _onSearchCreatorsRequested(SearchCreatorsRequested event, Emitter<CreatorState> emit) async {
    emit(CreatorLoading());
    try {
      final creators = await repository.searchCreators(event.query);
      emit(CreatorSearchResults(creators));
    } catch (e) {
      emit(CreatorError(e.toString()));
    }
  }
}

