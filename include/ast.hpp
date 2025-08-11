#pragma once
#include <string>
#include <memory>
#include <variant>
#include <iostream>

// Minimal AST example for arithmetic expressions
struct Number {
    double value;
};

struct Binary {
    char op; // '+', '-', '*', '/'
    std::shared_ptr<void> left;  // opaque for brevity (parser uses std::shared_ptr<void>)
    std::shared_ptr<void> right;
};

// Helpers to print (very rudimentary)
inline void print_node(const std::shared_ptr<void>& n);
