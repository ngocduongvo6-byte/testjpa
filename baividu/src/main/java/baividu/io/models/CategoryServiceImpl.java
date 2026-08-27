package baividu.io.models;

import java.util.List;

import baividu.io.entity.Category;

public class CategoryServiceImpl
        implements ICategoryService {

    private ICategoryDao cateDao =
            new CategoryDao();

    @Override
    public void insert(Category category) {

        Category oldCategory =
                findByCategoryname(
                        category.getCategoryname()
                );

        if (oldCategory != null) {

            throw new RuntimeException(
                    "Tên Category đã tồn tại!"
            );
        }

        cateDao.insert(category);
    }

    @Override
    public void update(Category category) {

        Category oldCategory =
                findById(
                        category.getCategoryid()
                );

        if (oldCategory == null) {

            throw new RuntimeException(
                    "Category không tồn tại!"
            );
        }

        cateDao.update(category);
    }

    @Override
    public void delete(int cateid) {

        try {

            cateDao.delete(cateid);

        } catch (Exception e) {

            throw new RuntimeException(e);
        }
    }

    @Override
    public Category findById(int cateid) {

        return cateDao.findById(cateid);
    }

    @Override
    public Category findByCategoryname(
            String name) {

        try {

            return cateDao.findByCategoryname(name);

        } catch (Exception e) {

            return null;
        }
    }

    @Override
    public List<Category> findAll() {

        return cateDao.findAll();
    }

    @Override
    public List<Category> findAll(
            int page,
            int pagesize) {

        return cateDao.findAll(
                page,
                pagesize
        );
    }

    @Override
    public List<Category> searchByName(
            String catname) {

        return cateDao.searchByName(catname);
    }

    @Override
    public int count() {

        return cateDao.count();
    }
}