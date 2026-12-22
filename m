Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904506;
	b=KT44ntANuZpfTNKT6YBRtuodfoYGFfE7byoMYaIt4l1ebAIs42cYYAtMRUN13mA1poQP
	 vp/tM7BPQP9BuiVU+uS44f5TDQlLEVbu3JH0GmHDQvfJ2X8+qIAxysHmq3g0/k8d2FnDT
	 azebZdVVrGPveykO/z6dWEj8u4r4/2v8y9MVsNBCRTTHFQB8uRXXiIP01D/4y08/gjkj5
	 nFoZg7/X3+OrnbvDwjMsN9Pwv9gw2gGqO/l5ek7Xbrt3D5eu80AlSmkNEf9SVA7JygWcP
	 qvP8MCsZ+lWeQkbJ/Bqff4a/zdSzqXHXf2kh1W67ai/6v+LFRg6b9cxQls2bwU4m2ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bgIGWYIYjgPR8S/CU4hSHoYIovj5f3xv0O17anSbjM4=;
	b=ZukWyvuzjpsmq6l/xusOhaK45M84ddJhUMNbmGVRGe398jxWUTGIALOC6Mlx92KPsC2c
	 KJyCMZTfbYrp48aFgRv+Ev11vC7ApqGI3H4TozmT/KPjo3sE+0ApqpyHUViDF+06A5eae
	 kALnbgxRjYNNqlpyej6QIBvIYJYX3TL88fY2+mVnJLNy1AXmZwWcxhrJBI7AtUTG19IH9
	 BJdceyagXHMsDAmRB80KK3qSuVJsklHWscghp+1NtnVGh8fN6jv4kUZKvLwH0UTwRN//e
	 jr85a4Eg6x3vcm6m14lgowl3QG+Lp7hYdX1x+YFitMhWjUabGF8kuh44PUXi9cbKBuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uxThgHES;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E9E606A338
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 01:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28E9E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uxThgHES
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f1d18fbb98so2231375ad.3
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 17:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904504; x=1798509304; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bgIGWYIYjgPR8S/CU4hSHoYIovj5f3xv0O17anSbjM4=;
        b=uxThgHESJ+JE6hURsW8z9qNkJGl9pPCz6Mj0NmccGtnmV90WYbdLzDoUNsQJsNqAbP
         SweIx5jdOtPMLUeLne/77hkMjXxdapcyGC4NGvViNcv67Mlw252O8vu2oGEUePPtKNnD
         WdtGITBOPfz0G1cj69wyMiRsfM3sxKG7E5ti2PXyuH4D2x+/z4wGKH6r9hMPsNmltEU2
         22Wcfc3atbuIdlF+KFBZnw/NenqscE5g27Cjg0HhIMKXOKpkis4ElozHrhQav/hJ2tM+
         Wr2fJpEeZry6azy80oY3wYabXeORiHX1sTZ33ftu72qdecr2qKaWZVO1CVf7b6ImRlvl
         xl1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904504; x=1798509304;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bgIGWYIYjgPR8S/CU4hSHoYIovj5f3xv0O17anSbjM4=;
        b=kZJu316ixJZm7HiW3WYaQxghVoMOEzt1epY+cpHR7mtbnsy8ORvD1cF/LiDXSePmfm
         q/TfX52kHSiYd5jYFN+DAZ1C/i9RlEpTazsAyah0JhgKrPJF6s0YhF7jC/OeAq4i5PKI
         zovwfnozOmVH+p7IdopZKGsrqDWBMUWZJD/x3Gczc6qrWpgyh8BxQ2/dtOiG2JLdYMXk
         yVIf4TF5vzVXonWGGhl/yTF9a7FaHMYIuxGSBLq0+h16vPgIaGKOWPrVfUNJD131BURI
         h+2enTD8IaPtO8QgYWtkSOKSpUOszGZeNOGOiBn7V2cMXDiJcklwKPaA1DtKXkjS9Yfi
         ZATQ==
X-Forwarded-Encrypted: i=1; AL+hErFoObWzWyvBrtS/oMS3Qc75/QsmAKWpmuN1CQPy8V9ALB8zgS7pP8ljoPpDkqr24N5H7IW/fGqnYXHdzCHPI7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6vU9t9f9PoUp0efUjrdJ/Wp1TYbEuJFTjbtR2Y0ENYuREkcde
	Ccrf9qeYbZqx+AhT+Z1yVbRyoNTTKWWpI1AiCmH0xsUrs/qeKqYOpwpB
X-Gm-Gg: AZFdTZdI+WxdjxfCy+OiKnZUXZ0PhDBfKHy5nM12QVHVdk+NNYtpXaVvjyrHRNm3UYc
	UXciONOtfRvoYULk4dMbKXui6Utsvmqv9aPYYoJK/ZxHtdBmHpkN6czIGYnQuY7KK8hTdsxT8vs
	hCgFMsceETNT26mZlgewmfGIs/QOb1glRsyxvF2LhadpF9tHemIambqLkA747xQP7bry3lyFUtV
	e7LBf1sYl0+O/SG2j0nwCG4yqQVd+rA3BJgIqQ8WG38zsVFFGYXGJXjRYOy/vv9ujRL7YUrRBeU
	Loi7bcSdXrBg8UZ4RbrCWDwY2XJizClG5o9YV6G6qXvTYUiPbwuRgAcop5x6LubPwJTH21DipV1
	IK491TksH9UWjgxcrZGimE0EQu41kbzXzDOSj8Ich2Ij7U0q7D46HjH6JK9BAiEtbB/umERHB1r
	DDaPa3+WTZiXP9lVNgEQ7fz9faY6hrQ/kshp1OEEeZO5OmP74JpK0ojSxMGslurYvif09Eh5aTL
	KHahKqAb0JExQEQpyDSX9MSjhDiILkXS4ASG049UPr/n6UFHk/R0js4CtHc5AJZBXTAcdyJv4Jh
	E7UBRGXVlMQOTAZtXIgUryxWx8jjtiSyn6kqMpfb4nXKCYjXumYuw7aWVQI24TL6bpw59nG6fMJ
	4Z4Nt/FXpRYLHzZ6bdfnyNv1vM7HmZLNPJQF5CIKMq1vuvRtcmoMlE26KFQ==
X-Received: by 2002:a17:902:ef52:b0:2f7:7005:cfd9 with SMTP id d9443c01a7336-2f772128cabmr3906745ad.33.1797904504392;
        Mon, 21 Dec 2026 17:55:04 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm34880445ad.12.2026.12.21.17.55.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:55:03 -0800 (PST)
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
	sdf@fomichev.me,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next v2 0/6] bpf: Ranges from callbacks, ctx fields, rodata and the stack
Date: Mon, 21 Dec 2026 17:54:11 -0800
Message-ID: <20261222015417.4167978-1-priya13swarn@gmail.com>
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

The verifier gives an unknown value to five kinds of reads whose range it
can know from what it already tracks:

1. the index bpf_loop() passes to its callback: below nr_loops;
2. the key of an array map in a callback: below max_entries;
3. __sk_buff pkt_type and vlan_present, which bpf_convert_ctx_access()
   keeps at most 7 and 1;
4. a read-only map read at a variable offset whose range is less than 256
   bytes wide: the range of the values at those offsets;
5. an 8-byte stack read at a variable offset where every offset is an
   8-byte spilled scalar: the union of those scalars.

Each gives safe C programs that are rejected today. We found them while
comparing C programs with the same programs written in a language whose
compiler inserts the bounds checks; small C programs for each are in the
commit logs, and patch 6 adds a selftest for each, with a near program
that must stay rejected. Ranges 1-4 are given only with bypass_spec_v1;
5 needs it anyway for the variable offset.

Patches 1-5 do not depend on each other; patch 6 tests all five. Patch 4
changes the data of two far-pointer tests (far_rodata in
verifier_barrier.c, far_map_value.c), so that the read they check is
still not decided by the new range.

Changes in v2 (all from the review of v1, thanks to Sashiko and the BPF
CI reviewer):
- All: ranges only with bypass_spec_v1, since a mispredicted branch may
  give a value outside them (patches 1-4; 5 needs it already).
- Patch 2: skip maps with BPF_F_INNER_MAP, whose array at run time may
  have more entries; read the key pointer before the load overwrites its
  register; no range for a sign-extending load.
- Patch 3: only pkt_type and vlan_present (v1 also bounded five 16-bit
  fields, which selftests use as unknown numbers, and broke linked_list);
  pkt_type is 7 on big endian too (v1 failed on s390x).
- Patch 4: fall back to an unknown value when the map's values cannot be
  read (v1 rejected such reads, e.g. from a frozen array with more than
  one entry); charge the scan to the verifier's cost; a loop that cannot
  wrap; the limit is the width of the range, as now stated;
  far_map_value.c updated as well as far_rodata (skipped on -ENOMEM).
- Patch 5: the union is from_unproven if any slot is, and not grown;
  the scan is charged to the verifier's cost; the slots show in the log;
  the comment above check_stack_read_var_off() is updated.
- Patch 6: each table in its own .data.* map, so the rejected programs do
  not depend on variable order (and GCC); exact messages; the accepted
  programs also run with CAP_BPF only, where they must be rejected; new
  tests for the key loaded into its own pointer register, a per-CPU
  array, inner arrays with and without BPF_F_INNER_MAP.
- Comments in the multi-line style.
v1: https://lore.kernel.org/bpf/20261221231643.4148390-1-priya13swarn@gmail.com/

Testing, on bpf-next 6eb627effe3d, x86-64, with and without the series:

- test_progs, test_progs-no_alu32 and test_progs-cpuv4, whole suites
  with -j: no test fails with the series that does not also fail
  without it, apart from mmap and livepatch_trampoline, which fail on
  and off on both kernels in parallel runs and pass when rerun alone.
  The new tests pass, and the programs they expect to load are rejected
  without the series. linked_list, which failed in v1's CI, passes.
- Not run on v2 here: bpf_testmod does not load on this machine, so the
  test groups that need it (among them verifier_ctx and ldsx_insn) and
  test_verifier did not run. Big endian is not run here either; the
  s390x failure of v1 (pkt_type) is fixed in patch 3 but untested.
- veristat on the 239,104 programs of bpf-corpus (clang-20 objects):
  233,325 load with and without the series, none lost or gained. Total
  instructions +0.013%, total states +0.002%; 30 programs verify more
  instructions and 81 fewer. The largest increase is in tracexec's
  execve programs (sys_execve_fentry, clang-20 cpu v3: 3,219 -> 5,505
  instructions, 717 -> 1,219 states): a bpf_loop() callback derives
  values from its index, and with a bounded index they take more trips
  to settle (patch 1).
- The range oracle of a syzkaller-based fuzzer, which checks each
  register value of a test run against the ranges in the verifier's
  log: 50,000 generated graphs (112,368 programs), about 2.47 million
  values, no violation with or without the series. Its coverage of the
  new code is not measured.
- Each patch builds on its own.

Swarn Priya (6):
  bpf: Bound the index that bpf_loop() passes to its callback
  bpf: Bound the key of an array map read in a callback
  bpf: Give ranges to __sk_buff pkt_type and vlan_present
  bpf: Bound a read-only map read at a variable offset
  bpf: Give the union of spilled scalars to a stack read at a variable
    offset
  selftests/bpf: Test ranges of callbacks, ctx fields, rodata and stack

 include/linux/bpf.h                           |   1 +
 kernel/bpf/verifier.c                         | 188 +++++++++++++++++-
 net/core/filter.c                             |  23 +++
 .../selftests/bpf/prog_tests/far_map_value.c  |  25 +++
 .../selftests/bpf/progs/verifier_barrier.c    |   7 +-
 .../selftests/bpf/progs/verifier_const.c      |  28 +++
 .../bpf/progs/verifier_ctx_rewritten.c        |  37 ++++
 .../bpf/progs/verifier_iterating_callbacks.c  | 180 +++++++++++++++++
 .../selftests/bpf/progs/verifier_var_off.c    |  36 ++++
 9 files changed, 518 insertions(+), 7 deletions(-)


base-commit: 6eb627effe3d01088c29ad34b9d9434141efd8a3
-- 
2.53.0

