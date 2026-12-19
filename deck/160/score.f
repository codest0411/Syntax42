set $dir=/tmp
set $nfiles=42
set $meandirwidth=6
set $filesize=7k
set $nthreads=6
set $runtime=42
set $iosize=4k

define fileset name=syntax42set,path=$dir,size=$filesize,entries=$nfiles,dirwidth=$meandirwidth,prealloc

define process name=challenger,instances=1
{
  thread name=worker,memsize=10m,instances=$nthreads
  {
    flowop openfile name=open_op,filesetname=syntax42set,fd=1
    flowop readwholefile name=read_op,fd=1,iosize=$iosize
    flowop writewholefile name=write_op,fd=1,iosize=$iosize
    flowop fsync name=sync_op,fd=1
    flowop closefile name=close_op,fd=1
    flowop hog name=compute_op,value=42
  }
}

run $runtime
