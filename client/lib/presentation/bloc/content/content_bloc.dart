import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:creator_platform/domain/entities/content_entity.dart';
import 'package:creator_platform/domain/repositories/content_repository.dart';

// Events
abstract class ContentEvent extends Equatable {
  const ContentEvent();
  
  @override
  List<Object?> get props => [];
}

class LoadContent extends ContentEvent {
  final String contentId;
  
  const LoadContent(this.contentId);
  
  @override
  List<Object?> get props => [contentId];
}

class LoadCreatorContent extends ContentEvent {
  final String creatorId;
  final int page;
  
  const LoadCreatorContent(this.creatorId, {this.page = 1});
  
  @override
  List<Object?> get props => [creatorId, page];
}

class LoadExploreContentRequested extends ContentEvent {
  final int page;
  
  const LoadExploreContentRequested({this.page = 1});
  
  @override
  List<Object?> get props => [page];
}

class LikeContent extends ContentEvent {
  final String contentId;
  
  const LikeContent(this.contentId);
  
  @override
  List<Object?> get props => [contentId];
}

class AuthorizeDownloadRequest extends ContentEvent {
  final String contentId;
  
  const AuthorizeDownloadRequest(this.contentId);
  
  @override
  List<Object?> get props => [contentId];
}

class DownloadContent extends ContentEvent {
  final String contentId;
  
  const DownloadContent(this.contentId);
  
  @override
  List<Object?> get props => [contentId];
}

// States
abstract class ContentState extends Equatable {
  const ContentState();
  
  @override
  List<Object?> get props => [];
}

class ContentInitial extends ContentState {}

class ContentLoading extends ContentState {}

class ContentLoaded extends ContentState {
  final ContentEntity content;
  
  const ContentLoaded(this.content);
  
  @override
  List<Object?> get props => [content];
}

class ContentListLoaded extends ContentState {
  final List<ContentEntity> contents;
  final bool hasMore;
  
  const ContentListLoaded(this.contents, {this.hasMore = true});
  
  @override
  List<Object?> get props => [contents, hasMore];
}

class ContentError extends ContentState {
  final String message;
  
  const ContentError(this.message);
  
  @override
  List<Object?> get props => [message];
}

// BLoC
class ContentBloc extends Bloc<ContentEvent, ContentState> {
  final ContentRepository repository;
  
  ContentBloc(this.repository) : super(ContentInitial()) {
    on<LoadContent>(_onLoadContent);
    on<LoadCreatorContent>(_onLoadCreatorContent);
    on<LoadExploreContentRequested>(_onLoadExploreContent);
    on<LikeContent>(_onLikeContent);
    on<AuthorizeDownloadRequest>(_onAuthorizeDownloadRequest);
    on<DownloadContent>(_onDownloadContent);
  }
  
  Future<void> _onLoadContent(LoadContent event, Emitter<ContentState> emit) async {
    emit(ContentLoading());
    try {
      final content = await repository.getContent(event.contentId);
      emit(ContentLoaded(content));
    } catch (e) {
      emit(ContentError(e.toString()));
    }
  }
  
  Future<void> _onLoadCreatorContent(LoadCreatorContent event, Emitter<ContentState> emit) async {
    emit(ContentLoading());
    try {
      final contents = await repository.getCreatorContent(event.creatorId, page: event.page);
      emit(ContentListLoaded(contents));
    } catch (e) {
      emit(ContentError(e.toString()));
    }
  }

  Future<void> _onLoadExploreContent(LoadExploreContentRequested event, Emitter<ContentState> emit) async {
    emit(ContentLoading());
    try {
      final contents = await repository.getFeedContent(page: event.page);
      emit(ContentListLoaded(contents));
    } catch (e) {
      emit(ContentError(e.toString()));
    }
  }
  
  Future<void> _onLikeContent(LikeContent event, Emitter<ContentState> emit) async {
    try {
      await repository.likeContent(event.contentId);
      // Recharger le contenu pour mettre à jour les likes
      if (state is ContentLoaded) {
        final currentContent = (state as ContentLoaded).content;
        add(LoadContent(currentContent.id));
      }
    } catch (e) {
      emit(ContentError(e.toString()));
    }
  }
  
  Future<void> _onAuthorizeDownloadRequest(AuthorizeDownloadRequest event, Emitter<ContentState> emit) async {
    try {
      // Envoie une notification au créateur
      // Le créateur pourra autoriser depuis son dashboard
      // Ici on simule juste la demande
    } catch (e) {
      emit(ContentError(e.toString()));
    }
  }
  
  Future<void> _onDownloadContent(DownloadContent event, Emitter<ContentState> emit) async {
    try {
      final downloadUrl = await repository.downloadContent(event.contentId);
      // Le téléchargement avec métadonnées sera géré par le service de watermark
    } catch (e) {
      emit(ContentError(e.toString()));
    }
  }
}

