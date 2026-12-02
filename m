Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195863;
	b=IoRjjfj/jHEZO4xBl/mhHSPBSFSt+CoDiLws2eyEm0uJVDRaTx5xQOMbRSXy6t9Dw/K1
	 u6b16gfgX2qv9lxyK5zglIJBEdzx3XtC/4BN/bnr3uy56hr1Xp/lGm+dMv8OrWUnGi25v
	 fjyMlyku4LpzQaW3RFC8ywzENKChH6G05IsrN8jF1pwF3a907JeGXUUM7DpYxJrpszqIL
	 8kWJaEZ+HNFcnvDDwG1lcZu2lNJXHCRHccGSFEd6RQWFQkCYzUz5quoVnHpyyTKbaI9Lz
	 wMovNyCKtU2XxkJpGJTE1gSr9Mye6enh9fsnBO6Qq5uV53uuDKoVzFYIFz0qgwJhwRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RpfmEsV1nPJ3JoShWyRC/1BCl4e2C7MZPAJx0k7tgrI=;
	b=19ZSuoqgHShcAebBY6v4Il+SBi82z5RhLNPxn9UsWq55hzNetV0hOmGgiw0EqHJOldV6
	 ZGEPW+vwsng51DDHhjuXfOtMPUjWDWI8NWXTdyUJtMpXJFnZL0GpOaXknka2Xetehyk7e
	 3Nuzngl1kI/hDx3cGEWeC6/+JY1R8VsQnkul1N8RUlcdKDUyPhBo/HNv3WbGmRSeBs2MQ
	 vypK86BoJIF1AGgGpZSOP4dTP4U52uRzlvS+sjBGQ/0IINvdyDaaeD2u4iZE8zQvT93G8
	 1vT5A6jHTEhxn4tLLzilgI/mzUreOOGm28uoRdOxk2uH3RBuol3eRh4Q1MxPHvjrozw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fiQIFMXA;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A4F606A338
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 07:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A4F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fiQIFMXA
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f041f88577so69017465ad.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 23:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796195862; x=1796800662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RpfmEsV1nPJ3JoShWyRC/1BCl4e2C7MZPAJx0k7tgrI=;
        b=fiQIFMXAOsLLgrx4bjlonPRQ8QQr3iSn0yDbYAyiLwDqmRjxgr59iPsDsgaDitiPWB
         6rQhyexdSyrCf2UyUcPfr/Pdj76zv4mFOuqHNhFpHyupXAGeVJYK9BsK82XULqh/l38s
         NFvQAc2G8wELt20tjb1tSyWzoP1NklKRakBS5zo/80IMQLAkreCGQFD9sBnbSdXu9HnO
         5vcLBms9XIquXcJgl7p6eeNvzga7mAuA6wG3CHsUROpS4RoWlW5K83dK7fW50NFzcgc7
         IV7E3yd4VkkD+03KD4ZwXhO83wHiG/GS9i9n8aQndvAnFbm629TippMFdR7YE0LjvWNN
         vq+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195862; x=1796800662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RpfmEsV1nPJ3JoShWyRC/1BCl4e2C7MZPAJx0k7tgrI=;
        b=Wxatxz8znzauO86yC5a5WHcmQftIJKRxHp3KKtMtp8Lv5eUUKVIPCmQKaI85qWehm/
         S9OBvbSXUs9tweGAhvP/DigEn2FZ3Muw9BRj6tfNfc3t9qihj3XzjGMa675VxBCUuAkJ
         BRIXQCtm9oIkcFWxNYeLwlliWeT93nsbyjC/6x6Cm/j/6tF6ZsGdQaoOST1Qi9lT9+2S
         BoSU0CE39HtNq86yeJMmwGPXG9/tDloMFOAauGYupBgimJMy+tB/EndpRJJtZaLzEtOS
         9pwS8WiV+c6CW903p8Zn4qM9ibcVDCNIt1S/yMfvSAM0h9XL1UCHOlDJoxzLzQZzzoSb
         XqRQ==
X-Forwarded-Encrypted: i=1; AL+hErG+LfpOPnxHxZ1q+OUEAhuDbda2wleBO2jnx/3RJMhmlmPoyWglpX6JliSJHQ6tVhXxK5Z6MdAq+c4CB2Cx2CI=@vger.kernel.org
X-Gm-Message-State: APuU4Z92C5K0A02+/uBC0VgEeSko5Rx9EYsE/+A0KOF3bWWOu4Zx7Orr
	aGpAIWkH+8oIDUiCDZ76JA2hKpiXSzxbrZAdS3Or5ja1pOYDmp1wGlB1
X-Gm-Gg: AZFdTZc9ETs0o/YRttvv8TegMsx0QfX53NRLn1G1tVBy0rgNPYJbp3swGBk75ctSRdG
	/IxdTEW7xyUBg+dS90PcqDC0lCLTR+Xx9KdfWfqRw2H4YDh8gdhNcsXgWsE0vrmFlLcKPmHdPRW
	1lTrGhivr4mffZshTzbvR/Jb4EZRYe1pBftCN/SW2IT73YjILXRMXFW4QA9C/HNgtBF6jvAqtTH
	skqU5HkAFHi6QTnut80fgxW/j+Vp1YXhS58+tSGEOcBTcg3Ya3YR/EdzJN/zUQrtlNr30kDxK2w
	Sf8NvMNwh9iGj1qZYvPnFpZT+qN2rI7TvHgh4H4V5jtDAzLgooy9pjRpk8dDzBFLcSCRI89ogoz
	/tIftvttZ1oZJNiO+owgZ73OnieJ2/mPrYo9I7pxr+zomZbq9VuV6dxkoqJTcQDCCodEDe1GbtR
	BOVgLoU9EqGfVi9WuP9M2q7piKbCmGNbwgN485Xrprf+gUJPgxdTVbrLHmNGloLXXTwZxDb8anP
	t8InllMo8OHA+ZRtAWuqIebZJ2aDEVBV9hRDT0ah8Qx/SrUtgPCQH+42ZVTP8HsPD3eR3y6C9HE
	LoD7jFPzS+O/P9IzuFP4f/wt6hvhLWS6AbhCwKk0X21eqPqyq6Zv3S1ZIrdRUmiTiSCp0znMFJ+
	SfegVUFKZClndw+tiqzX7Ag==
X-Received: by 2002:a17:903:41cd:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f03ef5a3ebmr410143645ad.3.1796195861850;
        Tue, 01 Dec 2026 23:17:41 -0800 (PST)
Received: from LDYT9Q2G2M.pvgl.sap.corp ([2a09:bac5:cad1:1d37::2e9:103])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1207f1sm196414695ad.64.2026.12.01.23.17.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:17:41 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Tejun Heo <tj@kernel.org>
Cc: Zhiqi Zhang <zhiqizhangg@gmail.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v4] cgroup: Preserve sign for fractional input
Date: Wed,  2 Dec 2026 15:17:33 +0800
Message-ID: <20261202071733.4873-1-zhiqizhangg@gmail.com>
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

Read the leading sign once, after skipping whitespace, and parse the
whole part with unsigned sscanf(). Compose the scaled unsigned magnitude
with overflow checks, reject results above S64_MAX, and then apply the
sign once at the end. This also rejects a large whole part that used to
wrap during composition and be accepted as a small positive value.

Extend the cpu.uclamp.min parsing selftest to cover negative fractions,
rounding across a whole unit, rounding to zero, long negative fractions,
whitespace after the sign, and whole-part overflow.

Fixes: a5e112e6424a ("cgroup: add cgroup_parse_float()")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
Changes since v3:
- Keep sscanf() for the whole part, using %llu after reading the sign,
  as requested by Tejun. Whitespace after the minus sign is accepted.
- Check the composed magnitude against S64_MAX for both signs and remove
  the S64_MIN special case, as requested by Tejun.
- Add cpu.uclamp.min cases for whitespace after the minus sign.

Changes since v2:
- Parse the sign separately and apply it after composing an unsigned
  magnitude, with overflow checks for scaling and addition.
- Add a cpu.uclamp.min case for the whole-part overflow reported by Tejun.

Changes since v1:
- Rebase onto cgroup/for-7.4-fixes at 05afa0c55015, including
  4ac4766e93f3 ("cgroup: Fix divide error on long fractions in
  cgroup_parse_float()").
- Extend the existing cpu.uclamp.min parsing selftest with negative
  fractions, rounding and long fractional input.

Validation:
- arm64 defconfig and W=1 kernel/cgroup/cgroup.o with GCC 13.3.0.
- Built tools/testing/selftests/cgroup/test_cpu.
- Ran 221,127 userspace cases against extracted kernel parser code,
  including the kernel sscanf implementation, with ASan and UBSan.
  All matched an independent integer oracle. Compared with v3, the only
  differences were accepting whitespace after the minus sign and
  rejecting magnitudes that would require the S64_MIN special case.
- scripts/checkpatch.pl --strict: clean.

Runtime validation:
- Built and booted both the base and patched arm64 kernels under QEMU.
- Ran the unchanged test_cpucg_uclamp_parse() from this revision. Its 19
  cases passed on the patched kernel; the base failed on "-0.5".
- Ran the same 198 additional write/readback checks for cpu.uclamp.min,
  cpu.uclamp.max and io.cost.qos rpct/wpct/min/max in both guests.
  The base failed 68 checks; the patched kernel passed all 198, including
  exact errno and unchanged state after rejected writes.

AI assistance: I used Codex to adapt the fix to Tejun's review, prepare
regression tests, and draft this revision's description.

 kernel/cgroup/cgroup.c                    | 25 ++++++++++++++++++++---
 tools/testing/selftests/cgroup/test_cpu.c |  9 ++++++++
 2 files changed, 31 insertions(+), 3 deletions(-)

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index f6df192417..e9625c92c3 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -36,6 +36,7 @@
 #include <linux/magic.h>
 #include <linux/mutex.h>
 #include <linux/mount.h>
+#include <linux/overflow.h>
 #include <linux/pagemap.h>
 #include <linux/proc_fs.h>
 #include <linux/rcupdate.h>
@@ -7541,12 +7542,19 @@ static u64 power_of_ten(int power)
  */
 int cgroup_parse_float(const char *input, unsigned dec_shift, s64 *v)
 {
-	s64 whole, frac = 0;
+	u64 whole, frac = 0, scale, abs_v;
 	int wlen = 0;
 	unsigned int i;
 	const char *p;
+	bool negative = false;
 
-	if (sscanf(input, "%lld%n", &whole, &wlen) != 1)
+	input = skip_spaces(input);
+	if (*input == '-') {
+		negative = true;
+		input++;
+	}
+
+	if (sscanf(input, "%llu%n", &whole, &wlen) != 1)
 		return -EINVAL;
 
 	p = input + wlen;
@@ -7565,7 +7573,18 @@ int cgroup_parse_float(const char *input, unsigned dec_shift, s64 *v)
 			frac++;
 	}
 
-	*v = whole * power_of_ten(dec_shift) + frac;
+	scale = power_of_ten(dec_shift);
+	if (check_mul_overflow(whole, scale, &abs_v) ||
+	    check_add_overflow(abs_v, frac, &abs_v))
+		return -ERANGE;
+
+	if (abs_v > S64_MAX)
+		return -ERANGE;
+
+	if (negative)
+		*v = -(s64)abs_v;
+	else
+		*v = abs_v;
 	return 0;
 }
 
diff --git a/tools/testing/selftests/cgroup/test_cpu.c b/tools/testing/selftests/cgroup/test_cpu.c
index 369d4930c1..b8105bb000 100644
--- a/tools/testing/selftests/cgroup/test_cpu.c
+++ b/tools/testing/selftests/cgroup/test_cpu.c
@@ -819,6 +819,15 @@ static int test_cpucg_uclamp_parse(const char *root)
 		{ "50", "50.00\n" },
 		{ "0.125", "0.13\n" },
 		{ "0.999", "1.00\n" },
+		{ "-0.5", NULL },
+		{ "-0.005", NULL },
+		{ "-0.999", NULL },
+		{ "-1.999", NULL },
+		{ "-0.004", "0.00\n" },
+		{ "- 0.5", NULL },
+		{ "- 0.004", "0.00\n" },
+		{ "-0.5000000000000000000000000000000000", NULL },
+		{ "-18446744073709551615", NULL },
 		{ "100.01", NULL },
 		{ "abc", NULL },
 		{ "0.5000000000000", "0.50\n" },

base-commit: 05afa0c55015b3c7f3c2136dde7fbcfe5195b21f
-- 
2.54.0 (Apple Git-157)

