# Instructions

You are throwing a party, and you want a script to help you with the invitations.

You have five tasks, and they all belong to the same script.
The first argument names the task to perform.
The script you are given already runs specific blocks of code for each task; your job is to fill in those blocks.

The output must match exactly, including blank lines and spaces.

## 1. Print the poster

Print the poster for the party.
This task has no other arguments.

```text
$ bash party_invitations.sh poster
*****************************
*     YOU ARE INVITED!      *
*                           *
*    Cake, games and fun    *
*****************************
```

## 2. Write a personal invitation

The arguments are the name of a guest, the name of the host, and the time the party starts.
Print an invitation with those details filled in.

```text
$ bash party_invitations.sh invite Maya Sam '3 pm'
Dear Maya,

Please come to Sam's party.
It starts at 3 pm.

See you there!
```

## 3. Print the reply template

You want to give your friend a template for writing replies, so they can use it in a script of their own.
Print the template exactly as shown below.
Nothing in it should be replaced: the dollar signs and parentheses must appear in the output.
This task has no other arguments.

```text
$ bash party_invitations.sh template
Name: $guest
Number of people: $((adults + children))
Reply sent: $(date)
I can spend up to $20 on a present.
```

## 4. Save the directions

The arguments are a file name, the name of a guest, and the address of the party.
Write the directions to the file, replacing anything already there.
Print nothing.
File names may contain spaces.

```text
$ bash party_invitations.sh directions maya.txt Maya '12 Elm Street'
$ cat maya.txt
Directions for Maya

Go to 12 Elm Street.
Look for the balloons on the gate.
```

## 5. Cheer for a reply

The argument is the reply that a guest sent back.
Print the reply in uppercase.

The `tr` command can change the letters, and it reads from standard input.
Give it the reply using a here string.

```text
$ bash party_invitations.sh cheer 'Yes, I will be there!'
YES, I WILL BE THERE!
```
