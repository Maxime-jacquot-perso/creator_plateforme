import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:creator_platform/domain/entities/agency_entity.dart';
import 'package:creator_platform/domain/entities/creator_entity.dart';
import 'package:creator_platform/domain/repositories/agency_repository.dart';

// Events
abstract class AgencyEvent extends Equatable {
  const AgencyEvent();
  
  @override
  List<Object?> get props => [];
}

class LoadAgency extends AgencyEvent {
  final String agencyId;
  
  const LoadAgency(this.agencyId);
  
  @override
  List<Object?> get props => [agencyId];
}

class LoadAgencyCreators extends AgencyEvent {
  final String agencyId;
  
  const LoadAgencyCreators(this.agencyId);
  
  @override
  List<Object?> get props => [agencyId];
}

class AddCreatorToAgency extends AgencyEvent {
  final String agencyId;
  final String creatorId;
  final double? customRevenueShare;
  
  const AddCreatorToAgency(this.agencyId, this.creatorId, {this.customRevenueShare});
  
  @override
  List<Object?> get props => [agencyId, creatorId, customRevenueShare];
}

class UpdateRevenueShare extends AgencyEvent {
  final String agencyId;
  final String creatorId;
  final double revenueShare;
  
  const UpdateRevenueShare(this.agencyId, this.creatorId, this.revenueShare);
  
  @override
  List<Object?> get props => [agencyId, creatorId, revenueShare];
}

class LoadRevenueDistribution extends AgencyEvent {
  final String agencyId;
  final DateTime? startDate;
  final DateTime? endDate;
  
  const LoadRevenueDistribution(this.agencyId, {this.startDate, this.endDate});
  
  @override
  List<Object?> get props => [agencyId, startDate, endDate];
}

// States
abstract class AgencyState extends Equatable {
  const AgencyState();
  
  @override
  List<Object?> get props => [];
}

class AgencyInitial extends AgencyState {}

class AgencyLoading extends AgencyState {}

class AgencyLoaded extends AgencyState {
  final AgencyEntity agency;
  
  const AgencyLoaded(this.agency);
  
  @override
  List<Object?> get props => [agency];
}

class AgencyCreatorsLoaded extends AgencyState {
  final List<CreatorEntity> creators;
  
  const AgencyCreatorsLoaded(this.creators);
  
  @override
  List<Object?> get props => [creators];
}

class RevenueDistributionLoaded extends AgencyState {
  final List<Map<String, dynamic>> distribution;
  
  const RevenueDistributionLoaded(this.distribution);
  
  @override
  List<Object?> get props => [distribution];
}

class AgencyError extends AgencyState {
  final String message;
  
  const AgencyError(this.message);
  
  @override
  List<Object?> get props => [message];
}

// BLoC
class AgencyBloc extends Bloc<AgencyEvent, AgencyState> {
  final AgencyRepository repository;
  
  AgencyBloc(this.repository) : super(AgencyInitial()) {
    on<LoadAgency>(_onLoadAgency);
    on<LoadAgencyCreators>(_onLoadAgencyCreators);
    on<AddCreatorToAgency>(_onAddCreatorToAgency);
    on<UpdateRevenueShare>(_onUpdateRevenueShare);
    on<LoadRevenueDistribution>(_onLoadRevenueDistribution);
  }
  
  Future<void> _onLoadAgency(LoadAgency event, Emitter<AgencyState> emit) async {
    emit(AgencyLoading());
    try {
      final agency = await repository.getAgency(event.agencyId);
      emit(AgencyLoaded(agency));
    } catch (e) {
      emit(AgencyError(e.toString()));
    }
  }
  
  Future<void> _onLoadAgencyCreators(LoadAgencyCreators event, Emitter<AgencyState> emit) async {
    emit(AgencyLoading());
    try {
      final creators = await repository.getAgencyCreators(event.agencyId);
      emit(AgencyCreatorsLoaded(creators));
    } catch (e) {
      emit(AgencyError(e.toString()));
    }
  }
  
  Future<void> _onAddCreatorToAgency(AddCreatorToAgency event, Emitter<AgencyState> emit) async {
    try {
      await repository.addCreatorToAgency(
        event.agencyId,
        event.creatorId,
        customRevenueShare: event.customRevenueShare,
      );
      // Recharger les créateurs
      add(LoadAgencyCreators(event.agencyId));
    } catch (e) {
      emit(AgencyError(e.toString()));
    }
  }
  
  Future<void> _onUpdateRevenueShare(UpdateRevenueShare event, Emitter<AgencyState> emit) async {
    try {
      await repository.updateRevenueShare(
        event.agencyId,
        event.creatorId,
        event.revenueShare,
      );
      // Recharger l'agence
      add(LoadAgency(event.agencyId));
    } catch (e) {
      emit(AgencyError(e.toString()));
    }
  }
  
  Future<void> _onLoadRevenueDistribution(LoadRevenueDistribution event, Emitter<AgencyState> emit) async {
    emit(AgencyLoading());
    try {
      final distribution = await repository.getRevenueDistribution(
        event.agencyId,
        startDate: event.startDate,
        endDate: event.endDate,
      );
      emit(RevenueDistributionLoaded(distribution));
    } catch (e) {
      emit(AgencyError(e.toString()));
    }
  }
}

