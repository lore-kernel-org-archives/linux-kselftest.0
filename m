Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523045;
	b=mO1eXCoeGYUf/aNTrYu9iNWmSnyzMZRKYxUmeYblxxJCIUTJu2Y3wW7wQI+M1N5gTNCb
	 lLwtwMmJL78alFMr6CbQGOOHxa7Ye6169JT4NPjuBLxjnT+46u/EJCeFaGSZu6kp6dD7j
	 5fWKZrnSfPCis4MTtlnLXGsZMyctZiNKKDm+E+N6j0z1AayiK3KQAj3KgtRhMbT4YP7sh
	 pZsplUTo17ASJRzs/vbgplkdhjfYOp5G66XsESKvcXbr0C9eZ0UH2gttrtpD2PS6/aUde
	 CJzin9be+v40Dd9arzq0Av6z6D5mf2CHSCVkERDzxIAa4YGlqSXW63EQJCyf5gIeBVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523045;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=3a144lyejnKurrWow7TdB9jLN8whlSQ9/KiAX9mFZHs=;
	b=gnLgPgPDSH6QncyPG3hwtcv/bUHS0GoSkfFiJSwpXKRtcdpLL+SiA5mLGG2koZCvToUY
	 EQHocnU9PYbA9l3FDjgGycTZFWtFItf6f1WqAybzYq2r8Op6sHmhecaBWd/1K87jcVjlY
	 d/My/0hVFtBC7dUkn9FT/k80o8UPYHYPWPvp+oNzkZsoxlVMoX+FAmHCbQ/MV4tJJavp5
	 UuLp+H/xW5ZE4oCgKN/Vsn4pdwr6Bv5dJa4TioLXmIr9P39n2U41om5M8fehj94Ohm7vP
	 tIOJw/qvkIAdEdtAlhY36FowNhQ62Os8Rynl16Y4S3U+k56q24UcVPiaRyIrz4OFT3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Rl5E7Ioj;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211C6606A32D
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 15:57:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 211C6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Rl5E7Ioj
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 94BF84E41A01;
	Thu, 17 Dec 2026 15:57:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5F4E760439;
	Thu, 17 Dec 2026 15:57:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F3DEA103C1F9B;
	Thu, 17 Dec 2026 16:57:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797523038; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=3a144lyejnKurrWow7TdB9jLN8whlSQ9/KiAX9mFZHs=;
	b=Rl5E7Ioj6AeKacAzWz24YMPiCiuk5ggfb+uy/bXSMSkBX7wh4TVwAk5mN/bwHh74RUSwtX
	/XeEIJz4n200+k/RLrH1qRv0MMn8f+gMntdSCasSVE74dZEgLXvjR/zLFiFMfOt+9pcnWb
	jEBcatOjv8en2hPXPkHrjnSQbXg2KcmYAAT1KkoV+FS2nUvbWXQnV7+acY1u4Icxni4AVc
	J1xUHbhAcc3XnrhCCnU++8WHJVPYB8Ban80a4O7gV3u7lhNbKe0RndH0ooAsRhD6hli8uu
	WIOy8U62pNGZ3DCm8GGni7jxvoFZ9OSRq7FMO0JZM52AOymSHqtn0g3jB2AKFg==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Subject: [PATCH bpf-next v2 0/3] selftests/bpf: a few small follow-up fixes
 for perf_event_helpers
Date: Thu, 17 Dec 2026 16:57:04 +0100
Message-Id: <20261217-perf_event_helpers_testing_improvements-v2-0-01a32e058bfa@bootlin.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WOQQ6CMBBFr0JmbQ2t0KAr72EIkXaAMdCStjYYw
 t0teAKXL//PvL+CR0fo4Zat4DCSJ2sSiFMGaniaHhnpxCByIbngks3ougYjmtAMOCbyTUAfyPQ
 NTbOzEaeUeXaVHXJdaqHkBdK32WFHy2F6QDt3zOASoP4l/t2+UIVdtHcH8sG6zzEq8uPib3/kL
 GfJXpRtXlW6KO6ttWEkc1Z2gnrbti+SVJ69/AAAAA==
X-Change-ID: 20261216-perf_event_helpers_testing_improvements-96fe1d5d2c63
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>
Cc: ebpf@linuxfoundation.org, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, 
 =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Hello,
this is the v2 of a small follow-up series for the recently merged
perf_event helpers testing series:

https://lore.kernel.org/bpf/20261215-clean_bpf_samples-v1-0-2095cdeda6a4@bootlin.com/

The bots raised on this former series a few potential issues that look
legitimate (some of those were already diagnosed for some other perf
tests, and fixed), hence this small follow-up. This series ignores a few
points raised by the bots:
- risk of 32-bit overflow when passing the counter value in the bpf prog
  return value: the test duration is assumed to be short enough so that
  it does not end up being an issue
- risk of skeleton breakage on 32-bit userspace: up to my knowledge, the
  selftests CI only run on 64-bit userspace.

Signed-off-by: Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>
---
Changes in v2:
- reduce timeout in the test_prog_read_value test to ~1s
- Link to v1: https://patch.msgid.link/20261216-perf_event_helpers_testing_improvements-v1-0-d2c45b088d44@bootlin.com

To: Alexei Starovoitov <ast@kernel.org>
To: Daniel Borkmann <daniel@iogearbox.net>
To: Andrii Nakryiko <andrii@kernel.org>
To: Eduard Zingerman <eddyz87@gmail.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: Martin KaFai Lau <martin.lau@linux.dev>
To: Song Liu <song@kernel.org>
To: Yonghong Song <yonghong.song@linux.dev>
To: Jiri Olsa <jolsa@kernel.org>
To: Emil Tsalapatis <emil@etsalapatis.com>
To: Ihor Solodrai <ihor.solodrai@linux.dev>
To: Shuah Khan <shuah@kernel.org>
To: "Alexis Lothoré (eBPF Foundation)" <alexis.lothore@bootlin.com>
Cc: ebpf@linuxfoundation.org
Cc: Bastien Curutchet <bastien.curutchet@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: bpf@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org

---
Alexis Lothoré (eBPF Foundation) (3):
      selftests/bpf: use proper assert on returned fd
      selftests/bpf: make sure that the tested perf program had the opportunity to run once
      selftests/bpf: drop duplicate close in perf_event_helpers test

 .../selftests/bpf/prog_tests/perf_event_helpers.c     | 19 ++++++++-----------
 .../selftests/bpf/progs/test_perf_event_helpers.c     |  4 +++-
 2 files changed, 11 insertions(+), 12 deletions(-)
---
base-commit: a003b9ddae7d517d52279bb0ccec45a986b618ed
change-id: 20261216-perf_event_helpers_testing_improvements-96fe1d5d2c63

Best regards,
--  
Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>

