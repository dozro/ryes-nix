publicIP="$(curl --no-progress-meter -6 --max-time 5 https://ifconfig.co || (echo "no luck determinining your IP Address" && exit 1))"
echo "Your public ip is: $publicIP"