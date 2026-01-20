load("@rules_python//python:defs.bzl", "py_binary")
load("@rules_python//python:packaging.bzl", "py_package", "py_wheel")
load("@pip//:requirements.bzl", "requirement")

py_binary(
    name = "main",
    srcs = ["main.py"],
    deps = [
        requirement("flask"),
    ],
    main = "main.py",
    visibility = ["//visibility:public"],
)

py_package(
    name = "app_pkg",
    deps = [":main"],
)

py_wheel(
    name = "app_wheel",
    distribution = "python-project",
    python_tag = "py3",
    version = "0.1.0",
    deps = [":app_pkg"],
)
