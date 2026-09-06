package baividu.io.models;

import baividu.io.config.JPAConfig;
import baividu.io.entity.User;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;

public class UserDao implements IUserDao {

    @Override
    public User findById(int id) {

        EntityManager em =
                JPAConfig.getEntityManager();

        try {

            return em.find(User.class, id);

        } finally {

            em.close();
        }
    }

    @Override
    public User findByUsername(String username) {

        EntityManager em =
                JPAConfig.getEntityManager();

        try {

            return em.createQuery(
                    "SELECT u FROM User u " +
                    "WHERE u.username = :username",
                    User.class
            )
            .setParameter("username", username)
            .getResultStream()
            .findFirst()
            .orElse(null);

        } finally {

            em.close();
        }
    }

    @Override
    public User findByEmail(String email) {

        EntityManager em =
                JPAConfig.getEntityManager();

        try {

            return em.createQuery(
                    "SELECT u FROM User u " +
                    "WHERE u.email = :email",
                    User.class
            )
            .setParameter("email", email)
            .getResultStream()
            .findFirst()
            .orElse(null);

        } finally {

            em.close();
        }
    }

    @Override
    public void insert(User user) {

        EntityManager em =
                JPAConfig.getEntityManager();

        EntityTransaction transaction =
                em.getTransaction();

        try {

            transaction.begin();

            em.persist(user);

            transaction.commit();

        } catch (Exception e) {

            if (transaction.isActive()) {
                transaction.rollback();
            }

            throw e;

        } finally {

            em.close();
        }
    }

    @Override
    public void update(User user) {

        EntityManager em =
                JPAConfig.getEntityManager();

        EntityTransaction transaction =
                em.getTransaction();

        try {

            transaction.begin();

            em.merge(user);

            transaction.commit();

        } catch (Exception e) {

            if (transaction.isActive()) {
                transaction.rollback();
            }

            throw e;

        } finally {

            em.close();
        }
    }
}