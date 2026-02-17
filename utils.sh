#!/bin/bash

# Function to generate a random encryption key
generate_key() {
    openssl rand -base64 32
}

# Function to generate a random encryption initialization vector
generate_iv() {
    openssl rand -base64 16
}