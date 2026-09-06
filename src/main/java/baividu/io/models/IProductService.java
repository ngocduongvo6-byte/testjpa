package baividu.io.models;

import java.util.List;

import baividu.io.entity.Product;

public interface IProductService {

    void insert(Product product);

    void update(Product product);

    void delete(int id);

    Product findById(int id);

    List<Product> findAll();

    List<Product> findLatest(int limit);

    long count();

    List<Product> findPage(int page, int pageSize);
}