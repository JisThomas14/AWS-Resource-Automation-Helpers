#Script for manual scan of images in ECR for vulnerabilities

# List all repositories
repositories=$(aws ecr describe-repositories --query 'repositories[*].repositoryName' --output text)

# Loop through each repository
for repo in $repositories; do
    echo "Scanning repository: $repo"

    # List all image tags in the repository
    image_tags=$(aws ecr list-images --repository-name $repo --query 'imageIds[*].imageTag' --output text)

    if [ -z "$image_tags" ]; then
        echo "No images found in repository: $repo"
    else
        # Loop through each image tag and start a scan
        for tag in $image_tags; do
            if [ -n "$tag" ]; then  # Check if the tag is not empty
                echo "Starting scan for image: $repo:$tag"
                aws ecr start-image-scan --repository-name $repo --image-id imageTag=$tag
            fi
        done
    fi
done


