import std;
import video_ffmpeg from "..";

fn main() {
    var m = video_ffmpeg::MediaOpenSpec { tb_num: 1, tb_den: 90000, stream_count: 2, probe_bytes: 512, duration_ticks: 180000 };
    let r = video_ffmpeg::open_media("mp4", m);
    assert(r.ok && r.stream_count == 2 && r.duration_ms == 2000);

    var bad = video_ffmpeg::MediaOpenSpec { tb_num: 0, tb_den: 90000, stream_count: 2, probe_bytes: 512, duration_ticks: 90000 };
    let e = video_ffmpeg::open_media("mp4", bad);
    assert(!e.ok && e.rc == 2);
    assert(video_ffmpeg::ffmpeg_diagnostic(e.rc) == "invalid_timebase");
    print("E2E OK");
}
