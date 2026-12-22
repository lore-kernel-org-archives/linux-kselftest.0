Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980883;
	b=TELROrTXIXRJDrlY2ZI8DOm0rYiMmCCgJj71bQmqFNfkhv14iTQDfuGtJxFkbWH2BQFg
	 mpVTkBRp+BmAKMcXBlJeHQOA24lJbI4WtA/7fOtNFkAKbfIvSnvVLkVZbjhvmfX0Iw9Zt
	 SRYAwwvzctJm0rbL5K67f4ixK+yzMACh7fXza35xnNYFwjy2V67ktKV2QYKGwacchmxyd
	 hyd2Z+9vafZXaXArVWl7QrLmA0ghvALD50C+gQlpmzS5uLsCZ91+L/3UqCulmLjLq18vp
	 GpPAVW3GDqYlU05GtF1Ojd37k9sLLlKIid98JpJx+F0zKQtncPWi+Q+axOU0UUbNvAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fj7bFWywTvJ30R6e0Wlub2fUlFAxN4mp2FvqjFS+2Ho=;
	b=cJqT1CD2sfG1M2AJgl+qlR78pVu3vZUUSlN+BiOAVh3CxQ3p2nuK9DagMf0b57Wjtu+e
	 54sCrP5KEHf++r4Vct0J/CPvOsUtsHvX8xkMn/iCTSx47rnPMQEejZDLCgKFS+pJky77n
	 rl+dEYiPWhvdf4q29dzI0Mo34Ky9mBsMdR7QZtINWZuvfj+GYkZgZA6iFmMsm7e5N1ecO
	 aAYxF5X1DFRQ/j2edxiKwJNdt92MjILRmFzrrw3C+ygGtsc97kU+S/Zqg/ZVZzOqyNGZq
	 Y/QRcuupYq0GpdVwcCW7W6Dy0EE+IYrQq0uFBAk4rnnIbn25zFsN1wuKbnconE1VZsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moLUGl8D;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B15606A31A
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 23:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77B15606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moLUGl8D
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f743644693so8366245ad.3
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 15:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980883; x=1798585683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fj7bFWywTvJ30R6e0Wlub2fUlFAxN4mp2FvqjFS+2Ho=;
        b=moLUGl8DX6Wtm35zIT/qMKRxj+X4bmw7Gy7Lp4ym0YmOBnzvSIC4N35kx5H7NxeyxA
         wZqtKX2OZGZFrECYU3GwiJSFP87sZ0TrrBc4LkekwqJcT0MKyIiX5ZaZZ1rmx3CPirUy
         eW+GNWIV3kfMfPhcKCEZHw1r9+A8kV3r+WnMj3FL7pSqf1KSko19KicrtOAz70yO4CM6
         ugDCXvyxZDnzdO3ExS2th5Mx8Ne4kaxZenPsfZyMLa0ORsrZcetb6Ur/gDR3QVulMG9n
         k2KCfeQJedlMopa0JJ7wD4OxTxMzl4Eh6fwQo2ZB2yEHi/zWXH9cYmAUcPWpDQ60PdT4
         aprQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980883; x=1798585683;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fj7bFWywTvJ30R6e0Wlub2fUlFAxN4mp2FvqjFS+2Ho=;
        b=esJ5PSZxyStu0Kfc7l+C03uIwDzC8UMKcRQM5jwEjqBse3h2PB1hHWxNw6+PlzIV+a
         hbok5wOvNIPRJ0+9HBqx9PDp81FxxWQwN+YO+ZnsAb8Wxfrybh5CaaLdBT1+KDQHxfz1
         ChPqEqoMQmItceATDCAzn20miNzbKQhAZYBX8KRVPJWqRFPrd88C2QhGokwCnFr03vTr
         x9UnTS/UrYUPhBHsBum9ic2ePMESWOz2AUHo4F0riSz5duMdpBpWWhymWD2iIXWcQV/l
         2seOXPfrWTBu5D8HT09EDIMa9ElWU7iC7Q07UNrcdcqkjqBJSgfkdr6qBH+fs1Ero7Rd
         2K2A==
X-Forwarded-Encrypted: i=1; AL+hErE0iNeEFnR0jhqa29qsZDVdGqsOOGJg5ooS2K9icizK1USWZiO3Pe0m1z2G8V5PV9aqZr6A8huyrWCr4dScGwY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFr13v2avPn5BMs5khRV4I4B1RUhr084C+aeoqeSXs0mNPyBWS
	00EHZ6zEXbBQPS2873oy4FGxxWN0BDAIAFPT5cCYtHEjGt6cQqrSBzcj
X-Gm-Gg: AZFdTZcRNFOn6SZ5tslRXZF/Q34LEbtuJv4uDIYwKSXsxgVzJPS0+UVm2kpEBePn0ua
	yVstDooSjaNS4HTtoErc7DwPxM2Wvzw5XBDHUGeMaMkfyjhRGJ6j3Z13qiP9dsP7QhcZC/cGLqZ
	3xlaFQ6I8iO+eW2/hrdt/i+u/snE2NN3ZeC+6XUlZkcrkQFXorYs6AjShzKJR6omsnUG8G9TlPQ
	a9ocDEZ4kszP63hwsy0wNEG3EbjbwmW/u6bEIR+pTNjI2+y2dIg7jAp995olkaWmDhaheiSkoVO
	/T6RS36v7yPOSNP9R1VbbKyLZYaNYi7y99Z7AXMMpB1OTGBKx6AOVvN+WhfL131uE9W3uI1jBsS
	EvmFuHSAYUfGNXT93IhG/aO4P1zTzJZrrLQvln88L3/iD0Bx4ep1hK2S8c6Xrs+gFn5ipiPzzKU
	UWfrNSHHB/x4lfvNuaqqcARYhHt2OkHqv8vk0cbkkgl11F7laKD54mqZenYGDiGgcjXwT2VVbr4
	U+BIpyMfhFI4Xz7msWXKhtN77wB+b5FrK+6cW38wGL9KE21Zlw9pJI45Zw7q6/fxf8Ja4CcsKLj
	dC0MEyDb4EKwiPHfSQaMHeTFB8VF3cvFQAEkWhVOOrLUGIc3/zFrnJyyVdc0cgVtQC0DN9+5SrB
	h2CJuVsuC4l81DREtvO+0hNSUl4j9d4noaVE9UQFsqRkgBKjuYSYOemo4WQ==
X-Received: by 2002:a17:902:f609:b0:2f1:950d:f7d1 with SMTP id d9443c01a7336-2f771b02182mr29858305ad.0.1797980882714;
        Tue, 22 Dec 2026 15:08:02 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51c09dsm77729995ad.59.2026.12.22.15.08.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:08:02 -0800 (PST)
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
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next 0/2] bpf: Keep spilled scalars over a stack write at a variable offset
Date: Tue, 22 Dec 2026 15:07:41 -0800
Message-ID: <20261222230743.19188-1-priya13swarn@gmail.com>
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

An 8-byte store of a bounded scalar to the stack at a variable offset
makes every slot it may reach STACK_MISC, even when all of them held
spilled scalars or zeros, so a safe program is rejected:

  volatile u64 v[4] = {};
  if (x >= 64)
          return 0;
  v[y & 3] = x;
  return table[v[0]];       /* table has 64 entries */

Patch 1 gives each of those slots that holds a spilled scalar or zeros
the union of its value and the stored one, as an 8-byte spill; slots of
data bytes become STACK_MISC as before. Patch 2 adds selftests: the
program above in BPF assembly, and near variants that must stay
rejected.

We found it while comparing C programs with the same programs written in
a language whose compiler inserts the bounds checks, and with a
syzkaller-based generator of BPF programs. It is the write counterpart
of patch 5 of "bpf: Ranges from callbacks, ctx fields, rodata and the
stack" (a read at a variable offset); the two do not depend on each
other.

Testing, on bpf-next 6eb627effe3d, x86-64, with and without the series:

- test_progs, test_progs-no_alu32 and test_progs-cpuv4, whole suites
  with -j: no test fails with the series that does not also fail without
  it, apart from mmap and stacktrace_build_id, which fail on and off on
  both kernels. The new tests pass, and the programs they expect to load
  are rejected without the series.
- test_verifier: 780 pass and the same 13 fail with and without the
  series; they need bpf_testmod, which does not load on this machine
  (test_verifier was run with its module load made non-fatal).
- veristat on the 239,104 programs of bpf-corpus (clang-20 objects):
  233,325 load with and without the series; no program changes in
  verdict, instructions or states.
- The range oracle of the generator, which checks each register value of
  a test run against the ranges in the verifier's log: 50,000
  generated graphs, about 2.5 million values, no violation.
- Not run: the test_progs groups that need bpf_testmod; big endian.

Swarn Priya (2):
  bpf: Keep spilled scalars over a stack write at a variable offset
  selftests/bpf: Test stack writes at a variable offset over spilled
    scalars

 include/linux/bpf_verifier.h                  |   7 +
 kernel/bpf/equation.c                         |   6 -
 kernel/bpf/verifier.c                         | 170 ++++++++++-
 .../selftests/bpf/progs/verifier_var_off.c    | 284 ++++++++++++++++++
 4 files changed, 460 insertions(+), 7 deletions(-)


base-commit: 6eb627effe3d01088c29ad34b9d9434141efd8a3
-- 
2.53.0

