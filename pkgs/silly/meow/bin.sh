if (($# == 0)); then
    echo "meow"
    exit 0
fi

for i in "$@";
do
    echo "meow $i"
done