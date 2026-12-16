package cn.edu.ncjs.controller;

import cn.edu.ncjs.domain.Product;
import cn.edu.ncjs.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

/**
 * 商品管理控制器：负责页面请求的分发与后台处理
 */
@Controller
@RequestMapping("/product")
public class ProductController {

    @Autowired
    private ProductService productService;

    // 商品列表查询
    @RequestMapping("/list")
    public ModelAndView list() {
        List<Product> list = productService.findAll();
        ModelAndView modelAndView = new ModelAndView();
        modelAndView.addObject("productList", list);
        modelAndView.setViewName("productList");
        return modelAndView;
    }

    // 跳转到新增页面
    @RequestMapping("/toAdd")
    public ModelAndView toAdd() {
        Product product = new Product();
        // 新增页面默认带上当前时间作为上架时间，可修改
        product.setCreateTime(new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new Date()));
        ModelAndView modelAndView = new ModelAndView();
        modelAndView.addObject("product", product);
        modelAndView.setViewName("productAdd");
        return modelAndView;
    }

    // 新增商品提交
    @RequestMapping("/add")
    public ModelAndView add(Product product) {
        productService.addProduct(product);
        return this.list();
    }

    // 跳转到编辑页面
    @RequestMapping("/toEdit")
    public ModelAndView toEdit(@RequestParam(value = "id") Integer id) {
        Product product = productService.findById(id);
        ModelAndView modelAndView = new ModelAndView();
        modelAndView.addObject("product", product);
        modelAndView.setViewName("productEdit");
        return modelAndView;
    }

    // 修改商品提交
    @RequestMapping("/edit")
    public ModelAndView edit(Product product) {
        productService.updateProduct(product);
        return this.list();
    }

    // 删除商品
    @RequestMapping("/delete")
    public ModelAndView delete(@RequestParam(value = "id") Integer id) {
        productService.delProduct(id);
        return this.list();
    }
}
