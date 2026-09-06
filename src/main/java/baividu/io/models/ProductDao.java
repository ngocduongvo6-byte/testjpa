package baividu.io.models;

import java.util.List;

import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;

import baividu.io.config.JPAConfig;
import baividu.io.entity.Product;

public class ProductDao implements IProductDao {

    @Override
    public void insert(Product product) {

        EntityManager em = JPAConfig.getEntityManager();

        try {
            em.getTransaction().begin();

            em.persist(product);

            em.getTransaction().commit();

        } catch (Exception e) {

            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }

            e.printStackTrace();

        } finally {
            em.close();
        }
    }

    @Override
    public void update(Product product) {

        EntityManager em = JPAConfig.getEntityManager();

        try {
            em.getTransaction().begin();

            em.merge(product);

            em.getTransaction().commit();

        } catch (Exception e) {

            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }

            e.printStackTrace();

        } finally {
            em.close();
        }
    }

    @Override
    public void delete(int id) {

        EntityManager em = JPAConfig.getEntityManager();

        try {
            em.getTransaction().begin();

            Product product = em.find(Product.class, id);

            if (product != null) {
                em.remove(product);
            }

            em.getTransaction().commit();

        } catch (Exception e) {

            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }

            e.printStackTrace();

        } finally {
            em.close();
        }
    }

    @Override
    public Product findById(int id) {

        EntityManager em = JPAConfig.getEntityManager();

        try {

            TypedQuery<Product> query = em.createQuery(
                    "SELECT p FROM Product p " +
                    "JOIN FETCH p.category " +
                    "WHERE p.productid = :id",
                    Product.class
            );

            query.setParameter("id", id);

            List<Product> result = query.getResultList();

            if (result.isEmpty()) {
                return null;
            }

            return result.get(0);

        } catch (Exception e) {

            e.printStackTrace();

            return null;

        } finally {
            em.close();
        }
    }

    @Override
    public List<Product> findAll() {

        EntityManager em = JPAConfig.getEntityManager();

        try {

            TypedQuery<Product> query = em.createQuery(
                    "SELECT p FROM Product p " +
                    "JOIN FETCH p.category " +
                    "ORDER BY p.productid DESC",
                    Product.class
            );

            return query.getResultList();

        } finally {
            em.close();
        }
    }

    @Override
    public List<Product> findLatest(int limit) {

        EntityManager em = JPAConfig.getEntityManager();

        try {

            TypedQuery<Product> query = em.createQuery(
                    "SELECT p FROM Product p " +
                    "JOIN FETCH p.category " +
                    "WHERE p.status = 1 " +
                    "ORDER BY p.productid DESC",
                    Product.class
            );

            query.setMaxResults(limit);

            return query.getResultList();

        } finally {
            em.close();
        }
    }

    @Override
    public long count() {

        EntityManager em = JPAConfig.getEntityManager();

        try {

            return em.createQuery(
                    "SELECT COUNT(p) FROM Product p",
                    Long.class
            ).getSingleResult();

        } finally {
            em.close();
        }
    }

    @Override
    public List<Product> findPage(int page, int pageSize) {

        EntityManager em = JPAConfig.getEntityManager();

        try {

            TypedQuery<Product> query = em.createQuery(
                    "SELECT p FROM Product p " +
                    "JOIN FETCH p.category " +
                    "WHERE p.status = 1 " +
                    "ORDER BY p.productid DESC",
                    Product.class
            );

            int firstResult = (page - 1) * pageSize;

            query.setFirstResult(firstResult);
            query.setMaxResults(pageSize);

            return query.getResultList();

        } finally {
            em.close();
        }
    }
}