Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754423;
	b=epeQDU2f7O+l6LOANuLhZkllPEU77QsW69VZSlTULK1OHrbDR5j/X74+ErR79ED1E0ZJ
	 vNCQkWvkqn5+M1L+Ot+X2jx5y+kdJaDPtI7WJmsxqCLMYqsrZIc/XvB8OEUiaJABGdXOc
	 UV7F1rggiROxwFu6EUfOwLguTJYuN3Nc3v6I8c011VFsENJCNhV0Om6IZCLFhU8FuDNwb
	 lbpoOmlQOaH7+QH9kU5Xg8sXa5xMWmCnSvsaSd1o332bk/V41mhmxdxryJsjRp+Qo8M4B
	 Yy5kdIowH/yNI/wfcx3c9nzc9s42BkcinX1vXsD4q6DZwP/MZVz7xlvUSVhCTIte/dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DwgXlNgEW1zEw/GFW1dD01xq4hxoiTOH/jwJ3/ugpeU=;
	b=ivk8VR0QKRssepvZ4CYttivr3W3QZUMalU272UFnKHD8mv0IASEjExq38uncaXB9SpzQ
	 uDH+u9bpjFA3h4SKl24jFgLM79dPL1t70xtSYCz6HSYGJN3iOWbZfWjHuYB51sQO+g9Jm
	 aZmuO90Iid2l+FBMzXT9xKGqd52sfcyNlgzzE6uuA99KU2jht94maDShAROuZ5/RY54r6
	 JFObd/VhF43E1XgLJWhElgnlARr6fESebQr/QQzuaS5nWOVompOlWEJSzvqkxFwbNTzf4
	 tLwrGaiygBpyc+vy1t9dOh7qvyRWVhM4u69a0YX+u+ywaH7N1vmytcdl7GxKEsWoylQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yp4yZe/m";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E42606A325
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 08:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0E42606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yp4yZe/m
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0213202fdso17667255ad.3
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 00:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797754422; x=1798359222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DwgXlNgEW1zEw/GFW1dD01xq4hxoiTOH/jwJ3/ugpeU=;
        b=yp4yZe/mnocTJqGxVR1sg5bUI4M856zN83FZAC2FANbOkTi/35YCJpinEG7trL/dIQ
         F5ZvIgcsKnbLMLwHFAi+JALwIck8ncaAW4DyxDFUM9SVTxQ2EsWF0p5rUsO4zLEXuL6X
         FaOzXLI/SHadU8Ixc5DQ0kDNZMIuG20eoNZ1XqAdJdmtAO/fDLnam28AZ8D8zMik6wia
         VuSBr0TbFfBzIb48WQXRvxDjeCvoU1E4WoORobNbXQ9DzS3kYnoeLAm3PcVFX6D1AS0E
         WTIFHwNMAsA4Q8wlydJnKD+y9vf67EibQdyYRNssIxec+6XBN8iLuwGSk+8rokZ4qULd
         Pbeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797754422; x=1798359222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DwgXlNgEW1zEw/GFW1dD01xq4hxoiTOH/jwJ3/ugpeU=;
        b=UcqfDl21JuWZb3cLlasQIVI+b0UnUH2IeP/UFI28r+caEtKOG4ubMfqoJV400z3Xr+
         rxrVDvC66aNOv2KQXavvV91IR79jm0q8NoS6IFTovolx4XtrXUtOMqCOsJTs7Yi3HNkU
         /9Ixvqz2QRmks0SJ2iz17ZXBNXl3GO08SiLoIE5atd7kt+llz3/KsBqIAVry0aNpIaGL
         x0OiEAnFmrGCEj6THFEkFggitSmw6msL5PoM3QNsbcIpazRbHvf+vNalmaPh6XmypHnw
         2Blhw0aOR7KBTCnVOgzYHG+4ZGptH4qE4loEYc/WGotuw3flpLvPDxitGVUjmwsbhhO7
         nkWA==
X-Forwarded-Encrypted: i=1; AL+hErGIKsQdb3ltGvY+y8OLjQbMLLVTuypPFzqLYwgr0pV79g9cSWKH83RUGd8KxIJnSFyyVfKdheu+/pV/6AkB8rc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3uQbD2ZLB+qzkv4Z2+yrRAPjveGPj2B2sORKZu8JkWhYSCTDN
	+xAr8Br41i2TruoAge8djNEWTAhMVeTMnrX40XSdwi7Txs5X0iQLADqk
X-Gm-Gg: AZFdTZdqR3dkZOXFPulgF0cq7ExuQJBfUy91fLVpaZF/LdqxYsLsiFy0MjWb8fD/Wf3
	EGmbin4vvxGQ5d53CYYYWfZAU5fe7gvntMPFkvJ8P0gyUSd0uA4xFcEp1Z3k/uGREh72jhzZEBR
	z1eS973Q0M8ppda5GiuDkNQ3TxUrGn4JDmEMhvC00RvoSnkPvO8jt9hF2QGmiYkW5Qf3tfgQBAU
	HUb59tkVjX7zd0cuMaL9DVNs95v0GLtgBAXw2UosAB/yCdewygYFaihWMDhnJSClXDWnAdR/0G5
	qfsUeOB+wwwiN4Re0NqtcjxkjlRpbVklEQwtqCA9LGWCELEye4UfgCg0/S13er+VHoiSUSEnVho
	+GfAfkWadcKKMtw2vle1+VIcXPswnHmGdJGDezYBZZDhtTAra8G3GJQr5ITkHDVYvBT3bKyKVW+
	L/ipKeFOwvdL5YGoL7nOOIgl1ea4mzQUT4jQRQjpkD1HvzZiVG0ut3eJ+9iB/B77zFok1Xi0drc
	oZKc78FpsTyPm1moARwevGtFHEDMVWp3YxU4rvIB+wFzA2qfin766FDnH65TneB+VNJP9Gp9aCN
	kEfpQ6hl+zX6VgMYOcfkgzCVwdHdC9fyzYc8T6vyYJ+o7u/gMvv7uOuVWplYNfOJpaAxT5rEgVm
	APpRLfNpNQXbHa19uYFN4zMTmdqituTAy8B1oYvhqOuuzbJY7+UjJVicMPQ==
X-Received: by 2002:a17:902:f792:b0:2e9:6b5b:3db6 with SMTP id d9443c01a7336-2f590ec267amr27585975ad.30.1797754422061;
        Sun, 20 Dec 2026 00:13:42 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52d22fsm22057595ad.75.2026.12.20.00.13.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:13:41 -0800 (PST)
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
Subject: [PATCH bpf-next v2 0/2] bpf: Fill a narrow read from inside an 8-byte scalar spill
Date: Sun, 20 Dec 2026 00:12:13 -0800
Message-ID: <20261220081215.3950615-1-priya13swarn@gmail.com>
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

A read of 1, 2 or 4 bytes from an 8-byte scalar spill gets the spilled
value only when it starts at the low end of the spill; at any other
offset it gets an unknown scalar. clang -O2 emits such reads, for example
for a struct passed to a bpf_loop() callback (patch 1). This series fills
such a read with the spill shifted right by the position of the read, as
Alexei suggested in his review of v1, and keeps a constant 8-byte spill
whose low half is dead.

Testing, on x86_64 with the selftests config, bpf-next 6eb627effe3d
with and without the series:
- The bpf_loop() example of patch 1, built with clang -O2: rejected
  without the series, accepted with it.
- test_progs, test_progs-no_alu32 and test_progs-cpuv4 -t verifier:
  verifier_spill_fill fails without the series (the new tests) and
  passes with it. Seven other groups fail in the same way with and
  without the series (verifier_ctx, default_trusted_ptr, kfunc_uninit,
  kfunc_uninit_multi, private_stack, tailcall_jit, zext: they need
  bpf_testmod, which does not load on this machine).
- veristat over the clang-20 objects of bpf-corpus (all projects,
  239104 programs): the same 233325 programs load with and without the
  series. 24 programs need fewer instructions and 29 fewer states (the
  largest change: retsnoop retsn_inj_*, 6646 -> 6430 insns); no program
  needs more.

Changes in v2:
- Drop patch 2 of v1 (a 4-byte spill into the half of a slot closer to
  FP). It lost the equation of a 4-byte spill and was costly to verify.
- Replace patches 1, 3 and 4 of v1 with Alexei's diff: any fill inside a
  spill is the spill shifted right by its position, on either endianness;
  a constant 8-byte spill is kept when its low half is dead.
- Put the bpf_loop() example in the commit log of patch 1.
- Write the three new selftests out without a macro (checkpatch).
- Drop the RFC tag.

v1: https://lore.kernel.org/bpf/20261207212227.1207691-1-priya13swarn@gmail.com/


Swarn Priya (2):
  bpf: Fill a narrow read from inside an 8-byte scalar spill
  selftests/bpf: Test narrow reads from inside an 8-byte scalar spill

 kernel/bpf/states.c                           |  3 +
 kernel/bpf/verifier.c                         | 33 +++++----
 .../selftests/bpf/progs/verifier_spill_fill.c | 73 ++++++++++++++++++-
 3 files changed, 95 insertions(+), 14 deletions(-)


base-commit: 6eb627effe3d01088c29ad34b9d9434141efd8a3
-- 
2.53.0

