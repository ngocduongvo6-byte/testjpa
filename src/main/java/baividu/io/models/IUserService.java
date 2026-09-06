package baividu.io.models;

import baividu.io.entity.User;

public interface IUserService {

    User findById(int id);

    User findByUsername(String username);

    User findByEmail(String email);

    void insert(User user);

    void update(User user);
}