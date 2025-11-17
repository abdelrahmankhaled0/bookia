abstract class CartStates {}

class CartInitialState extends CartStates {}

class CartLoadingState extends CartStates {}

class CartSuccessState extends CartStates {}

class CartErrorState extends CartStates {}

class CheckoutLoadingState extends CartStates {}

class CheckoutSuccessState extends CartStates {}

class CheckoutErrorState extends CartStates {}
