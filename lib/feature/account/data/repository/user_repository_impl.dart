import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:musify/core/result/result.dart';
import 'package:musify/core/typedefs/typedefs.dart';
import 'package:musify/feature/account/data/data_source/user_data_source.dart';
import 'package:musify/feature/account/data/models/user/favourite_song.dart';
import 'package:musify/feature/account/data/models/user/recently_played.dart';
import 'package:musify/feature/account/data/models/user/user_data.dart';
import 'package:musify/feature/account/data/models/user/username.dart';
import 'package:musify/feature/account/domain/repository/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final UserDataSource dataSource;
  UserRepositoryImpl(this.dataSource);

  @override
  FResult<UserData?> getUserData() async {
    try {
      UserData? user = await dataSource.getUserData();
      if (user == null) {
        return Result.failure('Failed to fetch your data');
      }
      return Result.success(data: user);
    } on FirebaseException catch (e) {
      return Result.failure(e.message ?? 'Failed to fetch your data');
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
        print(s);
      }
      return Result.failure('Failed to fetch your data');
    }
  }

  @override
  FResult<void> updateUserData(Map<String, dynamic> updatedData) async {
    try {
      await dataSource.updateUserData(updatedData);
      return Result.success(
        data: null,
        message: 'Your data updated successfully!!!',
      );
    } on FirebaseException catch (e) {
      return Result.failure(e.message ?? 'Failed to update your data');
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
        print(s);
      }
      return Result.failure('Failed to update your data');
    }
  }

  @override
  FResult<bool> isUserNameAvailable(String username) async {
    try {
      final bool isAvailable = await dataSource.isUserNameAvailable(username);
      if (isAvailable) {
        return Result.success(data: isAvailable);
      } else {
        return Result.failure('This username is already occupied');
      }
    } on FirebaseException catch (e) {
      return Result.failure(e.message ?? 'Failed to check username avaibility');
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
        print(s);
      }
      return Result.failure('Failed to check username avaibility');
    }
  }

  @override
  FResult<void> deleteUsername(String username) async {
    try {
      await dataSource.deleteUsername(username);
      return Result.success(data: null, message: '');
    } on FirebaseException catch (e) {
      return Result.failure(e.message ?? 'Failed to delete username');
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
        print(s);
      }
      return Result.failure('Failed to delete username');
    }
  }

  @override
  FResult<void> setUsername(Username username) async {
    try {
      await dataSource.setUsername(username);
      return Result.success(data: null, message: 'Your username is updated!!!');
    } on FirebaseException catch (e) {
      return Result.failure(e.message ?? 'Failed to set username');
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
        print(s);
      }
      return Result.failure('Failed to set username');
    }
  }

  @override
  Stream<List<RecentlyPlayed>> getRecentlyPlayed() {
    try {
      print('got recently played');
      return dataSource.getRecentlyPlayed();
    } on FirebaseException catch (e) {
      return Stream.error(e.message ?? 'Failed to get recently played songs');
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
        print(s);
      }
      return Stream.error('Failed to get recently played songs');
    }
  }

  @override
  FResult<List<RecentlyPlayedHistory>> getRecentlyPlayedHistory() async {
    try {
      final recentlyPlayedHistory = await dataSource.getRecentlyPlayedHistory();
      return Result.success(data: recentlyPlayedHistory, message: '');
    } on FirebaseException catch (e) {
      return Result.failure(
        e.message ?? 'Failed to get recently history songs',
      );
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
        print(s);
      }
      return Result.failure('Failed to get recently history songs');
    }
  }

  @override
  FResult<void> toggleFavourite(String songId, bool isFavourite) async {
    try {
      await dataSource.toggleFavourite(songId, isFavourite);
      return Result.success(
        data: null,
        message: isFavourite
            ? 'Removed from favourites'
            : 'Song added to favourites',
      );
    } on FirebaseException catch (e) {
      return Result.failure(
        e.message ??
            (isFavourite
                ? 'Failed to remove from favourites'
                : 'Failed to add song to favourites'),
      );
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
        print(s);
      }
      return Result.failure(
        isFavourite
            ? 'Failed to remove from favourites'
            : 'Failed to add song to favourites',
      );
    }
  }

  @override
  Stream<List<FavouriteSong>> getFavouriteSongs() {
    try {
      return dataSource.getFavouriteSongs();
    } on FirebaseException catch (e) {
      return Stream.error(e.message ?? 'Failed to get recently history songs');
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
        print(s);
      }
      return Stream.error('Failed to get recently history songs');
    }
  }
}
