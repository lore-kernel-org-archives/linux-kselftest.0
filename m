Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891860;
	b=W4EhUProl78mb/SaUDIe1EePt1G3SAl9t73CJs4VHCOjr5jIiZs/xHJkYaMrGLorewz4
	 /eFqyv0FGQa6++Jmzhsww93Pr8LYwOxzkoyarT/EoIVLf1J0vc8cP08f1A85ERoj7ujoL
	 jZ95/F+k6t3qJxBV1TCJ8VTy5UCNMW74ewfbY7n6wndLrUdILkIyUlpPf0HYHKR9mcc3+
	 NxrtyYz9TUbHZIJPFTWVvBv4pYSmiO9u1KmWqu63b5FpjyOGZRxcJPmX7fbve7P5XwPkD
	 8ZmxVF3UBC+KnToSM/TlVbes+IGvkdzsquPB8olC5NLIXJ+szZVwKW4iv8uyK1T3BmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ucx1aGg+oUQRdjtm/exIQ8LW5nxW8b6xLDIObbG4ufg=;
	b=uC2qayuhFJfUg5wcdl29D0S4qQCKDIMJipU/xdu074cXz4DtVHhVFSz80y5svTVrs6jt
	 tI1/PDySLTe3QX2qAVP7pdEZ068bvpbsb6x5Ix+Ddt+TRayzYIqbZRW+jHlPgvQpbdgPk
	 sLKCM6ZMBy68w5VMcr0djmQwxAqPhzVjhuLW17yr6RncpguSrdoGhFX5cOdbyDETq2wJU
	 HbP5f/SRnC72mvV+oEywHxy453vkPlO+RZoyQJ46ekUIhv3gHhQxaoK7ZSslM4zXuCnjI
	 oMvETgq6xAZi6DHX1mdnOsGfRjTkAiaRS6WGWokmKdztgZCeTzjPq6ePVw3bHdV+Plg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJ+XEdiX;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 117A5606A327
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 08:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 117A5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJ+XEdiX
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so1180849a12.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 00:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796891858; x=1797496658; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ucx1aGg+oUQRdjtm/exIQ8LW5nxW8b6xLDIObbG4ufg=;
        b=fJ+XEdiXJVjzOihtL4/Zman4R1YA8zJqy/kxpgcLSPRqRFIqmQs59PorwRXF0D8ifY
         PWdXbXe7j/36FLV/6r1ACF++ofsXro+4w/sTotm4VUSsOUxxe7ZxlowRQ5sFSeLUA/Vg
         jdL3DuBF3O2LHQ9gLNLfIYseT/vBi3H159YC1cCjj+CSC21WKPQVckkclbcOT7jyT0E4
         LgOcQXMVuH1RhFRkbXGJ3HC+tX8JfDcPELT0oIgdGhebabRww2Q8nPDkRZvEmwKlhcL3
         rebLYkhPt9RtPSyfQNGsilKs+GzDHi7aPUyj1+4nrAPqYOYoRNJoNIDTD58qF0Lt0/n2
         Z89g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891858; x=1797496658;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ucx1aGg+oUQRdjtm/exIQ8LW5nxW8b6xLDIObbG4ufg=;
        b=JavGvyqenvc9DzVs9bKrjB5kfUySVRSm1a2BeniT7OUJJAX4xMhS2vi1mbEAUnRpbM
         nUpPlvnaqIvRgrj80osBjUwYG2helCz4CGZFqyP0u06Iw9pRjOCQtea4GoU25DWbGhMR
         NYw+FMT1Vw4/RMG2/5qStO5C75RpNVSzYSs8HTM2TGPYYxKI/W6xAiITKVZIw7ny4jjq
         /U+2VVMGC2GEsQgHcqk5o9j09il7UXqWP7r3YgXvMO56IJ3hLkXRG7bK9NeDZMF7JuWo
         vogFo/HC6o0l876lhgSg0tKydCoO7ocNb5A5tPvyYN9PEzQwXreUtpar4/T4Scba5c1P
         /3uw==
X-Forwarded-Encrypted: i=1; AL+hErGQtm3MddVUMm52QYNES1w2R2rtnA3uxEdSCMlHFH+6pwtigqfcsiaRh5nu019CagxOlt+H4xwK35KIF0DOZbI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Waq1RV70gTyakvoTzs6dM2Fej71fRcrgGZvIzRP9pNi1I8hSf
	XBON1IB56slJPjxQiUrApaqZCCDlbmSjkZirxo5LBtUWCa6gBUfrGjB/
X-Gm-Gg: AZFdTZcELNVHbm9a+L/ekOQAiR/St8VluUYX1qD30A8mCT8d0rnxXg6RkoXoG+UDl0J
	uNMU1psyUmkt/rSTOl5tXN23JShjYR0xo9IhyLxIxu3U7Lpm53uiPxE7n6cc1uoRlBxHl6qv30a
	KI1i+lpOVaUXY7CVvzM1ipRUtct7LpQ4VGHl5DrCtSzZNtvNtXIRv30fC9POXpHFCAFT2DAD1Wl
	v2wE/c3QDaqHp3GvXd3bLzZObrf3IDKImuyOMOcixjceI9d7fl+Zg70isYPhyoK23GVYGBqHW/C
	1NcYKSDnxevdR8PqpAGOsgjHhV441Q84Tk6BEvKgd1XfivdKg8lf679NdXMCkbsLh/xzudkZntk
	liz4rS/FSXD/sZcCBRpsssPUFJOG91Yr3VqIG5eVKTmoTlaE3KegLDxMpsaZ9RVnO11tIuzyOOM
	+A+jNlH5TDYXrnjbg/KWZZznhoe80GzNps4vw93JmYbs4Mho6wjZkGASCD9LcPciMPIUGa5dcaK
	HeKqt/t3QLJtlreYDy1PBKOgMkCvqmZQ7hU+KeOILMzl0Y6PMtQH4BKwu1qK26R7d3u0QEWHjz8
	xTNiQPP2B57POdfL0lOQjcfWO0IPBYcQOA==
X-Received: by 2002:a05:6a21:497:b0:3e1:549d:eedb with SMTP id adf61e73a8af0-41c536cd643mr5925361637.0.1796891858359;
        Thu, 10 Dec 2026 00:37:38 -0800 (PST)
Received: from dreamer-R7000P ([52.141.46.75])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17473f884sm3034572a12.20.2026.12.10.00.37.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:37:37 -0800 (PST)
From: Haowen Deng <denghaowen59@gmail.com>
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
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next v3 0/2] libbpf: Fix CO-RE integer type matching
Date: Thu, 10 Dec 2026 16:37:22 +0800
Message-ID: <20261210083724.1489-1-denghaowen59@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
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

This series lets CO-RE match equal-sized integer types with the same
signedness across compiler spelling differences. For plain char, whose
signedness can vary with compiler flags, it requires equal sizes and
plain char on both sides.

Changes since v2:
- Handle integers before the general type name check, as Andrii
  suggested.
- Limit the signedness exception to plain char. Plain char matches
  neither signed char nor unsigned char.
- Extend the kernel CO-RE selftest to check both explicit char types
  against task_struct::comm.
- Rebase onto bpf-next.

Tested in an x86-64 QEMU guest with Clang/LLVM 20:

  ./test_progs -t core_reloc,core_reloc_btfgen

With the v2 matcher and the v3 tests, core_reloc/kernel failed because
unsigned char matched the kernel's plain char. With the v3 matcher,
3 tests and 158 subtests passed, 16 were skipped, and none failed.

Codex assisted with implementing the proposed matching rule, extending
the kernel selftest, and running the regression checks.

v2: https://lore.kernel.org/bpf/20261204065906.1256-1-denghaowen59@gmail.com/
v2 discussion: https://lore.kernel.org/bpf/CAH8Ge91mRo-jSJ4LEg4vs_UwPiwVUX4vQWk2xhizSHpbt8pP%2BQ%40mail.gmail.com/

Haowen Deng (2):
  libbpf: Fix integer matching in CO-RE relocations
  selftests/bpf: Cover CO-RE integer type differences

 Documentation/bpf/llvm_reloc.rst              |  4 +-
 tools/lib/bpf/relo_core.c                     | 42 ++++++++++++-------
 .../selftests/bpf/prog_tests/core_reloc.c     |  2 +
 .../selftests/bpf/progs/core_reloc_types.h    |  4 +-
 .../bpf/progs/test_core_reloc_kernel.c        | 15 +++++++
 5 files changed, 49 insertions(+), 18 deletions(-)


base-commit: a1cee05b9e57ac871fbc20ff7dfc093b22b9923f
