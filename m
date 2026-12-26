Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290322;
	b=YA732mIUxT5l66ntBsZZEYpobz/n/43+doLX7F25k3h8c+s/kZiGtwBfPA5COaXWB9vD
	 8DKAWUi91cXwsRIfslk5VeUsR1Fi431ib5VCjUjjQiTtmyG9Zt6Et4DWDQaEXg9kgv2cG
	 Ry8jbWvHOz/qEwRWcQ8TdR71tGEhXJs11YBFkyG9YB1Hg+Ij6WWVY+6h7Okv++Xvg6Yvv
	 5GIS+No4FOvmicH5Zo1T5yIF2BFQnLtJqwNG9+JTnk1EIMXgNQ+8kmfnTDl5A5LQtpM29
	 ucW2TF7LAD46G8EHrC6NbE3IBTr/2305OgixPYDiyHRdThPzeXxaK5MXDeOixp6LBzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=WEFMLB/8xBby6ktzIjRtqekNGpkhgfCEV33tUHv1yKc=;
	b=VpivR0GiDLcUN2S05A73ca0MGE7+Kj2v14ySV4BotoEYGQM5LweRNEzCfKI9uSvFi3v3
	 XX/yDEIwI/8SUweVIVU8KByVJCHwwlqJJu9ZgUbIlXyuBFpviZ4ztRj8I9W0ktTyPnL1w
	 7adXkuDs9rt8sGfZtq5w8KbaRXFGg6AIT//YQHvTJUtv/Mgr9g+Sm7b0Jw7nqrtzcKcxR
	 zNTakR51lV3xP0fkdJ6LceTTcrYniF7YsBN3MOc3nu/t18HyeLpfUqBplMLATVyZRzOAl
	 fBk2dh8dvqC6njsk8TltYmHTILwPGEI8RqigF4t1CQUf4G9KsGwmBrwisg2P1vYeRtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b1fEejNf;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A29606A31A
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 13:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5A29606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b1fEejNf
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa67866a5so521957eec.2
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 05:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798290321; x=1798895121; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WEFMLB/8xBby6ktzIjRtqekNGpkhgfCEV33tUHv1yKc=;
        b=b1fEejNfmL0h3DlOUcrvCdgLpDF/s3q8RgGvEvOJ3Y6JxZUel0gS7UMHoFFFv6shZw
         UMBle6h9aWV1SAYE9gSVxi4FWruv9H3FlQHvWbSPL5i5oofC1KRYRFjFSMGKrKHbj9Sr
         5sly228uKohpI59QJwWBJ3j34fazshxfj4eFWI3hdhnfpVPxOJmMXh6NZvU7ppZwB3HW
         iswQscnSSWMj+quSkOI4RzJRRHY2nQvYRv768Tr2bBws0xsuILySYvi4V/DBC91+1aMz
         O+UL5s20GpH21iw/FHQO+V6KuPFq2a2RqJOftIzYaBY7NniypR0vZT47NNfE/VbUBoTy
         ahBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798290321; x=1798895121;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WEFMLB/8xBby6ktzIjRtqekNGpkhgfCEV33tUHv1yKc=;
        b=EQAdyAv2QCVx2AxWdwQSECDChmzRl3Mep6SqVU0R/dfLxm7R/KIfsZRahC+U4+33Vu
         weVcAadEjfdArfnsJeF5xBw+e6RXkD8FzuBdV8GABcp+8z3+xFIa978Y3aV2kQ/tPa2h
         ZoMEvITeTcQv5Hq+ozPcexvVUgZWq8A9Hz2p317d1GI5qoOYQpQ0YqRof0B9mJAq4DET
         lFkUtHYs+LXnP9NsuegvtmRyH5eLBazwTr02MoLI+QZsOrESwYy1Pe0WewFECsi1ITXW
         aTNPX3fpWp1dwh8/EcSIzjVtw58GRIOyuJrQHiCal7bJDLEjIYHeMYp8k2OR6fKK/4TX
         gevw==
X-Forwarded-Encrypted: i=1; AL+hErGhva7yl9hgbM4qfTCvhlMf0/ZBg/ewvir7MwvpChd5inyiAtEtPpV6xyv/ZTbMD0gTLRd7kjYdH6Etrbwb4Yk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpXoxjEFmMEnxZd2c6ZkAQ7WjoPl5k7uC4ZSOqv/cbpmQNsVWp
	V0xbG4XX8UG/pTSbqqkjZIavd+f72OjuvL96DMIygbEkE3zWyMmqFQyfO/bhhA==
X-Gm-Gg: AZFdTZd6p+dTOnD8FNP2y5VWfSn0VTmOPWozth17w/qaruLEhuLzP1X+0/ewOdG9I1R
	aP+6bkCx46ud+M1Sd7VDrs3Yr1VofIDmUTwRUhPWv46B6dVZkoKFxSXlm7uIyKNV44Y/1uoP1oN
	6r1lhkLtBrv4Yg+ctIL5xDnCYuxUbJs/pj2sxMDMFA80rGUL60aiafPjNdQK4icG4EvUXbyNJdV
	dJbGl0LJqDGHD/z8UDmg8UwfVBL3hHxyK1OMgQ3chfkmZzSkzPEYzeLmPZXzyoYGxeisnnosRy9
	IgUdOFKHTwYBtDOSkFSkWze4yZdeCeSque9ElEJK/AgJEXkH4BNik+S5hHELGsTMODKxnB+g1Tv
	Ea9NlTtlWJhASRU+J7rLOyned/6HXG/YyNDWacsKacmsvAu//3QeKBEeLdPLYLAtCpUN4OciYoT
	MOrkyaEgi9T3SPvRZqJ0qLqWkBZ0kgKkWx2EOMT7kzIbFAwb5bsE7yTQz0z7uhf+nFNf79NTi7B
	HTZsVuea6Srd3vww4qFsKmsmJk+e251sOQUuu8XR+HF2LIuOo+nQ7wxKuU5uX57s3vmFmhmid3i
	U4zmgJUa4r8iinRiCUTUjGYjT70SGb5Qe//hxLGAZqPb06yG7pYSsT0GKCYleie13KSTt99Y+x8
	OcNI=
X-Received: by 2002:a05:693c:a892:10b0:38d:1ff1:36b3 with SMTP id 5a478bee46e88-38d1ff1430cmr10074947eec.1.1798290320755;
        Sat, 26 Dec 2026 05:05:20 -0800 (PST)
Received: from [192.168.20.112] ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm33706606eec.23.2026.12.26.05.05.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:05:20 -0800 (PST)
From: Masaharu Noguchi <nogunix@gmail.com>
Date: Sat, 26 Dec 2026 22:05:02 +0900
Subject: [PATCH] lib/tests: extend KUnit test for bitops with rol/ror APIs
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-b4-bitops-rol-ror-v1-1-2fad76342eed@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MWwqDQAwF0K2E+21AUxlxtlL64SOjAXEkU0QQ9
 17oWcC5UdRNCyLdcD2tWN4RqakI0zrsi7LNiASpJTQigceWR/vmo7DnjT07q4TUv5Ik7VpUhMM
 12fU/35/n+QFLkEsvYwAAAA==
X-Change-ID: 20261226-b4-bitops-rol-ror-e26f93f2fe74
To: Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>
Cc: linux-kernel@vger.kernel.org, Yury Norov <ynorov@nvidia.com>, 
 kunit-dev@googlegroups.com, linux-kselftest@vger.kernel.org, 
 Masaharu Noguchi <nogunix@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798290318; l=10245;
 i=nogunix@gmail.com; s=20261202; h=from:subject:message-id;
 bh=3K3eDWCRnk0invf7K+AitdD4FZ81yxLZZBvIco0PViI=;
 b=Ueko/MMOD3TFdwvKtk7G0D0RBQhjkKzNHpfNOtzROXrdQ/cWgjDHFL/S3uLqSJDg2ALbGvb5z
 JBUe8X+oYPvAbQJwjwHME2TscTPo1WdTgQCrTPpeIo+N2VSSKXkkGnI
X-Developer-Key: i=nogunix@gmail.com; a=ed25519;
 pk=NgtNsZ+zeVmdqlocewi1nv2/pD3VYxk5S++pnPHKDf8=

Extend lib/tests/bitops_kunit.c with KUnit tests for the bit rotation
helpers rol8(), ror8(), rol16(), ror16(), rol32(), ror32(), rol64(),
and ror64() defined in include/linux/bitops.h.

These primitives have previously had shift-count undefined-behavior bugs,
fixed in commit d7e35dfa2531 ("bitops.h: correctly handle rol32 with 0
byte shift") and commit ef4d6f6b275c ("include/linux/bitops.h: sanitize
rotate primitives"), for shift == 0, shifts >= bit width, and integer
promotion of u16 with bit 15 set.  Add regression tests covering:

 - known rotation vectors across widths 8, 16, 32, and 64
 - boundary and wraparound shifts (0, bit width, width + 1, 0x80000000U,
   UINT_MAX), including masked-shift equivalence checks
 - bit-15 inputs on 16-bit rotations (including both shift == 0 and
   shift == 16)
 - single-bit sweeps and inverse/complement identities across runtime
   shift counts, with inputs, shift counts, and intermediate results
   hidden via OPTIMIZER_HIDE_VAR() to exercise runtime codegen and
   UBSAN_SHIFT instrumentation
 - compile-time constant shift counts with runtime inputs to exercise
   immediate-shift codegen

Also move <linux/limits.h> out of the CONFIG_BITREVERSE guard and
include <linux/array_size.h> and <linux/compiler.h> explicitly so the
test builds cleanly regardless of CONFIG_BITREVERSE.

Tested under ARCH=um with:
  ./tools/testing/kunit/kunit.py run \
    --kconfig_add CONFIG_BITREVERSE=y \
    --kconfig_add CONFIG_BITOPS_KUNIT=y \
    --kconfig_add CONFIG_UBSAN=y \
    --kconfig_add CONFIG_UBSAN_SHIFT=y 'bitops'

Sample KUnit output:

    [PASSED] test_rol_ror8
    [PASSED] test_rol_ror16
    [PASSED] test_rol_ror32
    [PASSED] test_rol_ror64
    ===================== [PASSED] bitops ======================
    Testing complete. Ran 49 tests: passed: 49

Also verified W=1 compilation of lib/tests/bitops_kunit.o with both
CONFIG_BITREVERSE=y and CONFIG_BITREVERSE=n, as well as 32-bit
ARCH=i386 builds with both GCC and Clang (LLVM=1), with no warnings.

Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>
---
Note: An LLM (Gemini) was used to help draft the initial test cases and
commit message; all changes were reviewed, verified, and signed off by
the submitter.
---
 lib/tests/bitops_kunit.c | 212 ++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 211 insertions(+), 1 deletion(-)

diff --git a/lib/tests/bitops_kunit.c b/lib/tests/bitops_kunit.c
index a414597e113f..08ad5e888c47 100644
--- a/lib/tests/bitops_kunit.c
+++ b/lib/tests/bitops_kunit.c
@@ -4,12 +4,14 @@
  * Copyright (C) 2026 Ryota Sakamoto <sakamo.ryota@gmail.com>
  */
 
+#include <linux/array_size.h>
 #include <linux/bitops.h>
 #ifdef CONFIG_BITREVERSE
 #include <linux/bitrev.h>
 #include <linux/build_bug.h>
-#include <linux/limits.h>
 #endif
+#include <linux/compiler.h>
+#include <linux/limits.h>
 #include <linux/module.h>
 #include <kunit/test.h>
 
@@ -578,6 +580,210 @@ static void test_bitrev_const(struct kunit *test)
 }
 #endif
 
+#define DEFINE_ROL_ROR_TEST(bits)					\
+static void test_rol_ror##bits(struct kunit *test)			\
+{									\
+	static const unsigned int extra_shifts[] = {			\
+		0x80000000U, UINT_MAX,					\
+	};								\
+	enum { width = bits, mask = width - 1 };			\
+	unsigned int i, s;						\
+									\
+	for (i = 0; i < ARRAY_SIZE(rol_ror##bits##_cases); i++) {	\
+		u##bits v = rol_ror##bits##_cases[i].val;		\
+		unsigned int sh = rol_ror##bits##_cases[i].shift;	\
+									\
+		OPTIMIZER_HIDE_VAR(v);					\
+		OPTIMIZER_HIDE_VAR(sh);					\
+		KUNIT_EXPECT_EQ(test, rol##bits(v, sh),			\
+				rol_ror##bits##_cases[i].rol);		\
+		KUNIT_EXPECT_EQ(test, ror##bits(v, sh),			\
+				rol_ror##bits##_cases[i].ror);		\
+	}								\
+									\
+	for (s = 0; s <= 2 * width; s++) {				\
+		u##bits one = 1;					\
+		unsigned int sh = s;					\
+									\
+		OPTIMIZER_HIDE_VAR(one);				\
+		OPTIMIZER_HIDE_VAR(sh);					\
+		KUNIT_EXPECT_EQ(test, rol##bits(one, sh),		\
+				(u##bits)BIT_ULL(s & mask));		\
+		KUNIT_EXPECT_EQ(test, ror##bits(one, sh),		\
+				(u##bits)BIT_ULL((-s) & mask));		\
+	}								\
+									\
+	for (i = 0; i < ARRAY_SIZE(rol_ror##bits##_vals); i++) {	\
+		for (s = 0; s <= 2 * width; s++) {			\
+			u##bits v = rol_ror##bits##_vals[i];		\
+			unsigned int sh = s;				\
+			unsigned int comp = width - (s & mask);		\
+			u##bits tmp;					\
+									\
+			OPTIMIZER_HIDE_VAR(v);				\
+			OPTIMIZER_HIDE_VAR(sh);				\
+			OPTIMIZER_HIDE_VAR(comp);			\
+			tmp = rol##bits(v, sh);				\
+			OPTIMIZER_HIDE_VAR(tmp);			\
+			KUNIT_EXPECT_EQ(test, ror##bits(tmp, sh),	\
+					rol_ror##bits##_vals[i]);	\
+			tmp = ror##bits(v, sh);				\
+			OPTIMIZER_HIDE_VAR(tmp);			\
+			KUNIT_EXPECT_EQ(test, rol##bits(tmp, sh),	\
+					rol_ror##bits##_vals[i]);	\
+			KUNIT_EXPECT_EQ(test, rol##bits(v, sh),		\
+					ror##bits(v, comp));		\
+		}							\
+		for (s = 0; s < ARRAY_SIZE(extra_shifts); s++) {	\
+			u##bits v = rol_ror##bits##_vals[i];		\
+			unsigned int sh = extra_shifts[s];		\
+			unsigned int masked = sh & mask;		\
+			u##bits tmp;					\
+									\
+			OPTIMIZER_HIDE_VAR(v);				\
+			OPTIMIZER_HIDE_VAR(sh);				\
+			OPTIMIZER_HIDE_VAR(masked);			\
+			tmp = rol##bits(v, sh);				\
+			KUNIT_EXPECT_EQ(test, tmp,			\
+					rol##bits(v, masked));		\
+			OPTIMIZER_HIDE_VAR(tmp);			\
+			KUNIT_EXPECT_EQ(test, ror##bits(tmp, sh),	\
+					rol_ror##bits##_vals[i]);	\
+			tmp = ror##bits(v, sh);				\
+			KUNIT_EXPECT_EQ(test, tmp,			\
+					ror##bits(v, masked));		\
+			OPTIMIZER_HIDE_VAR(tmp);			\
+			KUNIT_EXPECT_EQ(test, rol##bits(tmp, sh),	\
+					rol_ror##bits##_vals[i]);	\
+		}							\
+	}								\
+									\
+	/* Exercise immediate-shift codegen. */				\
+	{								\
+		const u##bits expected = (u##bits)(BIT_ULL(mask) | 2);	\
+		const u##bits rol1 = 5;					\
+		const u##bits ror1 = (u##bits)(BIT_ULL(mask - 1) | 1);	\
+		u##bits v = expected;					\
+									\
+		OPTIMIZER_HIDE_VAR(v);					\
+		KUNIT_EXPECT_EQ(test, rol##bits(v, 0), expected);	\
+		KUNIT_EXPECT_EQ(test, ror##bits(v, 0), expected);	\
+		KUNIT_EXPECT_EQ(test, rol##bits(v, width), expected);	\
+		KUNIT_EXPECT_EQ(test, ror##bits(v, width), expected);	\
+		KUNIT_EXPECT_EQ(test, rol##bits(v, 1), rol1);		\
+		KUNIT_EXPECT_EQ(test, ror##bits(v, 1), ror1);		\
+		KUNIT_EXPECT_EQ(test, rol##bits(v, mask), ror1);	\
+		KUNIT_EXPECT_EQ(test, ror##bits(v, mask), rol1);	\
+		KUNIT_EXPECT_EQ(test, rol##bits(v, width + 1), rol1);	\
+		KUNIT_EXPECT_EQ(test, ror##bits(v, width + 1), ror1);	\
+		KUNIT_EXPECT_EQ(test, rol##bits(v, UINT_MAX), ror1);	\
+		KUNIT_EXPECT_EQ(test, ror##bits(v, UINT_MAX), rol1);	\
+	}								\
+}
+
+static const struct {
+	u8 val;
+	unsigned int shift;
+	u8 rol;
+	u8 ror;
+} rol_ror8_cases[] = {
+	{ 0x12, 0, 0x12, 0x12 },
+	{ 0x12, 1, 0x24, 0x09 },
+	{ 0x12, 4, 0x21, 0x21 },
+	{ 0x81, 1, 0x03, 0xc0 },
+	{ 0x81, 8, 0x81, 0x81 },
+	{ 0x81, 9, 0x03, 0xc0 },
+	{ 0x81, 0x80000000U, 0x81, 0x81 },
+	{ 0x81, UINT_MAX, 0xc0, 0x03 },
+};
+
+static const u8 rol_ror8_vals[] = {
+	0x00, 0x01, 0x80, 0x81, 0x12, 0xa5, U8_MAX,
+};
+
+DEFINE_ROL_ROR_TEST(8)
+
+static const struct {
+	u16 val;
+	unsigned int shift;
+	u16 rol;
+	u16 ror;
+} rol_ror16_cases[] = {
+	{ 0x1234, 0, 0x1234, 0x1234 },
+	{ 0x1234, 4, 0x2341, 0x4123 },
+	{ 0x1234, 8, 0x3412, 0x3412 },
+	{ 0x8000, 0, 0x8000, 0x8000 },
+	{ 0x8001, 1, 0x0003, 0xc000 },
+	{ 0x8001, 16, 0x8001, 0x8001 },
+	{ 0x8001, 17, 0x0003, 0xc000 },
+	{ 0x8001, 0x80000000U, 0x8001, 0x8001 },
+	{ 0x8001, UINT_MAX, 0xc000, 0x0003 },
+};
+
+static const u16 rol_ror16_vals[] = {
+	0x0000, 0x0001, 0x8000, 0x8001, 0x1234, 0xa55a, U16_MAX,
+};
+
+DEFINE_ROL_ROR_TEST(16)
+
+static const struct {
+	u32 val;
+	unsigned int shift;
+	u32 rol;
+	u32 ror;
+} rol_ror32_cases[] = {
+	{ 0x12345678U, 0, 0x12345678U, 0x12345678U },
+	{ 0x12345678U, 4, 0x23456781U, 0x81234567U },
+	{ 0x12345678U, 16, 0x56781234U, 0x56781234U },
+	{ 0x80000001U, 1, 0x00000003U, 0xc0000000U },
+	{ 0x80000001U, 32, 0x80000001U, 0x80000001U },
+	{ 0x80000001U, 33, 0x00000003U, 0xc0000000U },
+	{ 0x80000001U, 0x80000000U, 0x80000001U, 0x80000001U },
+	{ 0x80000001U, UINT_MAX, 0xc0000000U, 0x00000003U },
+};
+
+static const u32 rol_ror32_vals[] = {
+	0x00000000U, 0x00000001U, 0x80000000U, 0x80000001U,
+	0x12345678U, 0xa55a5aa5U, U32_MAX,
+};
+
+DEFINE_ROL_ROR_TEST(32)
+
+static const struct {
+	u64 val;
+	unsigned int shift;
+	u64 rol;
+	u64 ror;
+} rol_ror64_cases[] = {
+	{ 0xf123456789abcdefULL, 0,
+	  0xf123456789abcdefULL, 0xf123456789abcdefULL },
+	{ 0xf123456789abcdefULL, 4,
+	  0x123456789abcdeffULL, 0xff123456789abcdeULL },
+	{ 0xf123456789abcdefULL, 32,
+	  0x89abcdeff1234567ULL, 0x89abcdeff1234567ULL },
+	{ 0x8000000000000001ULL, 1,
+	  0x0000000000000003ULL, 0xc000000000000000ULL },
+	{ 0xf123456789abcdefULL, 64,
+	  0xf123456789abcdefULL, 0xf123456789abcdefULL },
+	{ 0x8000000000000001ULL, 65,
+	  0x0000000000000003ULL, 0xc000000000000000ULL },
+	{ 0x8000000000000001ULL, 0x80000000U,
+	  0x8000000000000001ULL, 0x8000000000000001ULL },
+	{ 0x8000000000000001ULL, UINT_MAX,
+	  0xc000000000000000ULL, 0x0000000000000003ULL },
+};
+
+static const u64 rol_ror64_vals[] = {
+	0x0000000000000000ULL, 0x0000000000000001ULL,
+	0x8000000000000000ULL, 0x8000000000000001ULL,
+	0xf123456789abcdefULL, 0xa55a5aa55aa5a55aULL,
+	U64_MAX,
+};
+
+DEFINE_ROL_ROR_TEST(64)
+
+#undef DEFINE_ROL_ROR_TEST
+
 static struct kunit_case bitops_test_cases[] = {
 	KUNIT_CASE_PARAM(test_set_bit_clear_bit, bitops_gen_params),
 	KUNIT_CASE_PARAM(test_change_bit, bitops_gen_params),
@@ -600,6 +806,10 @@ static struct kunit_case bitops_test_cases[] = {
 	KUNIT_CASE(test_bitrev8x4),
 	KUNIT_CASE(test_bitrev_const),
 #endif
+	KUNIT_CASE(test_rol_ror8),
+	KUNIT_CASE(test_rol_ror16),
+	KUNIT_CASE(test_rol_ror32),
+	KUNIT_CASE(test_rol_ror64),
 	{},
 };
 

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261226-b4-bitops-rol-ror-e26f93f2fe74

Best regards,
-- 
Masaharu Noguchi <nogunix@gmail.com>

