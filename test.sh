# Minor edit
#!/bin/bash

# Test the encryption function
echo "Testing encryption..."
input_file="test_input.txt"
output_file="test_output.txt"
echo "Hello World!" > "$input_file"
bash main.sh -e "$input_file" "$output_file"
if [ $? -ne 0 ]; then
    echo "Error: Encryption test failed"
    exit 1
fi
rm "$input_file" "$output_file"

# Test the decryption function
echo "Testing decryption..."
input_file="test_input.txt"
output_file="test_output.txt"
echo "Hello World!" > "$input_file"
bash main.sh -e "$input_file" "$output_file"
bash main.sh -d "$output_file" "decrypted.txt"
if [ $? -ne 0 ]; then
    echo "Error: Decryption test failed"
    exit 1
fi
rm "$input_file" "$output_file" "decrypted.txt"

echo "All tests passed!"