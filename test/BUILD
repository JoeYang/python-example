load("@rules_python//python:defs.bzl", "py_test")
load("@pip//:requirements.bzl", "requirement")

py_test(
    name = "main_test",
    srcs = ["main_test.py"],
    deps = [
        "//app:main",
        requirement("flask"),
        requirement("pytest"),
    ],
)
