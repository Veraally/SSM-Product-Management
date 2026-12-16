package cn.edu.ncjs.service;

import cn.edu.ncjs.domain.Product;

import java.util.List;

/**
 * 商品业务层接口
 */
public interface ProductService {
    List<Product> findAll();

    Product findById(Integer id);

    int addProduct(Product product);

    int updateProduct(Product product);

    int delProduct(Integer id);
}
