Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798854916;
	b=cvvKodEAELrxwIUVaIG6cNcSj2rYw2qtL4hLx5Bg6Ch1XmL+IibrVLPLkEhbO/Gvp+XG
	 d5zYLTsfStgLuFn9o+0Iu5qxsgYyC9UQKy3b5FgNYD2JZTkUmvGVpD7cby66Jy+xwtM/4
	 LCVOVLQ0O3fS5rTaZY5unBDfzLIk2bb6FmOBQqw47vn1QwpdHsB+DpI1my715tD9CdD4e
	 mLAjHbr9rnuCxyM7dC0nlDIwOUZQRCaF1EbVFczVEV03XXhWUE4eTMcMPXCV8nO62Ku9X
	 isK2HBAAeskwG8p0elxckS49E2+tAQwNQgjF5fW0mGk/+HWlLhZxTwO99vtN6fd+AhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798854916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HQPx68JqXu5aDYti3WJGRO2nOmdPaQPs5Jj25kmMuc0=;
	b=XPwc0ehJb7XKXy0Ac/CIpB7+pUBAd0jnjBUzemK7d9683rYg+454B6ocxXFESw7W4XDw
	 nCfAXggUw/8GXEmiBpBiZEIClzRTFGdL7CATVQsdWXVtL52IU4hnd9cSvhibIRAlyirCI
	 KCFjXpy8fwovreBqMwDvwMjItpUE5YMcC399jfpiznH313JMEpNlg2+q4YoT6GQRJlKmr
	 sywnr7ruwS4PuXoSqU6dd1ZBtpd/Jf398qEvpDrwPRMhdhimyEaqzINvCcvSa74I0EWWu
	 oZYyu1T9bNlX7SSV43MUa9kdIlbIMfQFOWJnV64pHaK8b1i6ZbLKEgT32K0JwGti9Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFKsy558;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8B9606A31F
	for <linux-kselftest@vger.kernel.org>; Sat,  2 Jan 2027 01:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D8B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFKsy558
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f72401e697so38544895ad.1
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 17:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798854914; x=1799459714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HQPx68JqXu5aDYti3WJGRO2nOmdPaQPs5Jj25kmMuc0=;
        b=IFKsy55852wNeubvi/024LnXAz4icmWrNdOAAUxd2syQszZmNKDgk4P5DcBwOanbMJ
         yV79CUzTkLCuic1F11cpM4DKBi1X/E+oRryzxtHtd1QCgR7nYpSm+EuZ1yjYuXpmmzBJ
         d4cem4tnSlvCCh3g20udQoUpTZerUJfJx++WJCadu4yFX/AEKSLoIlY+WCfh7gSW3vAa
         L4w5zyCqfcANtPSNkXMWNfpxme1CAEyWKDpOLc0MLCJIgbVcduPh59E+t6bBrEdwUKk5
         jNWEiJxDreXxaCkEW2ZsdKngK7+4s05D/Vc4AeufbSLmKZdjgXr10xB6eYr3aHgmaS3/
         ykIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798854914; x=1799459714;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HQPx68JqXu5aDYti3WJGRO2nOmdPaQPs5Jj25kmMuc0=;
        b=GOkYR4dwFMPOHFUi1hvkUNxDOsGZ3gR3aEUYS6luE1HZ/TWZRP/RctIremCu562di3
         31Y/JwFPgt2Ywbp1GKltZozLXP6X+biJtyTSniU55hASRPtSQnh2kZd93H3RQ5+xX4Uj
         4VkjPjwuO5IUl+U9xzoCXmlHIUk2ddjgRyLGcmx23jfkVr0HLvbKNfaPZjzjU7qJ/3CU
         bxxLH1nJfGLxZFS56ww157cFsmdc5q69qF37/ARLCSbYsjOBLsAHdrBpuoCIY2igGW5u
         b184tVIis9WtLLSmpQhOGmz3X6dzDVPHuS6J5gTliot8KkiNel2w57SxkJltxLW9epjG
         HY7A==
X-Forwarded-Encrypted: i=1; AL+hErGfhj9nvqcazlYFzkiW4dwvAhE7UG3J3nNAC9Wj2KbojN2XDC9JynIxNGF2ZpkYK7YeX70nPAt2L8kP4ZDEF4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7gcfmc6ct8Mzi+zzx9c2iCxGuMtYJluAh6MGgTRGkbwrx6zIq
	oKNA9cV0tckLSli1XM76b2N57WackzN6ug+jMxTnVWFrmNawNGFNv2Em
X-Gm-Gg: AZFdTZe5NCSTzWICW7cZdpMh5zkwofqSvaNpBbIY4ZQpts38cB3Fn0Q+9cSAHC5nrKU
	Rw1W9yC0zahy9PqYj8wXqbPlcCVsow78GnN60GIlmMl5z/RWsO2ssKESd0QflaUmlQG5hjOd3CP
	nrg+4/dcAhEnEEYdgSXfOACd6JBClTOZ1D4yYo24fsjxrsQPJE7ZVqd3qvI+ANgEXIsOKt09l8D
	pY4Ld6riwDGo5WzFDdEyCZUOcULHQYArqRy+nFk5FE1qmzg0EZjSWBqqrr1XKcPIFLFcjZ+GVCy
	oOFjGN5251uh4z2VdSbyfLVlGmanYjl/Owd0PlPwn++1q8fZvqY5jqs0EG2/Y2Hfrum2wlTo4Sw
	BgVloaM7W7OaIcw7pC3/Ek6nYpYfN5EN3fMVaTskdf9XyRcaBryVyOucDCLNxsQ6Wr289pSSX3a
	17676ZQjawcqBnTDinpmK7I1TH5C5Ca2PBdBsaq0EL86o5LMiajEqOclZ2Z5qtyEfFXP8ZRQhWN
	m+PVzogjSAQ2AAqMgjC2nk36HezBQGRJlZP92aBeNGJbE+xWUSn761kwEMrKOXi1QyeICxoH+mO
	VEOWhh3ZXWaNpvh8OEELnoz3kse6Hq59Le7pOnX1M9MnPUgJNBcoeMnqRnFfAA7Gmadj3lnSfsi
	deov7
X-Received: by 2002:a17:903:19e5:b0:2f0:4fa1:9661 with SMTP id d9443c01a7336-2f7722fcca4mr271965835ad.18.1798854914028;
        Fri, 01 Jan 2027 17:55:14 -0800 (PST)
Received: from VM-0-12-ubuntu.. ([111.231.166.127])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72a544826sm256215765ad.29.2027.01.01.17.55.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 17:55:13 -0800 (PST)
From: JT Wang <ewilde1311@gmail.com>
To: bpf@vger.kernel.org
Cc: skyman-wftw@hotmail.com,
	ast@kernel.org,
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
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf 0/3] bpf: Keep what a pass without errors has proven
Date: Sat,  2 Jan 2027 09:54:58 +0800
Message-ID: <20270102015502.4111122-1-ewilde1311@gmail.com>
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

From: JT Wang <skyman-wftw@hotmail.com>

From: JT Wang <skyman-wftw@hotmail.com>

A valid program that works on v7.4 still loads on bpf/master, but then
it can be cancelled in the middle of its work, or it fails with the
context size that it used before. The retry that lowers a raised bound
can lose the proof that a loop ends. This series keeps that proof.

1. What a user sees

A user loads a syscall program and runs it with BPF_PROG_TEST_RUN, as
on v7.4. The program has a short loop that passes ctx plus the sum of
two offsets to a helper, which writes one byte there. The offsets change
together, so the sum is never above 100 and 104 bytes of context are
enough. An outer loop over an iterator runs the short loop many times.
All loops end. On bpf/master one of two things happens:

- A small program is cancelled if it runs for longer than about 250 ms.
  It returns -ECANCELED and its work is not finished. On v7.4 it runs to
  its end, in about 1.2 s in this test.
- The same program with about 20000 more insns runs to its end, but it
  now requires 208 bytes of context. A caller that passes 104 bytes, as
  on v7.4, gets -EINVAL and the program doesn't run.

A plain load gives no sign of either.

2. What is known, and what is not covered

Both effects behind this are described in the tree:

- cd97aa1387d9 ("bpf: Do not let a join raise what a program requires")
  says that a join can raise a bound, and that the program loads and
  then cannot attach or run. So after a pass without errors the verifier
  partitions more, in a small budget.
- The comment of flow_prune_peeled() says that a state can be "pruned
  for the price of may_goto". If that causes an error, the next pass
  doesn't do it.

Neither text covers what happens when both meet:

- The retry of cd97aa1387d9 lowers the bound, but it prunes a peeled
  trip, and the loop gets may_goto. The pass before had a trip count for
  this loop. This is not an error, so nothing undoes it.
- In a large program the small budget is not enough for another pass, so
  the raised bound stays.

It starts with 09c84023b0b4 ("bpf: Verify in passes"). There the small
program stopped early and returned 0. Since ad3abfdd038d ("bpf: Let the
kernel cancel a frame that holds references") it is cancelled.

3. Why it is hard to fix in the retry

Three changes in the retry were tested. The sizes are the smallest that a
test run accepts, in steps of 8. The short loop has up to 63 or up to
255 trips:

                small, 63        small, 255       large, both
  v7.4          104, ends        104, ends        104, ends
  bpf/master    104, cancelled   104, cancelled   208, ends
  A             104, cancelled   104, cancelled   104, cancelled
  B             104, ends        208, ends        104, ends
  C             104, ends        104, cancelled   104, ends
  this series   104, ends        104, ends        104, ends

  A: a larger budget.
  B: A, and no pruning that costs a loop its trip count.
  C: B first, and if that fails, the retry of today.

None of them fixes all cases. C is the best, but the small program with
255 trips is still cancelled.

4. The idea of this series

Two requirements collide in the retry. It has to find a smaller bound,
and it has to show again that each loop ends. The partition that helps
with the first can lose the second.

But the second is already proven. verifier.rst says that a pass without
errors "is a complete proof of the program". Its precision is a guess.
This series draws the line there:

- That a loop ends is true for the program, and later passes keep it.
- The precision belongs to one pass, and the verifier can drop it.

Then a retry only has to lower the bound.

5. The patches

Patch 1 marks the loops that needed no may_goto in a pass without
errors, and later passes don't add it. Loops with rt_bounded are left
out. The commit message explains why this is safe.

Patch 2 scales the budget of the retry with the size of the program. It
comes second, because alone it is A above.

Patch 3 adds selftests, also for a loop that must still get may_goto.

Tests, on x86-64:

- The verifier selftests have no new failures.
- Veristat shows the same verdicts and insn counts for 4416 selftest
  programs, with and without CAP_PERFMON.
- 1500 random programs were run, with loops that end, loops that don't,
  and loops that depend on each other. No program hung. A version that
  marks all loops hangs in the first program, so the test can find this.

Two limits: No real program is known to be affected. And if the first
pass without errors already adds may_goto to a loop that ends, the series
doesn't change that. That needs a separate change.

This series was prepared with AI assistance.

JT Wang (3):
  bpf: Keep the proof that a loop ends in later passes
  bpf: Scale the budget that removes a raised bound
  selftests/bpf: Test retries that remove a raised bound

 include/linux/bpf_verifier.h                  |  3 +
 kernel/bpf/flow.c                             | 22 +++++-
 kernel/bpf/verifier.c                         | 16 +++-
 .../selftests/bpf/prog_tests/syscall.c        | 23 ++++++
 tools/testing/selftests/bpf/progs/syscall.c   | 26 +++++++
 .../selftests/bpf/progs/verifier_passes.c     | 75 +++++++++++++++++++
 6 files changed, 160 insertions(+), 5 deletions(-)

-- 
2.53.0

