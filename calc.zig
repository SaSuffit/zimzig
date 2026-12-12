const std = @import("std");

const Car = struct {
    make: []const u8,
    started: []const u8,
    speed: u16,


    pub fn accelerate(self: *Car) void{
        self.speed += 10;
    }

    pub fn start(self: *Car) void{
        std.debug.print("{s} Engine started {s}\n", .{self.make, self.started});
    }

    pub fn checkSpeed(self: *Car) u16{
        return self.speed;
    }
};

pub fn main() void{
    var myCar = Car{
        .make = "Volvo",
        .speed = 60,
        .started = "Vroom Vroom!"
    };
    
    myCar.start();
    std.debug.print("You begin pulling out of the driveway!\n", .{});
    myCar.accelerate();
    std.debug.print("You'll be speeding if you reach {d}\n", .{myCar.checkSpeed() + 10});
    const currentSpeed = myCar.checkSpeed();
    std.debug.print("Current speed: {d}", .{currentSpeed});
}