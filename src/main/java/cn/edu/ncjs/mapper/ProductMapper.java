package cn.edu.ncjs.mapper;

import cn.edu.ncjs.domain.Product;

import java.util.List;

/**
 * 商品 Mapper 接口
 */
public interface ProductMapper {
    // 查询所有商品
    List<Product> findAll();
    // 根据id查询商品
    Product findById(Integer id);
    // 新增商品
    int insert(Product product);
    // 修改商品
    int update(Product product);
    // 删除商品
    int delete(Integer id);
}
