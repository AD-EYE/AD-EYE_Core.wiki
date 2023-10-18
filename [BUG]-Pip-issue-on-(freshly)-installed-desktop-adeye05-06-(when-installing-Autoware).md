# The pip error prompt is as follows:

```
Error processing line 1 of /home/adeye/.local/lib/python3.5/site-packages/distutils-precedence.pth:

  Traceback (most recent call last):
    File "/usr/lib/python3.5/site.py", line 173, in addpackage
      exec(line)
    File "<string>", line 1, in <module>
    File "/home/adeye/.local/lib/python3.5/site-packages/_distutils_hack/__init__.py", line 194
      f'spec_for_{name}',
                       ^
  SyntaxError: invalid syntax

Remainder of file ignored
Traceback (most recent call last):
  File "/home/adeye/.local/bin/pip3", line 5, in <module>
    from pip._internal.cli.main import main
  File "/home/adeye/.local/lib/python3.5/site-packages/pip/_internal/cli/main.py", line 57
    sys.stderr.write(f"ERROR: {exc}")
```
## Fix
```****# ## ### ```****```****
1) Remove all traces of pip and pip3 from the system:
- sudo apt-get --purge autoremove python-pip
- sudo apt-get --purge autoremove python3-pip
- check with ubuntu commands whereis and which if there are alternative binaries/locations where the command pip or pip3 is called and remove all of them. For us, we had to remove the following path, because every time we typed pip3.5 or even 3.5, it would reproduce an error with the following prompt:

Error processing line 1 of /home/adeye/.local/lib/python3.5/site-packages/distutils-precedence.pth:
Therefore, we also removed the site-packages folder from the path /home/adeye/.local/lib/python3.5/ (or similar).

2) Install pip through the for both python 2 and python 3:
- sudo curl -fsSL https://bootstrap.pypa.io/pip/2.7/get-pip.py | sudo python
- sudo curl -fsSL https://bootstrap.pypa.io/pip/3.5/get-pip.py | sudo python3

With this, one has a pip version of 20.3.4 for python2 and also for python 3 (with pip3).`

```

