package baividu.io.models;

import baividu.io.entity.User;

public class UserServiceImpl implements IUserService {

    private final IUserDao userDao =
            new UserDao();

    @Override
    public User findById(int id) {

        return userDao.findById(id);
    }

    @Override
    public User findByUsername(String username) {

        return userDao.findByUsername(username);
    }

    @Override
    public User findByEmail(String email) {

        return userDao.findByEmail(email);
    }

    @Override
    public void insert(User user) {

        userDao.insert(user);
    }

    @Override
    public void update(User user) {

        userDao.update(user);
    }
}