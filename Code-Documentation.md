## Documentating the code

The documentation tool used is **doxygen**.

#### C++ code

To document the source files tags need to be used in the comments

```
   /*!
    * \brief
    * \param
    * \return
    * \details 
    * \todo
   */
```

A class or function should always contain at least the tags **brief**, **param** and **return** (if the function is not a void).

#### Python Code

Refer to this link: https://www.doxygen.nl/manual/docblocks.html#pythonblocks
As for C++, a class or function should always contain at least the tags **brief**, **param** and **return**.

#### JavaScript code
Use the same template as C++


## Generating the documentation

To generate the documenttion navigate to `AD-EYE_Core/Documentation` and run the command `doxygen Doxyfile`.

A folder called `html` should appear. Open `index.html` to see the documentation.

## Setting up your environment
To install doxygen follow instructions on: https://www.doxygen.nl/manual/install.html

The following dependencies might be needed:
```
sudo apt-get install flex
sudo apt-get install bison
```

The variable `SOURCE_BROWSER` allows to show the line number and file where the elements are define if set to `YES`.





## References

    -   https://www.doxygen.nl/manual/docblocks.html#pythonblocks
    -   https://realpython.com/documenting-python-code/
    -   https://github.com/Feneric/doxypypy
    -   https://www.doxygen.nl/manual/install.html
    -   https://numpydoc.readthedocs.io/en/latest/format.html
    -   https://www.youtube.com/watch?v=YxmdCxX9dMk
    -   https://www.youtube.com/watch?v=TtRn3HsOm1s
