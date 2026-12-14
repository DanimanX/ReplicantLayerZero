#pragma once
#include <cstddef>
#include <cstdint>

// Host-side state shown by the 16:9 bezel: live controls plus the numbers the host
// already knows (fps, frame time, audio queue, native-call counters) and the game state
// read from work RAM.
//
// The game-state offsets come from the gunlock decompilation (A5 = 0x408000) and
// were confirmed against a running ROM and its work-RAM dumps:
//   A5-0x5D16  0x4022EA  player 1 score, 8-digit packed BCD (4 bytes)
//   A5-0x5D12  0x4022EE  player 2 score, same format
//   A5-0x5D06  0x4022FA  high score, same format (ROM default 0x01000000 -> 1000000)
//   A5-0x34EC  0x404B14  P1 player struct; +0x80 (0x404B94) = lives word,
//                        +0x82 (0x404B96) = level byte, 0-based ("LEVEL 1" = 0)
//   A5-0x5D1A  0x4022E6  P1 active flag (nonzero once a game has started)
//   A5-0x5D18  0x4022E8  P2 active flag
// Work RAM is mapped at 0x400000..0x43FFFF in the machine, so the wram[] indices
// below are the absolute addresses with 0x400000 subtracted.
struct GameTelemetry {
    // Live controls, true = pressed (derived from the active-low input words).
    bool up = false, down = false, left = false, right = false;
    bool btn1 = false, btn2 = false, btn3 = false, btn4 = false;
    bool start = false, coin = false;

    // Host performance / status.
    float fps = 0.0f;
    float emu_ms = 0.0f;
    float render_ms = 0.0f;
    float audio_ms = 0.0f;
    int render_scale = 1;
    bool hd_textures = false;
    bool native_active = false;        // at least one translated routine is hooked
    unsigned long long native_calls = 0;
    unsigned long long native_bailouts = 0;
    unsigned long long frame = 0;

    // Game state (work RAM).
    unsigned long long score = 0;       // player 1, on-screen value
    unsigned long long hiscore = 0;     // on-screen value
    int lives = 0;                      // player 1
    int round = 0;                      // 1-based area/level number, 0 = not in a game
    int world = 0;                      // 0 = A, 1 = B, ...
    int round_in_world = 0;             // 1..6
    bool playing = false;

    void update_game_state(const uint8_t* wram) {
        auto bcd32 = [&](size_t o) {
            unsigned long long v = 0;
            for (size_t i = 0; i < 4; ++i) {
                const unsigned hi = wram[o + i] >> 4, lo = wram[o + i] & 0x0F;
                if (hi > 9 || lo > 9) return 0ull;           // not BCD yet (uninitialised)
                v = v * 100ull + (unsigned long long)(hi * 10 + lo);
            }
            return v;
        };
        auto be16 = [&](size_t o) { return (unsigned)(wram[o] << 8 | wram[o + 1]); };
        score = bcd32(0x22EA);                               // A5-0x5D16
        hiscore = bcd32(0x22FA);                             // A5-0x5D06
        lives = (int)be16(0x4B94);                           // A4+0x80 (A4 = A5-0x34EC)
        const unsigned level = (unsigned)wram[0x4B96];       // A4+0x82, 0-based
        playing = wram[0x22E6] != 0 || wram[0x22E8] != 0;    // P1 / P2 active flags
        round = (int)level + 1;
        world = (int)((unsigned)(round - 1) / 6u);
        round_in_world = (int)((unsigned)(round - 1) % 6u) + 1;
        if (score > hiscore) hiscore = score;                // the ROM updates it a frame later
    }

    void update_inputs(uint16_t in0, uint16_t in1, uint8_t coin_pins) {
        up    = (in1 & (1u << 0)) == 0;
        down  = (in1 & (1u << 1)) == 0;
        left  = (in1 & (1u << 2)) == 0;
        right = (in1 & (1u << 3)) == 0;
        btn1  = (in0 & (1u << 0)) == 0;
        btn2  = (in0 & (1u << 1)) == 0;
        btn3  = (in0 & (1u << 2)) == 0;
        btn4  = (in0 & (1u << 3)) == 0;
        start = (in0 & (1u << 12)) == 0;
        coin  = (coin_pins & 0x10u) == 0;
    }
};
