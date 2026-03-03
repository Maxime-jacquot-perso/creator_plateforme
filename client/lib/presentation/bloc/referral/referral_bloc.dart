import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:creator_platform/domain/entities/referral_entity.dart';
import 'package:creator_platform/domain/repositories/referral_repository.dart';

// Events
abstract class ReferralEvent extends Equatable {
  const ReferralEvent();
  
  @override
  List<Object?> get props => [];
}

class CreateReferralCode extends ReferralEvent {
  final String userId;
  final String? referrerType;
  
  const CreateReferralCode(this.userId, {this.referrerType});
  
  @override
  List<Object?> get props => [userId, referrerType];
}

class LoadReferralStats extends ReferralEvent {
  final String userId;
  
  const LoadReferralStats(this.userId);
  
  @override
  List<Object?> get props => [userId];
}

class ApplyReferralCode extends ReferralEvent {
  final String code;
  final String newUserId;
  
  const ApplyReferralCode(this.code, this.newUserId);
  
  @override
  List<Object?> get props => [code, newUserId];
}

// States
abstract class ReferralState extends Equatable {
  const ReferralState();
  
  @override
  List<Object?> get props => [];
}

class ReferralInitial extends ReferralState {}

class ReferralLoading extends ReferralState {}

class ReferralCodeCreated extends ReferralState {
  final ReferralEntity referral;
  
  const ReferralCodeCreated(this.referral);
  
  @override
  List<Object?> get props => [referral];
}

class ReferralStatsLoaded extends ReferralState {
  final ReferralEntity referral;
  
  const ReferralStatsLoaded(this.referral);
  
  @override
  List<Object?> get props => [referral];
}

class ReferralError extends ReferralState {
  final String message;
  
  const ReferralError(this.message);
  
  @override
  List<Object?> get props => [message];
}

// BLoC
class ReferralBloc extends Bloc<ReferralEvent, ReferralState> {
  final ReferralRepository repository;
  
  ReferralBloc(this.repository) : super(ReferralInitial()) {
    on<CreateReferralCode>(_onCreateReferralCode);
    on<LoadReferralStats>(_onLoadReferralStats);
    on<ApplyReferralCode>(_onApplyReferralCode);
  }
  
  Future<void> _onCreateReferralCode(CreateReferralCode event, Emitter<ReferralState> emit) async {
    emit(ReferralLoading());
    try {
      final referral = await repository.createReferralCode(
        event.userId,
        referrerType: event.referrerType,
      );
      emit(ReferralCodeCreated(referral));
    } catch (e) {
      emit(ReferralError(e.toString()));
    }
  }
  
  Future<void> _onLoadReferralStats(LoadReferralStats event, Emitter<ReferralState> emit) async {
    emit(ReferralLoading());
    try {
      final referral = await repository.getReferralStats(event.userId);
      emit(ReferralStatsLoaded(referral));
    } catch (e) {
      emit(ReferralError(e.toString()));
    }
  }
  
  Future<void> _onApplyReferralCode(ApplyReferralCode event, Emitter<ReferralState> emit) async {
    emit(ReferralLoading());
    try {
      await repository.applyReferralCode(event.code, event.newUserId);
      // Code appliqué avec succès
    } catch (e) {
      emit(ReferralError(e.toString()));
    }
  }
}

