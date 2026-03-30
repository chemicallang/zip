public namespace zip {

public struct zip_t {}

public struct ffi {
    @extern
    func zip_open(zipname : *char, level : int, mode : char) : *mut zip_t;

    @extern
    func zip_close(zip : *mut zip_t) : void;

    @extern
    func zip_entry_open(zip : *mut zip_t, entryname : *char) : int;

    @extern
    func zip_entry_close(zip : *mut zip_t) : int;

    @extern
    func zip_entry_write(zip : *mut zip_t, buf : *void, bufsize : usize) : int;

    @extern
    func zip_entry_fwrite(zip : *mut zip_t, filename : *char) : int;

    @extern
    func zip_entry_read(zip : *mut zip_t, buf : *mut *mut void, bufsize : *mut usize) : isize;

    @extern
    func zip_entry_noallocread(zip : *mut zip_t, buf : *mut void, bufsize : usize) : isize;

    @extern
    func zip_entry_fread(zip : *mut zip_t, filename : *char) : int;

    @extern
    func zip_entry_name(zip : *mut zip_t) : *char;

    @extern
    func zip_entry_index(zip : *mut zip_t) : isize;

    @extern
    func zip_entry_isdir(zip : *mut zip_t) : int;

    @extern
    func zip_entry_size(zip : *mut zip_t) : u64;

    @extern
    func zip_entries_total(zip : *mut zip_t) : isize;
}

}
