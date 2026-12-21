namespace video_ffmpeg;

import std;
import .internal.video_ffmpeg_core;

struct MediaOpenSpec {
    tb_num:         i64 = 1,
    tb_den:         i64 = 90000,
    stream_count:   i64 = 2,
    probe_bytes:    i64 = 1024,
    duration_ticks: i64 = 90000,
}

struct MediaHandle {
    ok:           bool = false,
    rc:           i64  = 0,
    stream_count: i64  = 0,
    duration_ms:  i64  = 0,
}

inline fn ffmpeg_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported_media_container"; }
    if rc == 2 { return "invalid_timebase"; }
    if rc == 3 { return "truncated_or_empty_media"; }
    return "unknown_error";
}

inline fn open_media(container: const u8[:], req: MediaOpenSpec&) -> MediaHandle {
    if !video_ffmpeg_core::supported_container(container) {
        return MediaHandle { ok: false, rc: 1, .. };
    }
    if req.tb_num <= 0 || req.tb_den <= 0 {
        return MediaHandle { ok: false, rc: 2, .. };
    }
    if req.stream_count <= 0 || req.probe_bytes < 16 || req.duration_ticks < 0 {
        return MediaHandle { ok: false, rc: 3, .. };
    }
    return MediaHandle {
        ok:           true,
        rc:           0,
        stream_count: req.stream_count,
        duration_ms:  video_ffmpeg_core::ticks_to_ms(req.duration_ticks, req.tb_num, req.tb_den),
    };
}
