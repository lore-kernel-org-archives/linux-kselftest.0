Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390882;
	b=g+4iEdheXo9JZPYjIzEiQjnLgDBThOiHw9Vy6Kd/og9Y/pLSO/PO8uRWJM2irBK7R1el
	 BehMU2Ep/LPDAySN17woenvBYsXemiHrh1EaQNUUxTJmSA6jaiISdhaeDp1KgUuhIv5KX
	 i35gLI7ThH221HAFeXZSOwkf47k8FAEZ+Mqvmg7Ffd8Gs3le7uSbUvZlizBKoBD3wK7MA
	 8lm8blGg8xnRpagSZR9Ixn2xKIw3ovbnSQijUwKGz9ItZDzO6W6jr/3mEwWJQ9IJEAVkW
	 8rxeY/4Dk1Pv7kYRBhNw2PRf+HubCiqqqe9XgN3TWcP5ydR2AKtWW+u+qOo9kQ42Lcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HvnkDBWjuVEAtpTKwuRv3okHvp0hdTIATy02+glm7p8=;
	b=blDnWsC/jDdz+X/nADNJC6szDRARhULkORTJ74xk69GmZPhQ4ysjapDWDCMLjf8qnNiV
	 HmqE4pD86IAWZoz44oRCZzEcEF6zhkLutcfqoCLCcyz+wJS0j9t3noJBa26Xxnljb+/r5
	 MIjYlAVDdH+ALukVuKEpK73GkE0626EUFJWhmDuDoNvWBpbSP4Y+106zek1Wh25l9Zeh4
	 7AWi28JbDAmSorrf55gsvqthwy7nwzbVl+E3j/7e13ec734ListnHwznSx1O/yJwMMwtA
	 GWT8dPfEpT0JJIU4xgzHo3guwNl2O/B72VtUiEnAfHV0towwhtQvSwW0MaHD1xdSo1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4rJhyz9;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A424C606A320
	for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 17:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A424C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4rJhyz9
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f738ca2c22so28197015ad.2
        for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 09:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390881; x=1798995681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HvnkDBWjuVEAtpTKwuRv3okHvp0hdTIATy02+glm7p8=;
        b=K4rJhyz9FmcOpSFemXujQKmhVR5v2SRsQsN7Cu2intzZcjJQBE9qjy7V4Hx6UcBZNN
         dyldzxPUO30YTZpmQRwu3sGdpGNNwgQ7mZ1PwXQ7b0nlrvtrytD5BcPmurEEx4j5ai2P
         64s2SnqIwowVRZRIBJO8EyXs97XL1eNFMzwsM6EW+7dqWwFhOEuZu3J5G/5E5bWkkfIi
         GjAASvgT5CzneJw4lwLZtacs0Nnf9E3TgJPzT3Fd+WG30YUJqnuIHVeupClCxrDFxMvC
         5X+yvhfJpl4V2PtIMSdZNEQmdmdOEMW2GsMkxEvMxkmsyf92BQGrmrEni/ro9vdzZ7bu
         3UHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390881; x=1798995681;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HvnkDBWjuVEAtpTKwuRv3okHvp0hdTIATy02+glm7p8=;
        b=zPKm6zn4bRwfwl8r3w+pLQdxFVHdlHSkzOCrIO2vJwj+AGtJrZma0KSPSVK1jQalGs
         XIXE4hZBT9K8ZuOPtHe62Ifdq+7G5rbiWTNDGR5Lc+uYseiu99abJp5CuQyBzNJx5C2C
         KX//8iu8hoJ8tMcwuKbi6+8qalviQXA1OTN016zx5P9Av6lOdSQzUKiT3VNsA0Zivfpo
         XgSOFTHzx1MVOld9nl2/2ttlT2gZvI33Fx6l0xXdnfLV2OG8CuyR3C6A893Kb+qSD3xD
         WrY5GnxHOCJq+91gyckJsDfQlcoeL8/RaLuWAK+qL5n6ZgUKerD0ydm//Z2IuRZ84K68
         DTdA==
X-Forwarded-Encrypted: i=1; AL+hErFZPNjoyfGdx9Dlwb85lX393Mbf7uBDVfpCTqsKytFSf9FJepp60bjnIW2vQdTAwsP1biBAK+IRAsrKRZtJg0Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpYmQLIHaV9pbXkOVHbWkpwkbMuSUaEx+EHNIGlUkVZasbd38s
	K1swcT1d3gipbWSFN1dUlk7cWYgKmUzSaryFWeRaEhovt9RcyhmZ9wMM
X-Gm-Gg: AZFdTZfMOzZ7fDIb/gbwxd5uBASnchxroCOH4P/vevzPT6ytan/WQM8CUN5tm5Jsn/V
	js5bC1YCAaQ+i3Z9+OlgYGTvrGpLg/eDCBVG/34cMxr4fZ6SSTYW6QuWXYGmip3o9hZEa7/lVow
	/Ja4Om5rfzgJ317RPyuWxuIpMDHICaMsC/ZseG3OZ9LWc4NSlso10CC+KXyEfhm9Km6N70SitXf
	dR0cVW82s0fkI6cbQimt53SlhPSRVxzVilwi80boVJy1yJbNQzAnV9OgNEfpPlUq2md2u+b98fJ
	2Mm9ZJwn62Kx9CezSz+eZsQoQ77IeHVTY35JY5vlOR4RKpbOa+76fpPkO2+BIbQGYj88fvBaZUe
	zzB9XXbOcevZ21t1H3j1uL7Pk0ygCYYDyE0dPjXE3GG2o+WdIiQiAR0yNtV765HYPQTbGeFVJpO
	3ynJsZ8RUTraJQb6enr3t3W5eqPiKRYmIaIFu6cToexBme4HzMU39YGOiBa0D93xuznGx+Ix8b+
	K6mEMT2d/Kyei/t2PvBwtHZ8FzA8FvsPtXKEGRkvsFO1Ee+QKr9iTBVTndXhY8w9gpvax6flDy1
	UUAvk/8AZfTS3tukxd/OLF4kObY/PFwzLMob4/yg3TJH4qVjiQxsz/RMqZYt09UJOlocNnOSVdc
	QOfm79zwoSVnTriPn5rD7ZMcE7PvANYxmfvqeZSVXY1VqEy9ROW6chHrNYAmecZvnmQ==
X-Received: by 2002:a17:90b:5590:b0:3bb:7b71:4f9 with SMTP id 98e67ed59e1d1-3bbbaeb5c2fmr15297636a91.2.1798390880885;
        Sun, 27 Dec 2026 09:01:20 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:01:20 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	shuah@kernel.org,
	frederic@kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 00/14] rcutorture: Fix KVM reruns and result checking
Date: Mon, 28 Dec 2026 01:00:53 +0800
Message-ID: <cover.1798390398.git.kunwu.chan@gmail.com>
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

Hi,

I asked kvm-again.sh to rerun hazptrtorture with no readers.
The guest reported SUCCESS with four.

I had added "-- initprobe hazptrtorture.shutdown_secs=91" to a
copy of qemu-cmd to see what init would get.  I reproduced this
by putting the same arguments after hazptrtorture.nreaders=4 in
kvm.sh's --bootargs.  The rerun removed the old reader count and
passed the new one to init.  That left one reader per online CPU.
Patch 6 keeps the new setting before --.

In a simulated rcuscale rerun, I left TREE.2 out of the plan and
removed its qemu-cmd.  Recheck printed the old 99th percentile for
TREE.2 (7 us) alongside the new one for TREE (2 us) and returned 0.
Patch 4 rejects the incomplete plan before starting a guest.

Patches 1-7 fix how we start and rerun tests.  Patches 8-12 fix
how we check the results.  The last two patches exercise these
paths without booting a guest.

I dropped the separate hazptr.sh from patch 11/28 of my November
series [1].  Patch 9/9 of the hazptrtorture v2 series [2] shows
how to use kvm.sh with PREEMPT.  Two checks from hazptr.sh move
here.  Patch 9 checks the guest verdict and patch 11 catches
missing console logs.

This series applies to linux-rcu/dev at 6aa8ed96a29a and does
not depend on either hazptr series.

[1] https://lore.kernel.org/r/20261104165504.2430480-12-kunwu.chan@gmail.com
[2] https://lore.kernel.org/r/20261221161123.1111643-10-kunwu.chan@gmail.com

Thanks,
Kunwu

---
On four x86-64 KVM vCPUs, I reran the same PREEMPT kernel with
both a bare and a quoted -- in the saved command.  Both guests
reported SUCCESS with zero readers and one writer.

All 197 rerun, 169 recheck, 36 writer progress and 35 NMI checks
passed with both gawk and mawk as the default awk.  CPU placement
and rcuscale percentiles use gawk explicitly.

Kunwu Chan (14):
  rcutorture: Wait for the QEMU exit status before clearing build.run
  rcutorture: Check console diagnostics after in-place reruns
  rcutorture: Propagate kvm-again batch failures
  rcutorture: Check the entire scenario list before a rerun
  rcutorture: Keep kvm-again from overwriting earlier results
  rcutorture: Keep rerun boot arguments on the kernel side of --
  rcutorture: Plan CPU affinity with gawk before starting a batch
  rcutorture: Remove the temporary directory left by parse-console.sh
  rcutorture: Require a single successful hazptrtorture verdict
  rcutorture: Collect build and console errors from each nested run
  rcutorture: Reject incomplete hazptr and rcuscale guest runs
  rcutorture: Report failures to write console diagnostics
  rcutorture: Test KVM reruns and saved QEMU commands
  rcutorture: Test KVM result checking

 .../selftests/rcutorture/bin/functions.sh     |  65 +++
 .../rcutorture/bin/kvm-again-test.sh          | 546 ++++++++++++++++++
 .../selftests/rcutorture/bin/kvm-again.sh     | 245 ++++++--
 .../rcutorture/bin/kvm-find-errors.sh         |  78 ++-
 .../rcutorture/bin/kvm-recheck-lock.sh        |   2 +-
 .../rcutorture/bin/kvm-recheck-rcu.sh         |   9 +-
 .../bin/kvm-recheck-rcuscale-ftrace.sh        |  18 +-
 .../rcutorture/bin/kvm-recheck-rcuscale.sh    |  30 +-
 .../rcutorture/bin/kvm-recheck-scf.sh         |   2 +-
 .../rcutorture/bin/kvm-recheck-test.sh        | 481 +++++++++++++++
 .../selftests/rcutorture/bin/kvm-recheck.sh   | 233 +++++++-
 .../selftests/rcutorture/bin/kvm-remote.sh    |   3 +-
 .../rcutorture/bin/kvm-test-1-run-batch.sh    |  34 +-
 .../rcutorture/bin/kvm-test-1-run-qemu.sh     |   8 +
 .../rcutorture/bin/kvm-test-1-run.sh          |   9 +
 .../selftests/rcutorture/bin/kvm-test-lib.sh  | 114 ++++
 .../selftests/rcutorture/bin/kvm-transform.sh | 234 +++++---
 tools/testing/selftests/rcutorture/bin/kvm.sh |  27 +-
 .../selftests/rcutorture/bin/parse-build.sh   |   8 +-
 .../selftests/rcutorture/bin/parse-console.sh |  78 ++-
 20 files changed, 1975 insertions(+), 249 deletions(-)
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-again-test.sh
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-test.sh
 create mode 100644 tools/testing/selftests/rcutorture/bin/kvm-test-lib.sh


base-commit: 6aa8ed96a29a1105dd9cb62afb179d4226f92175
-- 
2.43.0

