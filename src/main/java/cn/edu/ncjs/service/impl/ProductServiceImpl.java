package cn.edu.ncjs.service.impl;

import cn.edu.ncjs.domain.Product;
import cn.edu.ncjs.mapper.ProductMapper;
import cn.edu.ncjs.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

/**
 * 商品业务层实现类
 */
@Service
public class ProductServiceImpl implements ProductService {

    @Autowired
    private ProductMapper productMapper;

    @Override
    public List<Product> findAll() {
        return productMapper.findAll();
    }

    @Override
    public Product findById(Integer id) {
        return productMapper.findById(id);
    }

    @Override
    public int addProduct(Product product) {
        // 上架时间未填写时，默认取当前系统时间
        if (product.getCreateTime() == null || "".equals(product.getCreateTime().trim())) {
            product.setCreateTime(new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new Date()));
        }
        return productMapper.insert(product);
    }

    @Override
    public int updateProduct(Product product) {
        return productMapper.update(product);
    }

    @Override
    public int delProduct(Integer id) {
        return productMapper.delete(id);
    }
}
