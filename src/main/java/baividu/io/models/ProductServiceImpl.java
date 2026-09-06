package baividu.io.models;

import java.util.List;

import baividu.io.entity.Product;

public class ProductServiceImpl
        implements IProductService {

    private IProductDao productDao;

    public ProductServiceImpl() {

        productDao = new ProductDao();
    }

    @Override
    public void insert(Product product) {

        productDao.insert(product);
    }

    @Override
    public void update(Product product) {

        productDao.update(product);
    }

    @Override
    public void delete(int id) {

        productDao.delete(id);
    }

    @Override
    public Product findById(int id) {

        return productDao.findById(id);
    }

    @Override
    public List<Product> findAll() {

        return productDao.findAll();
    }

    @Override
    public List<Product> findLatest(int limit) {

        return productDao.findLatest(limit);
    }

    @Override
    public long count() {

        return productDao.count();
    }

    @Override
    public List<Product> findPage(
            int page,
            int pageSize) {

        return productDao.findPage(
                page,
                pageSize
        );
    }
}