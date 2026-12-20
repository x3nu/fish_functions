function take --description 'create a folder and immediately enter it'
    mkdir -p $argv; and cd $argv
end
