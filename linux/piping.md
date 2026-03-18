# Linux – Piping and Redirection

## What is piping?

Piping is a way to **send the output of one command directly as input to another command**.

It allows you to **chain commands together** to perform more complex operations.

---

## What character is used for piping?

The pipe symbol:

```
|
```

---

## How is piping different to redirection (`>` and `>>`)?

| Feature | Piping (`|`) | Redirection (`>` / `>>`) |
|---|---|---|
| Purpose | Sends output to another command | Sends output to a file |
| Flow | command → command | command → file |
| File created? | No | Yes |
| Overwrites file? | N/A | `>` overwrites, `>>` appends |

---

# Redirection Explained

## `>` (overwrite)

Sends output to a file and **overwrites anything already in the file**.

Example:

```
ls > files.txt
```

- Creates `files.txt` if it doesn't exist
- Replaces contents if it does exist

---

## `>>` (append)

Sends output to a file and **adds it to the end**.

Example:

```
ls >> files.txt
```

- Keeps existing content
- Adds new output at the bottom

---

## Example Difference

```
echo "hello" > test.txt
```

File now contains:

```
hello
```

Then:

```
echo "world" > test.txt
```

File now contains:

```
world
```

(Previous content overwritten)

---

Now using append:

```
echo "hello" > test.txt
echo "world" >> test.txt
```

File contains:

```
hello
world
```

---

# Example of using piping once

```
ls | grep txt
```

Explanation:

- `ls` lists files
- `grep txt` filters files containing "txt"

---

# Example of using piping twice

## Example 1 (search + sort)

```
ls | grep txt | sort -r
```

- List files
- Filter `.txt`
- Sort in reverse order

---

## Example 2 (head + tail)

```
ls | head -3 | tail -2
```

- Take first 3 results
- Then take last 2 of those

---

# Example of piping twice and sending output to a file

```
ls | grep txt | sort -r > output.txt
```

- Filters `.txt` files
- Sorts them
- Saves result to `output.txt`

---

# Useful Commands for Piping

| Command | Purpose |
|---|---|
| `ls` | list files |
| `grep` | search text |
| `sort` | sort output |
| `head` | first lines |
| `tail` | last lines |
| `echo` | print text |

---

# Practical Exercises (Run on Your EC2 VM)

## 1. Create test files

```
touch a.txt b.txt c.log d.txt e.log
```

---

## 2. Filter `.txt` files

```
ls | grep txt
```

---

## 3. Sort results

```
ls | grep txt | sort
```

---

## 4. Reverse sort

```
ls | grep txt | sort -r
```

---

## 5. Combine head and tail

```
ls | head -3 | tail -2
```

---

## 6. Save output to file (overwrite)

```
ls | grep txt > results.txt
```

---

## 7. Append output to file

```
ls | grep log >> results.txt
```

---

# Key Idea

- `|` = pass output to another command  
- `>` = send output to a file (overwrite)  
- `>>` = send output to a file (append)  

Example chain:

```
command1 | command2 | command3 > file.txt
```

---

# Why This Matters

These are heavily used in:

- Linux systems
- AWS environments
- DevOps workflows
- Log filtering and analysis