# Linux – Managing File Ownership

## Why is managing file ownership important?

File ownership controls **who can read, modify, or execute files** on a system.

This is important for:

- **Security** – prevents unauthorised users from modifying sensitive files
- **Multi-user environments** – many users share the same server
- **System stability** – prevents accidental modification of system files
- **Cloud servers** – ensures services run with the correct permissions

Example use cases:

- Web server files should only be editable by administrators
- Logs might be readable but not editable
- System configuration files must not be modified by normal users

Without ownership controls, **any user could change or delete critical files**.

---

# Viewing File Ownership

Command:

```
ls -l
```

Example output:

```
-rw-r--r-- 1 ubuntu ubuntu 1200 Mar 13 10:30 file.txt
```

Breakdown:

| Section | Meaning |
|------|------|
| `-rw-r--r--` | file permissions |
| `1` | number of links |
| `ubuntu` | owner |
| `ubuntu` | group |
| `1200` | file size |
| `Mar 13` | last modified |
| `file.txt` | file name |

So in this example:

- **Owner:** ubuntu  
- **Group:** ubuntu

---

# Default Permissions When Creating Files and Directories

## Files

Default permission:

```
rw-r--r--
```

Meaning:

| User Type | Permissions |
|------|------|
| Owner | read, write |
| Group | read |
| Others | read |

---

## Directories

Default permission:

```
rwxr-xr-x
```

Meaning:

| User Type | Permissions |
|------|------|
| Owner | read, write, execute |
| Group | read, execute |
| Others | read, execute |

---

# Who Owns a Newly Created File?

When a file or directory is created:

- **Owner → the user who created it**
- **Group → the user's primary group**

Example:

```
ubuntu ubuntu file.txt
```

Owner = `ubuntu`  
Group = `ubuntu`

---

# Why Files Are Not Executable by Default

The execute (`x`) permission allows a file to **run as a program or script**.

Most files are **not programs**, so Linux disables execution by default.

This helps prevent:

- running malicious files accidentally
- security risks on shared systems
- mistakes when creating normal text files

To make a file executable:

```
chmod +x script.sh
```

---

# Changing File Ownership

Command:

```
chown
```

Change owner:

```
sudo chown user file.txt
```

Change owner and group:

```
sudo chown user:group file.txt
```

Example:

```
sudo chown ubuntu:ubuntu file.txt
```

---

## Changing Ownership Recursively

To change ownership for a directory and everything inside it:

```
sudo chown -R user:group directory
```

`-R` means **recursive**.

---

# Related Commands

| Command | Purpose |
|------|------|
| `ls -l` | view file ownership and permissions |
| `chmod` | change file permissions |
| `chown` | change file owner |
| `chgrp` | change group ownership |
| `chmod +x file` | make file executable |

---

# Practical Exercises (Run on Your EC2 VM)

## 1. Check your current user

```
whoami
```

---

## 2. Create a test file

```
touch testfile.txt
```

Check ownership:

```
ls -l
```

You should see something like:

```
-rw-r--r-- 1 ubuntu ubuntu 0 Mar 13 testfile.txt
```

---

## 3. Create a directory

```
mkdir testdir
```

Check permissions:

```
ls -l
```

Notice directories have **execute permissions (`x`)**.

---

## 4. Create a script and make it executable

Create file:

```
touch script.sh
```

Check permissions:

```
ls -l
```

Make it executable:

```
chmod +x script.sh
```

Check again:

```
ls -l
```

You should now see:

```
-rwxr-xr-x
```

---

## 5. Change file ownership

Check current ownership:

```
ls -l testfile.txt
```

Change owner:

```
sudo chown root testfile.txt
```

Check again:

```
ls -l testfile.txt
```

The owner should now be **root**.

---

## 6. Change ownership back

```
sudo chown ubuntu testfile.txt
```

---

# Bonus Commands

Check your groups:

```
groups
```

View detailed file info:

```
stat testfile.txt
```
