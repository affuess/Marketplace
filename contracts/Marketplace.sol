// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Marketplace {
    struct Product {
        string name;
        string description;
        uint256 price;
        address owner;
        uint256 timestamp;
        string imageUrl;
    }

    Product[] public products;

    event ProductCreated(
        uint256 indexed id,
        string name,
        uint256 price,
        address indexed owner
    );

    function createProduct(
        string memory _name,
        string memory _description,
        uint256 _price,
        string memory _imageUrl
    ) external {
        require(bytes(_name).length > 0, "Name required");
        require(_price > 0, "Price must be > 0");

        Product memory newProduct = Product({
            name: _name,
            description: _description,
            price: _price,
            owner: msg.sender,
            timestamp: block.timestamp,
            imageUrl: _imageUrl
        });

        products.push(newProduct);

        emit ProductCreated(products.length - 1, _name, _price, msg.sender);
    }

    function getAllProducts() external view returns (Product[] memory) {
        return products;
    }
}