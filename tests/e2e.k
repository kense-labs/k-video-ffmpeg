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
    assert(video_ffmpeg::ffmpeg_diagnostic(0) == "ok");
    assert(video_ffmpeg::ffmpeg_diagnostic(1) == "unsupported_media_container");
    assert(video_ffmpeg::ffmpeg_diagnostic(2) == "invalid_timebase");
    assert(video_ffmpeg::ffmpeg_diagnostic(3) == "truncated_or_empty_media");
    assert(video_ffmpeg::ffmpeg_diagnostic(99) == "unknown_error");
    var cov_s_1 = video_ffmpeg::MediaOpenSpec { tb_num: 1, tb_den: 90000, stream_count: 0, probe_bytes: 512, duration_ticks: 180000 };
    let cov_r_1 = video_ffmpeg::open_media("mp4", cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 3);
    let cov_e1 = video_ffmpeg::open_media("avi", m);
    assert(!cov_e1.ok && cov_e1.rc == 1);
    print("E2E OK");
}
