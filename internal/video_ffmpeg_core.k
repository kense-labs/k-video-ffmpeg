namespace video_ffmpeg_core;

import std;

fn supported_container(fmt: const u8[:]) -> bool {
    return fmt == "mp4" || fmt == "mkv" || fmt == "webm" || fmt == "ts";
}

fn ticks_to_ms(ticks: i64, num: i64, den: i64) -> i64 {
    return (ticks * num * 1000) / den;
}
