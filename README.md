# Send Money Application
A simple Flutter application that allows users to log in, send money, and view their transaction history. Built with Clean Architecture, Cubit (BLoC) for state management, and tested with unit and widget tests.

## SDK Version
Flutter SDK Version - 3.32.8

## Features
✅ Login and logout
💰 Wallet balance display (show/hide)
📤 Send money functionality
🧾 Transaction history display

## Repository
https://github.com/winmalveda/send_money_application

## Run the App
- flutter run

## Run the test
- flutter test

## Architecture Overview
This project follows Clean Architecture with 3 layers:

Presentation Layer: UI + BLoC/Cubit
Domain Layer: Use Cases + Entities + Repositories (abstract)
Data Layer: API + Models + Repository Implementation

Each feature (login, send money, transaction history, wallet) has its own folder with data, domain, and presentation layers inside.

![alt text](image.png)

## Class Diagram

+---------------------+
|     LoginPage       |
+---------------------+
| - usernameController|
| - passwordController|
| - _loginFormKey     |
+---------------------+
| +build()            |
+---------------------+
        |
        v
+---------------------+
|     LoginCubit      |
+---------------------+
| - LoginState        |
+---------------------+
| +login(username,pw) |
| +logout()           |
| +resetState()       |
+---------------------+

+----------------------+
|     DashboardPage    |
+----------------------+
| - balance            |
+----------------------+
| +build()             |
+----------------------+
        |
        v
+----------------------+
|     WalletCubit      |
+----------------------+
| - bool isVisible     |
+----------------------+
| +toggleVisibility()  |
+----------------------+

+------------------------+
|   SendMoneyPage        |
+------------------------+
| - amountController     |
| - _txnFormKey          |
+------------------------+
| +build()               |
+------------------------+
        |
        v
+------------------------+
|   SendMoneyCubit       |
+------------------------+
| - SendMoneyUseCase     |
+------------------------+
| +send(amount)          |
| +reset()               |
+------------------------+

+---------------------------+
| SendMoneyUseCase          |
+---------------------------+
| - SendMoneyRepository     |
+---------------------------+
| +call(request)            |
+---------------------------+

+------------------------------+
| SendMoneyRepository (abstract) |
+------------------------------+
| +sendMoney(request)         |
+------------------------------+

+------------------------------+
| SendMoneyRepositoryImpl      |
+------------------------------+
| - RemoteDataSource           |
+------------------------------+
| +sendMoney(request)         |
+------------------------------+

+------------------------+
| TransactionHistoryPage |
+------------------------+
| +build()               |
+------------------------+
        |
        v
+------------------------+
|    HistoryCubit        |
+------------------------+
| - GetHistoryUseCase    |
+------------------------+
| +loadTransactions()    |
+------------------------+

+------------------------+
|    GetHistoryUseCase   |
+------------------------+
| - HistoryRepository    |
+------------------------+
| +call()                |
+------------------------+

+-----------------------------+
| HistoryRepository (abstract)|
+-----------------------------+
| +getHistory()               |
+-----------------------------+

+------------------------------+
| HistoryRepositoryImpl        |
+------------------------------+
| - RemoteDataSource           |
+------------------------------+
| +getHistory()                |
+------------------------------+


## Sequence Diagram

![alt text](image-1.png)


       ┌─┐                                                                                                                                                                                     
       ║"│                                                                                                                                                                                     
       └┬┘                                                                                                                                                                                     
       ┌┼┐                                                                                                                                                                                     
        │                         ┌─────────────┐          ┌──────────────┐           ┌────────────────┐           ┌───────────────────────┐          ┌────────────────┐           ┌──────────┐
       ┌┴┐                        │SendMoneyPage│          │SendMoneyCubit│           │SendMoneyUseCase│           │SendMoneyRepositoryImpl│          │RemoteDataSource│           │API Server│
      User                        └──────┬──────┘          └───────┬──────┘           └────────┬───────┘           └───────────┬───────────┘          └────────┬───────┘           └─────┬────┘
        │Enters amount and taps "Submit" │                         │                           │                               │                               │                         │     
        │───────────────────────────────>│                         │                           │                               │                               │                         │     
        │                                │                         │                           │                               │                               │                         │     
        │                                │      send(amount)       │                           │                               │                               │                         │     
        │                                │────────────────────────>│                           │                               │                               │                         │     
        │                                │                         │                           │                               │                               │                         │     
        │                                │                         │  call(SendMoneyRequest)   │                               │                               │                         │     
        │                                │                         │──────────────────────────>│                               │                               │                         │     
        │                                │                         │                           │                               │                               │                         │     
        │                                │                         │                           │      sendMoney(request)       │                               │                         │     
        │                                │                         │                           │──────────────────────────────>│                               │                         │     
        │                                │                         │                           │                               │                               │                         │     
        │                                │                         │                           │                               │   postTransaction(request)    │                         │     
        │                                │                         │                           │                               │──────────────────────────────>│                         │     
        │                                │                         │                           │                               │                               │                         │     
        │                                │                         │                           │                               │                               │   POST /transactions    │     
        │                                │                         │                           │                               │                               │────────────────────────>│     
        │                                │                         │                           │                               │                               │                         │     
        │                                │                         │                           │                               │                               │         200 OK          │     
        │                                │                         │                           │                               │                               │<─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ │     
        │                                │                         │                           │                               │                               │                         │     
        │                                │                         │                           │                               │           Success             │                         │     
        │                                │                         │                           │                               │<─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ │                         │     
        │                                │                         │                           │                               │                               │                         │     
        │                                │                         │                           │           Success             │                               │                         │     
        │                                │                         │                           │<─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ │                               │                         │     
        │                                │                         │                           │                               │                               │                         │     
        │                                │                         │         Success           │                               │                               │                         │     
        │                                │                         │<─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ │                               │                               │                         │     
        │                                │                         │                           │                               │                               │                         │     
        │                                │ emit(SendMoneySuccess)  │                           │                               │                               │                         │     
        │                                │<─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ │                           │                               │                               │                         │     
        │                                │                         │                           │                               │                               │                         │     
        │   Show success bottom sheet    │                         │                           │                               │                               │                         │     
        │<───────────────────────────────│                         │                           │                               │                               │                         │     
      User                        ┌──────┴──────┐          ┌───────┴──────┐           ┌────────┴───────┐           ┌───────────┴───────────┐          ┌────────┴───────┐           ┌─────┴────┐
       ┌─┐                        │SendMoneyPage│          │SendMoneyCubit│           │SendMoneyUseCase│           │SendMoneyRepositoryImpl│          │RemoteDataSource│           │API Server│
       ║"│                        └─────────────┘          └──────────────┘           └────────────────┘           └───────────────────────┘          └────────────────┘           └──────────┘
       └┬┘                                                                                                                                                                                     
       ┌┼┐                                                                                                                                                                                     
        │                                                                                                                                                                                      
       ┌┴┐                                                                                                                                                                                     
