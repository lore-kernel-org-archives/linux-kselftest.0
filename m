Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795542;
	b=JGGsBcb3oyezW0oVMpNWBbAQ9n1L8M8ibnLojgAvNwn+ds8QsP8jgPm6DhHG4Z+TFJCv
	 aVf8ec0GAxcmQ0WI3y6x+dHdHJyXCOQ66Mi319FQ7+6sebrnDFa8++J7sGNYs85m3d0Ft
	 MwBiFoKzan31Wwu7kMC9W0CRCCQyFJhA6mXeiuTx4zMDK+p/RZ5ZoSQcSV+eLrDACglrb
	 RN8FuUOVBR2lOm83vtaEoqgogW6PV7rqunad/gisygH9+800wqfGf+44VMg5AIFVo/LNx
	 +P+0Dip+kBpMo3ndLJnB3BMY7xo1pPbI8abhR+SiP28i2n6N7ptwG76KDXOJf9zm+TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZK2oxLVx/VGSYx71wZ79zxdhM5v3/JG+bqgCfyoboQ4=;
	b=Avu9kDJIZRM++bqiv6sp3iRzdaQxjXzY8IWskdkYuzABtq6JghKEbVZXhbwV/TEBXIUQ
	 1TLW1QMYRqFib0SMqhymbnMbuvagthMSS30PUWi7sgGpIvgL7Awd/cA1Q5I+orECWk9Bw
	 o3I0QFrnMDv17Drq7otAAtWGLZugFFpnLO4dc9YDyCelAWbPK6QZ2Uk0PIjq/wOERYAwl
	 5eCoNTrXbWpiEptuif7gNIpHadFNZWmc6AhwImxe87lEVX06tkGmjwRZgNOaXYRF0I8FT
	 AjIxblapu5G+RYkF0kctsS5wzy8Ilk8RnwjSNo67GT/IGV3QrPKgiDgBDoLdxD0PN6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xT+ATzJ+;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5530C606A32F
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 19:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5530C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xT+ATzJ+
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so1968823a12.1
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 11:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795541; x=1798400341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZK2oxLVx/VGSYx71wZ79zxdhM5v3/JG+bqgCfyoboQ4=;
        b=xT+ATzJ+jkgFIVdkPhDhfdfl2E3Fec8Q3n6+GLvPFtikJF9oXroG+kaRZ5UzgYwHQu
         EwpgxSo/9unlbMXdtcHs4tNF0XFtmRLl/rNFlmUe2oZg+0gR/fE0KZIrIemMZy7P2z2/
         UMWQ10wbZTuOhsv7W3hkfapKl4tXf468ispLUymGllrUb5/FJzmrleatl2oCe/JVNIqN
         GBGGPO8YrnzXi3kF3EJeA0o+jkcEzV0pYV7Vtie5QWhe8SthtgQGY37KNxFh/K+6RILX
         7giBqoKAigoUJt7mBmSQdizfpkv3xmcTKeP2Ab6sSCgPtNHmGPbtSj3q0g5zKe8NI+WC
         rCvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795542; x=1798400342;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZK2oxLVx/VGSYx71wZ79zxdhM5v3/JG+bqgCfyoboQ4=;
        b=256791aGj9ctkcmLZnIp+uG0OxgUwN26y4lb13JqdkyokhWbmjXVLC2GBLCkwTpAbG
         x5rgF7KLtnzEpsBuRzYYESgnFAv4TWQXVC/2dkrZP0Cp3fVGkSr1PoykgSR96AA9GqBN
         u6s3sHGX3WO2qgKssbwVmtVwLxZz9a+9POZ98aIqohp4PqYfL6UIwY1sdQhcpZxhO+bd
         FqKfG4p11TXQ7WQdH5dLJGoA37QymI2+EYhtisAXypXzfdOnEpxy9dd//VEEesRN2NAr
         UwJFcaQjL7eGRtlpfjqpY20YBBP6IBP9MNM3cU7wgPzUVgnOiybJJyJPGFqVBLklKT8a
         vXVg==
X-Forwarded-Encrypted: i=1; AL+hErEs6oFiuiFun03LzBTxvcA26s2Aqba3/Gylybvvp3gzvkwD5k9a6FHu6XvaF7aQnIkU6ipYS+ynAQcACEz9bOE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbFXSuZ4xch+V/9O65uS7wj9LGXZktduIuT6Tw9i+0la6zrg6+
	lSIB/BNdiKgIFivyOwj3F7YZWVAJzxbUz70z47jlQ9m4Bc7BzAG/QTV9
X-Gm-Gg: AZFdTZflu7fay9k0gE8OTqtNOnZkHG/yPsiLGAg7a9aYWRubiCfDCUPoAqW1yhXCKj+
	eNiC/FIaFB+8MG2iz8Mgz34QLRdN+1BC3yWEITQCLrI5YfP8SUHQlH+qYVrPkdr7hqBf1AAVr3I
	dZh7wYLf3t7tvQrdiCBrRldP3wWgutTfONeuLbfi9ZvChsBYEUT1Lk9vjbjTBdH+kGrAnQlsNOG
	WsE6Mk64lRugvfXX9J3TbBIzggwwkZqirobYdGgY0pKS1eGOs5ZyUT7k+lsDsKPLV8PO0d859qa
	21KHaIPhsueD+C6MIfrU/AfAUMiXhKrXD816g/oRCBm/JgcbC3p2k2x+M4EZ7Rx5/F1SGD/ESyB
	n3Nm4JLXhGdBUoRhzHZp5liBw0KohA7lBxL1EakFqN0h9Vh9sP3Dz0acsGI/MhYYsaX76jPmebb
	Sc/YevMytp+7mQmVqHqwsKzNaVMnvEwTfRubemWvIatWHwrcmuedKImNhVetuKAE+CzsxKzWN2L
	mx8+i0opzchUY0FcMVB6yUU7DOlSHrFgzG+5KIA+PL0LaPMT24frUzzYpU/k7+TaivqgV2hJ2jl
	vltYnUvEP2mk1WBUMwdFxKa6+2VsxDK+474Ri7qsF/Rfx2rpgQRC1nzsSd8nIF+b+/r6woNxNnX
	ioUiYtoTA0LSYKX8h/CgE7KqrVQMB5ABKekyzYW2z5mjUJurN48CF20cjUX0=
X-Received: by 2002:a17:90b:5107:b0:3b9:9dff:b5e8 with SMTP id 98e67ed59e1d1-3b9b3c23eecmr3401824a91.48.1797795541512;
        Sun, 20 Dec 2026 11:39:01 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm7880637a91.6.2026.12.20.11.39.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:39:01 -0800 (PST)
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
Subject: [PATCH bpf-next v3 0/2] bpf: Fill a narrow read from inside an 8-byte scalar spill
Date: Sun, 20 Dec 2026 11:38:43 -0800
Message-ID: <20261220193845.4016153-1-priya13swarn@gmail.com>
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
  only seven groups fail, in the same way with and without the series
  (verifier_ctx, default_trusted_ptr, kfunc_uninit, kfunc_uninit_multi,
  private_stack, tailcall_jit, zext: they need bpf_testmod, which does
  not load on this machine). At patch 1 alone, verifier_spill_fill,
  verifier_trip_count and verifier_equations pass.
- veristat over the clang-20 objects of bpf-corpus (all projects,
  239104 programs): the same 233325 programs load with and without the
  series. 24 programs need fewer instructions and 29 fewer states (the
  largest change: retsnoop retsn_inj_*, 6646 -> 6430 insns); no program
  needs more.
I have not run the series on big endian.

Changes in v3:
- Move the change of imprecise_scalar_spill_half_dead from patch 2 to
  patch 1, so that test_progs passes at each patch (review of v2).
- verifier_trip_count/spill_64_bits_fill_32 is accepted on big endian
  too: it reads the high half of a spill of 0 .. 63, which patch 1 knows
  to be 0. Expect success on both byte orders, in patch 1 (s390x CI of
  v2).

Changes in v2:
- Drop patch 2 of v1 (a 4-byte spill into the half of a slot closer to
  FP). It lost the equation of a 4-byte spill and was costly to verify.
- Replace patches 1, 3 and 4 of v1 with Alexei's diff: any fill inside a
  spill is the spill shifted right by its position, on either endianness;
  a constant 8-byte spill is kept when its low half is dead.
- Put the bpf_loop() example in the commit log of patch 1.
- Write the three new selftests out without a macro (checkpatch).
- Drop the RFC tag.

v2: https://lore.kernel.org/bpf/20261220081215.3950615-1-priya13swarn@gmail.com/
v1: https://lore.kernel.org/bpf/20261207212227.1207691-1-priya13swarn@gmail.com/

Swarn Priya (2):
  bpf: Fill a narrow read from inside an 8-byte scalar spill
  selftests/bpf: Test narrow reads from inside an 8-byte scalar spill

 kernel/bpf/states.c                           |  3 +
 kernel/bpf/verifier.c                         | 33 +++++----
 .../selftests/bpf/progs/verifier_spill_fill.c | 73 ++++++++++++++++++-
 .../selftests/bpf/progs/verifier_trip_count.c |  7 +-
 4 files changed, 100 insertions(+), 16 deletions(-)


base-commit: 6eb627effe3d01088c29ad34b9d9434141efd8a3
-- 
2.53.0

