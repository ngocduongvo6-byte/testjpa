package baividu.io.models;

import java.util.List;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;

import baividu.io.config.JPAConfig;
import baividu.io.entity.Category;

public class CategoryDao implements ICategoryDao {

    @Override
    public void insert(Category category) {

        EntityManager em = JPAConfig.getEntityManager();
        EntityTransaction trans = em.getTransaction();

        try {

            trans.begin();

            em.persist(category);

            trans.commit();

        } catch (Exception e) {

            if (trans.isActive()) {
                trans.rollback();
            }

            throw e;

        } finally {

            em.close();
        }
    }

    @Override
    public void update(Category category) {

        EntityManager em = JPAConfig.getEntityManager();
        EntityTransaction trans = em.getTransaction();

        try {

            trans.begin();

            em.merge(category);

            trans.commit();

        } catch (Exception e) {

            if (trans.isActive()) {
                trans.rollback();
            }

            throw e;

        } finally {

            em.close();
        }
    }

    @Override
    public void delete(int cateid) throws Exception {

        EntityManager em = JPAConfig.getEntityManager();
        EntityTransaction trans = em.getTransaction();

        try {

            trans.begin();

            Category category =
                    em.find(Category.class, cateid);

            if (category == null) {

                throw new Exception(
                        "Không tìm thấy Category có ID: "
                        + cateid
                );
            }

            em.remove(category);

            trans.commit();

        } catch (Exception e) {

            if (trans.isActive()) {
                trans.rollback();
            }

            throw e;

        } finally {

            em.close();
        }
    }

    @Override
    public Category findById(int cateid) {

        EntityManager em = JPAConfig.getEntityManager();

        try {

            return em.find(
                    Category.class,
                    cateid
            );

        } finally {

            em.close();
        }
    }

    @Override
    public Category findByCategoryname(
            String name) throws Exception {

        EntityManager em = JPAConfig.getEntityManager();

        try {

            String jpql =
                    "SELECT c FROM Category c " +
                    "WHERE c.categoryname = :name";

            TypedQuery<Category> query =
                    em.createQuery(
                            jpql,
                            Category.class
                    );

            query.setParameter("name", name);

            List<Category> list =
                    query.getResultList();

            if (list.isEmpty()) {
                return null;
            }

            return list.get(0);

        } finally {

            em.close();
        }
    }

    @Override
    public List<Category> findAll() {

        EntityManager em = JPAConfig.getEntityManager();

        try {

            TypedQuery<Category> query =
                    em.createNamedQuery(
                            "Category.findAll",
                            Category.class
                    );

            return query.getResultList();

        } finally {

            em.close();
        }
    }

    @Override
    public List<Category> findAll(
            int page,
            int pagesize) {

        EntityManager em = JPAConfig.getEntityManager();

        try {

            TypedQuery<Category> query =
                    em.createNamedQuery(
                            "Category.findAll",
                            Category.class
                    );

            query.setFirstResult(
                    page * pagesize
            );

            query.setMaxResults(pagesize);

            return query.getResultList();

        } finally {

            em.close();
        }
    }

    @Override
    public List<Category> searchByName(
            String catname) {

        EntityManager em = JPAConfig.getEntityManager();

        try {

            String jpql =
                    "SELECT c FROM Category c " +
                    "WHERE c.categoryname LIKE :name";

            TypedQuery<Category> query =
                    em.createQuery(
                            jpql,
                            Category.class
                    );

            query.setParameter(
                    "name",
                    "%" + catname + "%"
            );

            return query.getResultList();

        } finally {

            em.close();
        }
    }

    @Override
    public int count() {

        EntityManager em = JPAConfig.getEntityManager();

        try {

            String jpql =
                    "SELECT COUNT(c) FROM Category c";

            Long result =
                    em.createQuery(
                            jpql,
                            Long.class
                    ).getSingleResult();

            return result.intValue();

        } finally {

            em.close();
        }
    }
}