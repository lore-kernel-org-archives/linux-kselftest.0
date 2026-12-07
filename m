Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678572;
	b=fOCMezAIcqevtDyXcaVt0VqEK8bXhixvbN1nH4FCq8icfcZCGduIuO+4ycXg/tlHnaDs
	 OhCNEWgz40yI7JhY2/2S3b/wYKs370nUjrylu9irzr4d/THlXeq6eVtkobnQDIqB9rJmx
	 YR0LFOVGE/t6m8ACzdfBGUicAHkCHSr3k6FRDW3Q4ifInVj+kZ6c+U0szSWgYSUbpltM5
	 bvMboyigjoHPOQpx/lKRc9qSnN7b8xhPdbgtyJ0Bb2WsFPfjb0/tGrCyphGCK3Gbd3Iw/
	 ROgFmP08xMK0kXOaKFxNqGTVXBkSURTJkbkVfr/bcFk/s/7Gj2qLaa4RcuwaN6d3tYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8qGF0KNOWvq7GS3Suaequ8evSKPRV/AeEpu+tsVLNfI=;
	b=PCpBMTeumJiJBBRsso9bsWmVoxGh+qGZgZeKtGYehRIqX6Wdsysgi6hz93nvKJzmXubg
	 VYmnRRG73Un6UEahR3a5HhpmFneLushH/g4kRoofzP/3hyqjVf3jXtOES++8gsDkq5ZDk
	 vRwCqAALRSntB+BfOGU9A2SZhfbbBBrnCMRr6oIq7AKHN4LNX5ySZX5tEmzx2t4zrMtsN
	 Tm5PfUdWWAKJrkMi7RvaQkQdXcHtvpwEOkeSSmLMxFlxfy08kLN7auzzwMG0RJlCvc0lN
	 6b3adfQ++NUU9gCIb13h7Munh+SIMfpa8jtuB2cEFWe3lM69+2VO/qc9KN9UfCLWXpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQ5qA8X5;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C7F5606A31D
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 21:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C7F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQ5qA8X5
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so1682750a12.0
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 13:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796678571; x=1797283371; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8qGF0KNOWvq7GS3Suaequ8evSKPRV/AeEpu+tsVLNfI=;
        b=YQ5qA8X520ArhcPK1vTppCfcobSzfz1WtHSp8AxqSG/wmJwCfs+7hgG9KBciPYMrLT
         /jf9JXwOCAztyyFvHVUDJK844e2w4uvLcw2fy9Os17ib6DZ5y5dsMnX1N/IwfcNMwbZ+
         RkGk0chCXZGItmk22ppp7Gkp7PHjQwfdGM19Ah3zJR0cxuZTbFNHto/UqcH03LH68Zn3
         0+Vrvc7G3RWUCS8TtjPPT+1yqGvrd7blnl0X5Cj0oGyr72qgwZKc8webY8uNpcHyHEyR
         2rtYVFG99mXS6nYxwNixEa1n1uYpQ55vzSm6U0cxiN7C3cyl3XmulaaA5+d6Wb+HTrAF
         YiKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678571; x=1797283371;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8qGF0KNOWvq7GS3Suaequ8evSKPRV/AeEpu+tsVLNfI=;
        b=NqHiFR3O6lmJwuM458+fzWSY8pL29O/GqHo8HbQ3dhmqHyP838YXEt3mRpiefiTh/n
         1H59gL2snxN1RpysSyppEjCPbWAv7mYQMoiX4HPYlflpxm1FkzzPNbNcAC1AUDxRuak5
         03OWNeefNikQ8sjA3z6quf0oPXmCrujhds1DQwZzWzs0KrWYdzeY+h62gA0MiZWuaWNS
         KUSntreTjwUp3qQdYGJgzBAg3NJUo16q7+q8rMmHRWYoNspkzHLGcJ6A4a2AbbvMKYtf
         ZPv++cDsM5lno26lFvXCeluQrE/E04W0yapRfe3EsZZFBeyz9YjX2QXhhGCeL2a0ph11
         3bDA==
X-Forwarded-Encrypted: i=1; AL+hErFqGJpZ9AH+VQ3GUSp3iahnAbR2dQHR04G+cxyAlihStGeyYGDE/D1ERUN3Ap8WXeT2jYm7BdOtgtw371e+wf4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YXXmSv0dG2f/tyRhn6khCFuO1KgLss2bxftT3I6lZkGGC9g2z
	4phntN65RPZ3+jdVk+jkr6gJoFlkEiZrScYZdshRmH69IP4VqmkLXCe+H7Aa8AlR
X-Gm-Gg: AZFdTZdx412g8l7xrCJoYsSbQ4/5shXGaIELFSeBcWju2ehWYsYbByOD2cjz/Lwalo8
	4Qgsk+PVJqD8aBnU/fNoqBfJWxh/fTxBMGrX+IPyhsPdZG6nsSRHQZl/gn3LeoRhF2GyLbxukHh
	+vvSheDILwgzwwOqe31ZykQCXpRpdL4EJsR09Ywvcev2oG1BI297mHzqkQQARzlpoDHWHLiU4J8
	h86FyTbWDfrlbIwggdWHDnV+cx6Pw/zpRV+L8o47NtWDp0rsL3F+g8KOg3hbvKq5T0XirXYXxFP
	2DJ2uqR4Q7hGPz9IXJRou1MRHl4NJ9FM/iTXUScd/VUC6xj8OYMBj3cPGltR+CPNc1WbD/E/OPY
	xjmrvtTUnfNxJH4H3ppwJB9uPLWGOZWGaT2fAPHc/kFQtp/6pAOboDSZopubZyVeR1hWncW4bT6
	T/TsbwfKqAbjBQf5dGSTn/M0GFDNPNAr85mXgHKDyxWkGKb7js4kXqjyLzN9jrOnKAdY9MacHAl
	TsVtkz1Asr4ZyjYtQMl5oMCIwmaPrlZcvWrya0Hny/0bm7Jt67K2TAJyEGD3aA1bpFnwy8Situx
	7FAE04bs6l3ftOQg6MizUkm4zPFTAdCbbOjmVYIn0y7U4zS+xGv2MmNNY4mQHXXNfwV3tBwpDAQ
	ofF8FHV2Nd9mkFnN2i/jwR1SJ40oA2lIf3hiaJdmlf+Uj0+2MEE8zD/ZvmYJ7AsU=
X-Received: by 2002:a05:6300:67c2:b0:400:476a:77f5 with SMTP id adf61e73a8af0-4155ef10b9amr12924873637.7.1796678571456;
        Mon, 07 Dec 2026 13:22:51 -0800 (PST)
Received: from EECS-EME049-L01.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235ac4d5sm5423195a12.15.2026.12.07.13.22.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:22:50 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [RFC PATCH bpf-next 0/4] bpf: Track 4-byte spills into the half of a slot closer to FP
Date: Mon,  7 Dec 2026 13:22:23 -0800
Message-ID: <20261207212227.1207691-1-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The verifier tracks a spill only at the start of an 8-byte stack slot.
A 4-byte store into the other half, closer to FP, makes that half
STACK_MISC, so the stored value is unknown when it is loaded back.

Compilers put two 32-bit variables in one slot: clang and gcc do so at
-O0 for plain C locals, and at -O2 for volatile ones. We
found the case with programs generated by our own compiler. A minimal
socket filter, which uses the reloaded value as the bound of an index:

  r6 = 0
  *(u64 *)(r10 - 16) = r6
  *(u64 *)(r10 - 24) = r6
  *(u64 *)(r10 - 8) = r6
  call bpf_get_prandom_u32
  w1 = 3
  *(u32 *)(r10 - 4) = r1    ; accepted with r10 - 8 here
  w2 = *(u32 *)(r10 - 4)    ; and here
  w0 &= 255
  if w0 > w2 goto out
  r0 <<= 2
  r3 = r10
  r3 += -24
  r3 += r0
  r0 = *(u32 *)(r3 + 0)
out:
  r0 = 0
  exit

is rejected today (log of this program on bpf-next):

  invalid variable-offset read from stack R3 var_off=(0x0; 0xfffffffffffffffc) off=0 size=4

On little endian, the half of a slot closer to FP holds the high 32
bits of the slot:
- patch 1 gives a 4-byte fill of that half, from an 8-byte scalar
  spill, the high 32 bits of the spill;
- patch 2 makes a 4-byte scalar store into that half, when the other
  half holds the low 32 bits of a scalar spill, an 8-byte scalar spill
  of both halves;
- patch 3 keeps the high 32 bits of an 8-byte spill at a checkpoint
  where only that half is alive (today the spill becomes STACK_MISC);
- patch 4 adds tests.
Big endian is unchanged.

This is an RFC for two questions:

1. Is the verification cost acceptable? veristat over the selftests
   (8049 programs), without (A) and with (B) the series:

   File / program                      Insns A  Insns B  States A  States B
   bpf_qdisc_fq bpf_fq_enqueue             408      484       136       163
   bpf_qdisc_fq bpf_fq_init                167      243        47        74
   bpf_qdisc_fq bpf_fq_reset               297      553        98       195
   plain_c_bpf_qdisc_fq (same three as bpf_qdisc_fq)
   test_tcp_custom_syncookie             12913    21093      4671      8647
   profiler1 ..._sys_enter_kill           3628     3635       573       580
   profiler2 ..._sys_enter_kill            833      849       231       239
   verifier_trip_count
     clamp_nested_unrolled_loop_...         13       15         9        10
   for_each_hash_map_elem test_pkt_access  123      119        44        42
   xdp_lb_bench                           4276     4276       806       811
   mmap_inner_array add_to_list_...         33       33         9        10
   test_sockhash_kern bpf_prog2             35       35         8         9

   Four programs go from failure to success, all in the changed or new
   selftests: addr_offset_to_skb_data, imprecise_scalar_spill_half_dead,
   spill32_into_high_half and spill32_into_high_half_checkpoint. No
   other program changes its verdict, instruction or state count.

   The increases come from loops that store a 32-bit value into the
   half closer to FP. Without the series the slot is STACK_MISC at
   once; with it, the slot is a scalar that widening takes several
   iterations to make unknown. In bpf_fq_init, fp-16 is 1, then
   {1, 0x100000001}, then [1, 2^63-1], then unknown. In
   tcp_custom_syncookie, the store to r10 - 60 makes the loop at insn
   239 widen 48 times, against none without the series. Patch 3 adds
   no cost of its own: without it, the numbers above are the same.
   One way to reduce the cost would be to merge only when the slot is
   not written inside a loop, or to widen such a slot to STACK_MISC at
   once; we would like your view before trying.

2. Should the other half be tracked as well? A 4-byte store into the
   half farther from FP still keeps a 4-byte spill, and the half closer
   to FP is lost. Keeping both there would make the slot differ from
   the stored register, so its equation would have to be forgotten; an
   earlier version that did so made verifier_trip_count tests much
   slower to verify. Is an equation over the low 32 bits of a slot
   something you would want? Likewise, a store into the half closer to
   FP when the other half holds STACK_MISC could make a spill whose low
   32 bits are unknown; we left it out, as we have no program that
   needs it.

Testing, on x86_64 with the selftests config, the same build with and
without the series:
- test_progs, test_progs-no_alu32 and test_progs-cpuv4 -t verifier:
  with the series, all pass except 7 groups (below). Without it, the
  same 7 groups fail, plus the 7 tests that need the series: the 3
  changed expectations and the 4 new tests that check the tracking.
- test_progs (all tests): no test fails with the series that passes
  without it. Without the series, livepatch_trampoline and
  stacktrace_build_id also failed once.
- veristat over 168 programs from our compiler: no verdict changes, 10
  instruction count changes, 9 of them downwards.
- Not run: big endian, where the series changes nothing; the changed
  expectations are selected by __BYTE_ORDER__.

The 7 verifier groups that fail on this machine (verifier_ctx,
default_trusted_ptr, kfunc_uninit, kfunc_uninit_multi, private_stack,
tailcall_jit, zext) need bpf_testmod, which does not load here
(register_btf_kfunc_id_set returns -EINVAL with pahole v1.31). They
fail the same way without the series.

Swarn Priya (4):
  bpf: Fill the high half of an 8-byte scalar spill
  bpf: Track 4-byte spills into the half of a slot closer to FP
  bpf: Keep the high 32 bits of a spill whose other half is dead
  selftests/bpf: Test 4-byte spills into the half of a slot closer to FP

 include/linux/bpf_verifier.h                  |   1 +
 kernel/bpf/states.c                           |  17 +-
 kernel/bpf/verifier.c                         | 116 ++++++++
 .../selftests/bpf/progs/verifier_equations.c  |  14 +
 .../selftests/bpf/progs/verifier_spill_fill.c | 263 +++++++++++++++++-
 5 files changed, 402 insertions(+), 9 deletions(-)


base-commit: a1cee05b9e57ac871fbc20ff7dfc093b22b9923f
-- 
2.53.0

