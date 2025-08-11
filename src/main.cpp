#include <cstdio>
#include <iostream>
#include <memory>

// Bison interface
int yyparse(void);
extern int yylex_destroy(void);
extern std::shared_ptr<void> g_root; // defined by parser for the resulting AST

// A trivial AST "printer" declared in ast.hpp
#include "ast.hpp"

// Provide a very basic print to prove end-to-end wiring.
// In a real course project, you'd define a strong AST type and visitors.
static void print_ast(const std::shared_ptr<void>& root) {
    if (!root) {
        std::cout << "<empty>\n";
        return;
    }
    std::cout << "[AST constructed]\n";
}

int main() {
    std::ios::sync_with_stdio(false);
    std::cin.tie(nullptr);

    std::cout << "Enter an expression, press Ctrl-D (Linux/macOS) or Ctrl-Z (Windows) to end:\n";
    if (yyparse() == 0) {
        print_ast(g_root);
        std::cout << "Parse success.\n";
    } else {
        std::cout << "Parse failed.\n";
    }
    yylex_destroy();
    return 0;
}
