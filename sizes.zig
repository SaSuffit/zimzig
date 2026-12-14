const std = @import("std");

const checkGuest = struct {
    name: []const u8,
    firstChoice: []const u8,
    secondChoice: []const u8,
    keepGoing: bool,

    pub fn getName(self: *checkGuest) []const u8{
        return self.name;
    }

    pub fn changeName(self: *checkGuest, name: []const u8) void{
        self.name = name;
    }
};

pub fn print(io: std.Io, message: []const u8) !void{
    try std.Io.File.stdout().writeStreamingAll(io, message);
}

pub fn easyCall(reader: *std.Io.File.Reader) !?[]u8 {
    return try reader.interface.takeDelimiter('\r');
}

//                  ---> MAIN STARTS HERE 
pub fn main(init: std.process.Init) !void{
    const io = init.io;

    var entry = checkGuest{
        .name = "Please enter dir name...",
        .firstChoice = "",
        .secondChoice = "",
        .keepGoing = true
    };

    
    var ibuffer: [1024]u8 = undefined;

    var easyReader = std.Io.File.stdin().readerStreaming(io, &ibuffer);

    
    while(entry.keepGoing){

        try print(io, entry.getName());
        try print(io, "\nPress Enter...\n");

        // --- NOTE ---
        // use the easyCall to wait for the 'Enter' key 
        // and retain buffer of user-input in &ibuffer
        // see: easyReader above
        const input = try easyCall(&easyReader) orelse break;
        const cleaned = std.mem.trimEnd(u8, input, "\r\n ");


        try print(io, "\n\nSeeking....\t");
        try print(io, input);
        try print(io, "\n\n\n");



        if(std.mem.eql(u8, cleaned, "exit")){
            entry.keepGoing = false;
        }

    }
}

                                        // std.debug.print("Currently Indexing... {s}", .{entry.getName()});
                                // var easyRead = std.Io.File.reader(easyFile, easyStore, readChoice);
                        // std.debug.print("Directory to index: \n", .{});
                // easyFile = easyFile.writeAll(buffer);
        // entry.keepGoing = false;

    // const easyFile = std.Io.File.stdout().writeStreamingAll(io, &ibuffer );
    // // const saveObj = std.Io.File.Writer();
    // const toUser = std.Io.File.stdout().writeStreamingAll(io, entry.name);

                // const dir = entry.getName();
        // easyCall("Seeking: {s}", .{dir});


                // for now use the pointers to fill struct
        // entry.firstChoice = std.Io.File.Reader(&ibuffer,);