Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795964492;
	b=z2RXM7/gzmkign6UtqC4L8yyMCwLrke0WZrt8pMDJgXKNDwba3FVwsEtmTyjfjZ+xkfa
	 uq/O3MrQYd3zRBrecgNfUoFq4L/n/P+a4YMHgR3J0BOZyU1FTD0BAMntvLFuaBqv+xmWr
	 Kav1tqpQ7akJdhTtY4xROlyo+wXkFoc3p8AZ5fAFrX5XxVrtwphvwdP1TfsVcKUgDL2vX
	 bzYNPLlRhCN2Wa+nUormfFoQL7PfNe7IUtfTMHEk2v5ZBbJ/v2VmDLk1JOhY0dnIyLw5l
	 7I61YTXNFNG08j8LK1fsxNzBog+za3UjYscQCsNaGZfz1e7V41m8sc867Z1ICJ5803w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fVt/ltbCykrQt7u4Sgu+58RwrpvGY3+nqT26Luzj6rk=;
	b=1fo00MS/S2Mh3yqHyn2/XZFR/Q5X5xlSh//k1P4TzDQz/GzDm9i7q5nhDWx4ia/+sVD+
	 ynfsL0IrBXUa9yc9rKTlNC6VbrZ2VEqZOwFRUmW4w2VPZQG/5dSICwNHv7RUXPyrdxXB9
	 3lf2qGFh1MR2daomBaFO5Sn3QrPcqxmpQX845m5a7qAfo+7oyC65J4sFZIzIorYM1FuWT
	 v/zrOYNWSGdQIYoyqFaxuTUZyAxZ01QF2JAjuT2f4+m+R1Fub0IdSXvgfMgf8JZMe+bnh
	 Tz4g0LThwVhxBzRuUMrXPEiPIaLDWQXCK5ikP7fla1oHQFCxryxlhP1P2+sWFtgkfKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=va0CaorM;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7265606A325
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 15:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7265606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=va0CaorM
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so5607696b3a.1
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 07:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795964491; x=1796569291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fVt/ltbCykrQt7u4Sgu+58RwrpvGY3+nqT26Luzj6rk=;
        b=va0CaorM6dvaFH/hR1R8a3uSz6fmiFWgpGxZ6e8Ckryp/EUM1ltMfWqBfDADWqUGYb
         s+Y8Nxm75MNF6hL8Ls8SxIY0kveCrbBmTsC0ucAwtNC/Kdpbsk4fCp7WGmAto7LhI759
         vBwnGcmcJOvMp+oGREq+f28020nTkk9Pyq22TNo2ZMDwhnPrT9b0/v35aiwpsRqqlaKM
         g6Vf7rSSreeIoECnPYRlZXq2ufB2td7kIHC6kUxYHouTp/d+ynldfiVOkEAU6Dc8f+PA
         7oTwlUoZ8Xaq+4A9Ookjh7YY9bMgBIgKCzjJQQ1oaxFjG0Y1zQLV2atn5fNLG9LQRAOY
         kH5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795964491; x=1796569291;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fVt/ltbCykrQt7u4Sgu+58RwrpvGY3+nqT26Luzj6rk=;
        b=0cy+VQTzV68SdjeMsHM++HisUbseYcJ62Ixj9sL9i2cMAUYMH850iLePB4Yl8IjxqK
         +imbisDkvzkWbvFKKaiweS3qgX5PEvvQccfhH5w0pVuon0UzZLSJL7LEDjRqp9+cl/iT
         lq1q2JMuD6Iqcz6BzKMbAf9Or4EuWLXmt/eksGiu9Wo2YBg/0oxIGDOifbRmhcXWaYvx
         7l5EDEg49o+NH+jyC3TY3m7H5Pq0s/2hEXsKxxxpDpbHmEXZRj0ZgE/eT3sVI9ouqVlp
         jJfE2MOLtZPC6NM/lDnyjmQNwt+wrBxYFKNNu2XP3PsODfNTzNYxPK5uh6NabL+J+Kf3
         KCmQ==
X-Forwarded-Encrypted: i=1; AL+hErFBIXa9ZlYXJl3ymneXhB8m0vkGRm4Iv/orlmDy0jxq2h2/DYo1OKAeseIUMPYDZzTJNhsRFdz647y0nBTsivM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/p6ncDt7lfEsPBa4JiTM/CMntE2cp1UH/yAOaw4OTOWsapodut
	6J3Lh8Jtmur5SXOSGBsVWj80nj2Co2H0EM/23I3MVliI/Q/EYdMCgzbH
X-Gm-Gg: AZFdTZeOFkcojBjpyUTXrouAdDv3J3n5IERVN8OSqzaCHF42tqjzTf3XvhSyokVv5/C
	AWX7m3PmU4iKGrDg61f/yTyqFefRcOpOo9TYrsCCvJbykZCg+iL7qqKeRZlD5PuFOehJY/nl530
	1unHJl0Fq80C6aPz4CMqJ/cy9sHvBWKcdG9Hh2gGmjIayn4gfpxenJLGkLV5HdbZhXnQvGO9fDB
	yU8Lcv4A+BJMHIR2iNkN8G2lUc8ceiX+IWReSB89U77NT7DgYJvpQY7eSVpBJTMazeXtR/XUO35
	qP/ttb/lcTmaxXLxZPqBS0qaYIelZxIJHj7BSm7xxYcbB4SxrACrwI1wBakeu6jdPNET/Dgth4v
	tWbUeIx5ThMcduOcVU5iuxCz0knilk7HSLQthe9mNw+gvFPL8//mazqMG+N7Pva35iOsJkkkJ4W
	BwcNaO4XTwlrVgOn4jN7xlv4Or3KZqskf1JSkqR2u2CLHDWXTejPaKK3quHtZnFZWqJql9R00tE
	R0hkTQbrdv2ZKb37wEgvW65U98Tddp3YDfQLuqTCJdDSouBS2n8bnRlrYOjVykeL9dEz/SPGbsY
	CtgrbHDh9M41TONpBP2nbR2mK9Rla4vbSrec589/sCjB2ygGIQKjNeuZUe3u8+YsOEldN5NrPpw
	aE0ZxcDcdoDrv6ytXQrWG1HdT
X-Received: by 2002:a05:6a21:3986:b0:40a:4e99:5aae with SMTP id adf61e73a8af0-40a4e995d4fmr9321281637.27.1795964490966;
        Sun, 29 Nov 2026 07:01:30 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:1caa::2db:4c])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea7c29sm15981938a12.1.2026.11.29.07.01.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 07:01:28 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Tejun Heo <tj@kernel.org>
Cc: Zhiqi Zhang <zhiqizhangg@gmail.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2] cgroup: Preserve sign for fractional input
Date: Sun, 29 Nov 2026 23:01:17 +0800
Message-ID: <20261129150117.67061-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261126065958.89207-1-zhiqizhangg@gmail.com>
References: <20261126065958.89207-1-zhiqizhangg@gmail.com>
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

cgroup_parse_float() parses the whole part with sscanf() and accumulates
and rounds the fractional digits separately. The sign is only carried by
the whole part, so "-0.5" is composed as 0.5 and "-1.5" as -0.5. If the
fraction rounds up to a whole unit, "-1.999" at two decimal places is
composed as zero.

Callers such as cpu.uclamp.* and io.cost.qos reject negative parsed
values. Losing the sign lets negative fractional input bypass those
checks and be accepted as a nonnegative value.

Use the leading sign of the input, after skipping whitespace, to negate
the rounded fractional part before adding it to the scaled whole part.
This also handles negative input whose whole part is zero, while keeping
the bounded fractional parsing and rounding unchanged.

Extend the cpu.uclamp.min parsing selftest to cover negative fractions,
rounding across a whole unit, rounding to zero and long negative
fractions.

Fixes: a5e112e6424a ("cgroup: add cgroup_parse_float()")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
Changes since v1:
- Rebase onto cgroup/for-7.4-fixes at 05afa0c55015, which includes
  4ac4766e93f3 ("cgroup: Fix divide error on long fractions in
  cgroup_parse_float()"), as requested by Tejun.
- Negate the rounded fractional part before composing the result, keeping
  the new bounded digit-by-digit parsing unchanged.
- Extend the existing cpu.uclamp.min parsing selftest with six cases for
  negative fractions, rounding and long fractional input.

Validation:
- arm64 defconfig and W=1 kernel/cgroup/cgroup.o with GCC 16.2.0.
- Built tools/testing/selftests/cgroup/test_cpu.
- Ran 195,068 userspace cases against extracted kernel parser code,
  including the kernel sscanf implementation, with ASan and UBSan.
  All matched an independent integer oracle; 80,320 cases reproduced
  incorrect negative results on the unpatched base.
- scripts/checkpatch.pl --strict: clean.

I have not booted the patched kernel to run the cgroup interface selftest.

AI assistance: I used Codex to adapt the fix to the new parser, prepare
regression tests, and draft this revision's description.

 kernel/cgroup/cgroup.c                    | 4 ++++
 tools/testing/selftests/cgroup/test_cpu.c | 6 ++++++
 2 files changed, 10 insertions(+)

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index f6df192417..f0f329eca5 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -7565,6 +7565,10 @@ int cgroup_parse_float(const char *input, unsigned dec_shift, s64 *v)
 			frac++;
 	}
 
+	/* The whole part does not retain the sign of "-0". */
+	if (*skip_spaces(input) == '-')
+		frac = -frac;
+
 	*v = whole * power_of_ten(dec_shift) + frac;
 	return 0;
 }
diff --git a/tools/testing/selftests/cgroup/test_cpu.c b/tools/testing/selftests/cgroup/test_cpu.c
index 369d4930c1..f1f91ab588 100644
--- a/tools/testing/selftests/cgroup/test_cpu.c
+++ b/tools/testing/selftests/cgroup/test_cpu.c
@@ -819,6 +819,12 @@ static int test_cpucg_uclamp_parse(const char *root)
 		{ "50", "50.00\n" },
 		{ "0.125", "0.13\n" },
 		{ "0.999", "1.00\n" },
+		{ "-0.5", NULL },
+		{ "-0.005", NULL },
+		{ "-0.999", NULL },
+		{ "-1.999", NULL },
+		{ "-0.004", "0.00\n" },
+		{ "-0.5000000000000000000000000000000000", NULL },
 		{ "100.01", NULL },
 		{ "abc", NULL },
 		{ "0.5000000000000", "0.50\n" },

base-commit: 05afa0c55015b3c7f3c2136dde7fbcfe5195b21f
-- 
2.54.0 (Apple Git-157)

