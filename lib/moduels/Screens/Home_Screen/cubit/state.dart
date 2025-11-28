class NewsState{}

class InitState extends NewsState{}

class GetNewsLoadingState extends NewsState{}
class GetNewsSuccessState extends NewsState{}
class GetNewsErrorState extends NewsState{}

class GetSourcesLoadingState extends NewsState{}
class GetSourcesSuccessState extends NewsState{}
class GetSourcesErrorState extends NewsState{}

class onSelectedCategory extends NewsState{}
class onSelectedSource extends NewsState{}

class ChangeState extends NewsState{}