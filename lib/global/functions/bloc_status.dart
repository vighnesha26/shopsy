enum BlocStatusEnum {initial, loading, success, error,added,remove,addWeightage,removeWeightage,await}

extension BlocStateStatusX on BlocStatusEnum {
  bool get isInitial => this == BlocStatusEnum.initial;
  bool get isLoading => this == BlocStatusEnum.loading;
  bool get isSuccess => this == BlocStatusEnum.success;
  bool get isError => this == BlocStatusEnum.error;
  bool get isAwait => this == BlocStatusEnum.await;
  bool get isAdded => this == BlocStatusEnum.added;
  bool get isRemove => this == BlocStatusEnum.remove;
  bool get isWeightageAdd => this == BlocStatusEnum.addWeightage;
  bool get  isWeightageRemove=> this == BlocStatusEnum.removeWeightage;
}