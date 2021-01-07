# Code Documentation

The documentation tool used is doxygen.

## Setting up your environment
- To install doxygen follow instructions on https://www.doxygen.nl/manual/install.html


## How to use?
#### Detailed steps to be added later

- Initially, open the doxygen file and make the following changes
  - 
  -
  -

The variable `SOURCE_BROWSER` allows to show the line number and file where the elements are define if set to `YES`.

## Doxygen Special Commands
#### Used in the Ad-Eye project (To be refined later)

- @..............
- @............

## Conventions to be followed 

This section gives a brief overview of the conventions that needs to be followed while documenting your code. Although, there can be multiple ways in which an individual might
go about documenting their code, but as a group Ad-Eye adheres to the following conventions

- PEP 257 for docstrings (More will be added later)
  
  A docstring is a string literal that occurs as the first statement in a module, function, class, or method definition. Such a docstring becomes the __doc__ special attribute of that object.

  In all cases, the docstrings should use the triple-double quote (""") string format. This should be done whether the docstring is multi-lined or not. At a bare minimum, a docstring should be a quick summary of whatever is it you’re describing and should be contained within a single line.
  
    *For e.g. """ This is a quick summary line used as a description of the object. """*
    
    All docstrings should have the same max character length as comments (72 characters). Docstrings can be further broken up into three major categories:

    **Class Docstrings:** Class and class methods\
    **Package and Module Docstrings:** Package, modules, and functions\
    **Script Docstrings:** Script and functions\


- numpy docstrings
  
  NumPy, SciPy, and the scikits follow a common convention for docstrings that provides for consistency, while also allowing our toolchain to produce well-formatted reference guides. This document describes the current community consensus for such a standard. If you have suggestions for improvements, post them on the numpy-discussion list. 

- Other Conventions

## References

    -   https://www.doxygen.nl/manual/docblocks.html#pythonblocks
    -   https://realpython.com/documenting-python-code/
    -   https://github.com/Feneric/doxypypy
    -   https://www.doxygen.nl/manual/install.html
    -   https://numpydoc.readthedocs.io/en/latest/format.html
    -   https://www.youtube.com/watch?v=YxmdCxX9dMk
    -   https://www.youtube.com/watch?v=TtRn3HsOm1s
