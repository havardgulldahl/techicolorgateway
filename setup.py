import pathlib

from setuptools import setup

# The directory containing this file
HERE = pathlib.Path(__file__).parent

# The text of the README file
README = (HERE / "README.md").read_text()

# This call to setup() does all the work
setup(
    name="pytechnicolor",
    version="2.0.0a0+hg",
    description="Technicolor Gateway library",
    long_description=README,
    long_description_content_type="text/markdown",
    url="https://github.com/shaiu/techicolorgateway",
    author="Shai Ungar",
    author_email="shaiungar@gmail.com",
    license="MIT",
    classifiers=[
        "License :: OSI Approved :: MIT License",
        "Programming Language :: Python :: 3",
        "Programming Language :: Python :: 3.12",
        "Programming Language :: Python :: 3.13",
    ],
    packages=["technicolorgateway"],
    include_package_data=True,
    install_requires=["html2text", "requests", "beautifulsoup4", "lxml", "macaddress"],
    extras_require={"qr": ["segno"]},
)
