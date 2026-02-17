# Minor edit
#!/bin/bash

# Load configuration
source config.sh

# Check if the encryption key and initialization vector are set
if [ -z "$ENCRYPTION_KEY" ] || [ -z "$ENCRYPTION_IV" ]; then
    echo "Error: ENCRYPTION_KEY and ENCRYPTION_IV must be set in the .env file"
    exit 1
fi

# Parse arguments
while getopts ":e:d:h" opt; do
    case $opt in
        e)
            encrypt "$OPTARG" "${@:2}"
            ;;
        d)
            decrypt "$OPTARG" "${@:2}"
            ;;
        h)
            echo "Usage: $0 -e input.txt output.txt"
            echo "Usage: $0 -d input.txt output.txt"
            exit 0
            ;;
        \?)
            echo "Invalid option: -$OPTARG"
            exit 1
            ;;
        :)
            echo "Option -$OPTARG requires an argument."
            exit 1
            ;;
    esac
done

# Encryption function
encrypt() {
    input_file=$1
    output_file=$2

    # Check if the input file exists
    if [ ! -f "$input_file" ]; then
        echo "Error: Input file $input_file not found"
        exit 1
    fi

    # Encrypt the file
    openssl enc -aes-256-cbc -K "$ENCRYPTION_KEY" -iv "$ENCRYPTION_IV" -in "$input_file" -out "$output_file"
    if [ $? -ne 0 ]; then
        echo "Error: Failed to encrypt file"
        exit 1
    fi
}

# Decryption function
decrypt() {
    input_file=$1
    output_file=$2

    # Check if the input file exists
    if [ ! -f "$input_file" ]; then
        echo "Error: Input file $input_file not found"
        exit 1
    fi

    # Decrypt the file
    openssl enc -d -aes-256-cbc -K "$ENCRYPTION_KEY" -iv "$ENCRYPTION_IV" -in "$input_file" -out "$output_file"
    if [ $? -ne 0 ]; then
        echo "Error: Failed to decrypt file"
        exit 1
    fi
}