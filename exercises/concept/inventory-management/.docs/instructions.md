# Instructions

You are managing the inventory for a small workshop.
Each entry in the inventory maps an `item` (the key) to a `value` (its status or count), stored in an associative array.

You have five tasks, one for each operation.
Do not print anything other than the requested output.

This program uses a _subcommand interface_.
The first argument names the operation to perform, and the remaining arguments are that operation's own inputs.
In each task, the inventory's initial entries are passed as alternating `item` and `value` pairs.
The starter code in `inventory_management.sh` already handles the `case` dispatch and extracts the task-specific arguments for you.

This exercise needs bash 4.3 or later.
The bash that comes with macOS is older.

## 1. Create an inventory and count its items

Given alternating `item` and `value` arguments, populate an associative array `inventory` and print the number of distinct items it contains.
If no items are given, print `0`.

```bash
bash inventory_management.sh create_inventory "gem" 3 "log" 2 "rock" 1
```

```text
3
```

## 2. Check an item in the inventory

Given an `item` followed by alternating `item` and `value` pairs for the inventory, check whether `item` exists in `inventory`.
If `item` exists (even if its value is an empty string), print `found: <value>`.
Otherwise, print `missing`.

```bash
bash inventory_management.sh check_item "gem" "gem" 3 "log" 2 "rock" 1
```

```text
found: 3
```

## 3. Add or update an item

Given an `item`, a `new_value`, and alternating `item` and `value` pairs for the inventory, set `item` to `new_value` in `inventory`.
If `item` already exists, its value is replaced and the item count does not change.
Print the total number of items on the first line, and `<item> -> <value>` on the second line.

```bash
bash inventory_management.sh update_item "rope" 5 "gem" 3 "log" 2
```

```text
3
rope -> 5
```

## 4. Remove an item from the inventory

Given an `item` and alternating `item` and `value` pairs for the inventory, remove `item` from `inventory` if it is present.
Print the remaining number of items in `inventory`.

```bash
bash inventory_management.sh remove_item "log" "gem" 3 "log" 2 "rock" 1
```

```text
2
```

## 5. List all items in the inventory

Given alternating `item` and `value` pairs for the inventory, print every entry as `<item>: <value>`, one per line, in any order.
If the inventory is empty, print nothing.

~~~~exercism/note
Remember, this exercise is about using associative arrays.
Store the input parameters into an associative array first, and then iterate over that array rather than printing the input arguments directly.
~~~~

```bash
bash inventory_management.sh list_inventory "gem" 3 "log" 2
```

```text
gem: 3
log: 2
```
