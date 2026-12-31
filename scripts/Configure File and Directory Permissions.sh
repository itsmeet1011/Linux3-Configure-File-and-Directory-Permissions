#1. Create public_documents, team_documents, and private_documents.
cd $HOME
mkdir public_documents private_documents team_documents

#2. Set directory permissions to 755, 770, and 700 respectively.
ls -l
chmod 755 public_documents
chmod 770 team_documents
chmod 700 private_documents
ls -ld public_documents team_documents private_documents

#3. Create three files in each directory and set representative permissions of 644, 660, and 600.
touch public_documents/file{1,2,3}
touch private_documents/file{1,2,3}
touch team_documents/file{1,2,3}
ls -l public_documents/ private_documents/ team_documents/
chmod 644 public_documents/file1 private_documents/file1 team_documents/file1
chmod 660 public_documents/file2 private_documents/file2 team_documents/file2
chmod 600 public_documents/file3 private_documents/file3 team_documents/file3
ls -l public_documents/ private_documents/ team_documents/

#4. Remove and restore file read permission, attempting to read each time.
echo "test data" > public_documents/file1
chmod u-r public_documents/file1
cat public_documents/file1
chmod u+r public_documents/file1
cat public_documents/file1

#5. Remove and restore file write permission, attempting to modify each time.
chmod u-w public_documents/file1
echo "new data" >> public_documents/file1
chmod u+w public_documents/file1
echo "new data" >> public_documents/file1
cat public_documets/file1

#6. Create a shell script, attempt to execute it without execute permission, add execute permission, and run it.
vi public_documents/test.sh
ls -l public_documents/
./public_documents/test.sh
chmod u+x public_documents/test.sh
./public_documents/test.sh

#7. Record the current umask, set 027 and create a file and directory, then set 077 and create another file and directory.
umask
original_umask=$(umask)
umask 027
touch umask027_file
mkdir umask027_dir
umask 077
touch umask077_file
mkdir umask077_dir
ls -l umask027_file umask077_file
ls -ld umask027_die umask077_dir

#8. Compare default permissions, restore the original umask, and perform one recursive permission change on a test directory.
umask $original_umask
mkdir recursive_test
touch recursive_test/file1 recursive_test/file2
chmod -R 700 recursive_test
ls -lR recursive_test

