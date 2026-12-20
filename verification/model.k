import std;
import video_ffmpeg from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let tns: i64[2] = [0, 1];
    let pbs: i64[2] = [8, 512];
    for ci in 0..2 {
        for ti in 0..2 {
            for pi in 0..2 {
                let fmt = if ci == 0 { "mp4" } else { "avi" };
                let tn = tns[ti];
                let pb = pbs[pi];
                var m = video_ffmpeg::MediaOpenSpec { tb_num: tn, tb_den: 1000, stream_count: 2, probe_bytes: pb, duration_ticks: 500 };
                let res = video_ffmpeg::open_media(fmt, m);
                let exp = (ci == 0) && (tn > 0) && (pb >= 16);
                let post = if exp {
                    res.rc == 0 && res.duration_ms == 500 && res.stream_count == 2
                } else {
                    res.rc > 0 && res.stream_count == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
