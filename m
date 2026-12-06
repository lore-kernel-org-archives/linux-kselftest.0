Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524439;
	b=FOJH3cnisouONvD5pf2r76ZCd3WsW/LR03YM7CGvqpiic+mCZQl2bigbbyBV+yEehXB8
	 0CB5DfpaRZdpd9eNMZh98UkcDihmp55shd4fMGScN1/h2JQhQa4F8S8k+TyGbeG2iVSYS
	 ux4yvKiNvk8PJGOjEH60Vd9V+v4HIdKvoPkWO00UClX7oyqxE5YuwWTkzQEUn3izfbz3l
	 IXpgLiKhowb7pYWtmevGASfLj6CwpDsxbsRPD7HFQ8/KhVKgKX5Ms9cuF+ivjn4eSCQWY
	 xiXyr+2desFUUFa77x27vuUAGgjMOHtwTt/fDEicgrGh2bJVzEHlsehIukqG6hBpwzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NCE+/XWtTO8EVCV3fDXPza1033AruO0VXO7TjPRjWpA=;
	b=tqKRAhC2yyUay+OPEvT1F1GCIPW8nk2qyjIPJM/bX8Hp6K4yWMa7/V+fyydleTCCIMll
	 ig71oOgETNCaRpLVrGLSvLx+t0RBUJC9iQQRqWPnHKpPDMibTflBW83vdKY+LD3ErH24q
	 z8uyQswlRBIIodLJnEA2bA2SAj0OdppIkRSuKa2FbG7WjQLxwYJ7jbQXJZjZDo7JwMnYM
	 YVxHRb1d1/RssKofeUhb2Z4QK6eGdv3DjLH3w1vq9zslu8GqAPbIsIT2ZNYgGi87rvGrH
	 zR9f/gNL9H7D5aNRQa7f+N8YHQ8Kxfvj4v6VeGt5D+LFm0Y1IO4FvpmzKrrTTntuXgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KkjSealY;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3842B606A31F
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 02:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3842B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KkjSealY
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0b8a221acso3657305ad.2
        for <linux-kselftest@vger.kernel.org>; Sat, 05 Dec 2026 18:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796524438; x=1797129238; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NCE+/XWtTO8EVCV3fDXPza1033AruO0VXO7TjPRjWpA=;
        b=KkjSealYWDaoB2CoprvbssNpWTgiHapaaK3t2gjatUZl7ottAW9APA2Wku+IIID/Tp
         nzYqifhz3ScOZsbTwKXXSANsJ9jMkfjmctVi+Pf5sUdDHPaW9/M0/dL+HYTl6SJly2u9
         kmrd8ZGvH04qrDsN+ZcLiYMiQOKAjhl3maLgryPhmLQN5qBqb85CXz3CWloxZIVNMpmK
         J7pen7At6wMzICoi7LL+yxJv10qx8i1DddAc6fBfOmYNxPmqfdWZttDL8q9IFphGtbXr
         +BqtEFsAps33rECr2zlsznp4zdhTSEw2VuACHzV/p1gOQgJqSRJrttu7TvMwedLMybWG
         T81A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796524438; x=1797129238;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NCE+/XWtTO8EVCV3fDXPza1033AruO0VXO7TjPRjWpA=;
        b=JQGDCv41GSLe7ppu9KDwzKB0A6DhqDJYANDVE2noYqSHY11INiapftSaw8F582C7TC
         +mttU0uAbF68l6Fknlp28YqRGrWnaTKBxuQf6BDlNqWgCDdn6dcjHcg1rbGidekTQl/W
         syW94SQtJPl64SJaTeBjz4ahfWKBzl/gOTV8RA+SubI9PHhZVPw9SwrEZzFxl6ox1nEk
         uMbvJAwgt9aH6SfZqW1TUI5K/VPx//AMrL0lrDqpMxUAXDbImN/v7erIS3m+JC5LNKvZ
         aIh7JnQpLmWx5sVSIvFaRYcZ0wa3BtxVxAOVpXJTqYl9HG4MeQ018YjO1s88kakj092W
         k0mw==
X-Forwarded-Encrypted: i=1; AL+hErGu6QijmMDIQZqIjEi6eYoaH1K5mbWo+nBkxOjfTX/ozXHnMMwPXBvDye5inxGVt3wYlqObJWCzXrx6MLX+rH4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFV/DIDmOtD7g3mu5h0BuARnfbDt9o3h6l9wu16x/3isqxsuNK
	ipa5u14tigBTdjE+PoFFKhcrqU71gFzsM6j9l3sTvfZoGT2VgyhgrPYH
X-Gm-Gg: AZFdTZcQvMKHDgGngpvr4F/8v2jpIHSG9dSm282VtACsg9RSPKPDpraGwyOIsQFZnt0
	wmz42yy92jzLMZOmArvcfYbuKcSlitXkQOf16PntZQAvTNrH/O3nULy5J7EcJwjc37fE0uTRq8g
	hDeyLJsXgMpY06TEIomLIoFr3/THOIiwScP47EcNRtOmoVubSeqtyAP5SzPbKh1111/cepwTeUN
	vDBrVHx51AwJ1AxNVRbNZZqeQ2pGWwKp6L5GHjfb4Y3q8hdxrn/V0PlHsgs50d0z2l0Dyc8aaQN
	FcOOTqj9xQyWjmednN7W2jDWb2hjsNP7kwwMJY44IMeG6UJDUisYZhlSn/q5POOczbQAQtj47Gi
	RV05yZJK/MD7Wdhl9mYVQRw1VvkrNc8M2tlXlJm95Q7iTzEvM561bmugAr4fOSf14D4x45/wctT
	emCOO0TIXBGeIVlXzxv7KSM25q3dDePhcaDHDJqTtvKR8f3KrQjeBDMaBOiU66mlzS8xTR5OFDY
	uvMFSt6Eng2qyEupqQkx+7t/5Qo7qQJ4YnwAIq1ELj4pGzCo68+SQmmcIETLcN+Efvo6LfOV4Xw
	R91aWDqxja8cUuIpzAIQVOacRnoDibxuUdip
X-Received: by 2002:a17:90b:3912:b0:3b0:9a3e:bf8b with SMTP id 98e67ed59e1d1-3b6124291cbmr6395687a91.6.1796524438494;
        Sat, 05 Dec 2026 18:33:58 -0800 (PST)
Received: from [192.168.20.112] ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0f450923dsm285978b3a.51.2026.12.05.18.33.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:33:57 -0800 (PST)
From: Masaharu Noguchi <nogunix@gmail.com>
Date: Sun, 06 Dec 2026 11:33:51 +0900
Subject: [PATCH v2] lib/tests: extend KUnit test for bitops with bitrev
 APIs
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
Message-Id: <20261206-bitrev-kunit-v2-1-9d5f63c52774@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XMSw7CIBAA0KuQWYOBif3IynuYLqCdthMtNYBE0
 /Tuxu7dvsXbIFFkSmDFBpEKJ14DWIFSQD+7MJHiAawA1Fgb1JXynCMVdX8Fzko7V6FraGg9ghT
 wjDTy++hunRQwc8pr/Bx7MT/9ExWjjBpb3xisL4b0+Totjh+nfl2g2/f9C4/MFMGoAAAA
X-Change-ID: 20261205-bitrev-kunit-0aa52a7ed8b2
To: Andrew Morton <akpm@linux-foundation.org>, 
 Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>
Cc: Yury Norov <ynorov@nvidia.com>, kunit-dev@googlegroups.com, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Masaharu Noguchi <nogunix@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796524436; l=7951;
 i=nogunix@gmail.com; s=20261202; h=from:subject:message-id;
 bh=yvwRY22lHSsm3JQqH1OmwwcSvgcmjuScTfhSu8vtSBw=;
 b=OoSYR1fUzxI/x9LGJ9dK3EQUlxdRTDRci1VSVdg1RdL5ZYuWCqWS+tJmhWWvZKdneYtq23qup
 j94RTPXyPh5CzVsTPq60QT+gaCy5itS85SOtbOmIy4ksAHSCOZxhhrj
X-Developer-Key: i=nogunix@gmail.com; a=ed25519;
 pk=NgtNsZ+zeVmdqlocewi1nv2/pD3VYxk5S++pnPHKDf8=

Extend the bitops KUnit test suite (lib/tests/bitops_kunit.c) to cover
the bit reversal APIs in include/linux/bitrev.h, and have BITOPS_KUNIT
select BITREVERSE:

 - bitrev8() (exhaustive over all 256 u8 values plus involution check)
 - bitrev16(), bitrev32(), and bitrev8x4() (boundary patterns,
   involution checks, and single-bit / inverted single-bit sweeps)
 - compile-time constant evaluation via BUILD_BUG_ON() and runtime
   verification of constant expressions

Runtime tests use OPTIMIZER_HIDE_VAR() to ensure the runtime
architecture/generic table implementation is exercised rather than
folded into the compile-time constant path.

Tested under ARCH=um with:
  ./tools/testing/kunit/kunit.py run \
    --kconfig_add CONFIG_BITOPS_KUNIT=y 'bitops'

Sample KUnit output:

    [PASSED] test_bitrev8
    [PASSED] test_bitrev16
    [PASSED] test_bitrev32
    [PASSED] test_bitrev8x4
    [PASSED] test_bitrev_const
    ===================== [PASSED] bitops ======================
    Testing complete. Ran 39 tests: passed: 39

Also verified W=1 compilation of lib/tests/bitops_kunit.o with no
warnings.

Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>
---
Note: An LLM (Gemini) was used to help draft the initial test cases and
commit message; all changes were reviewed, verified, and signed off by 
the submitter.
---
Changes in v2:
- Merge the bitrev tests into lib/tests/bitops_kunit.c and have
  BITOPS_KUNIT select BITREVERSE instead of adding a separate
  bitrev_kunit.c module (suggested by Yury Norov).
- Link to v1: https://lore.kernel.org/r/20261205-bitrev-kunit-v1-1-f8b712691e04@gmail.com
---
 lib/Kconfig.debug        |   1 +
 lib/tests/bitops_kunit.c | 189 +++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 190 insertions(+)

diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 2d22638ec13a..d9888fb8852c 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2726,6 +2726,7 @@ config TEST_SYSCTL
 config BITOPS_KUNIT
 	tristate "KUnit test for bitops" if !KUNIT_ALL_TESTS
 	depends on KUNIT
+	select BITREVERSE
 	default KUNIT_ALL_TESTS
 	help
 	  This option enables the KUnit test for the bitops library
diff --git a/lib/tests/bitops_kunit.c b/lib/tests/bitops_kunit.c
index 7fd9d697f131..95cdbb1575da 100644
--- a/lib/tests/bitops_kunit.c
+++ b/lib/tests/bitops_kunit.c
@@ -5,6 +5,9 @@
  */
 
 #include <linux/bitops.h>
+#include <linux/bitrev.h>
+#include <linux/build_bug.h>
+#include <linux/limits.h>
 #include <linux/module.h>
 #include <kunit/test.h>
 
@@ -179,6 +182,187 @@ static void test_get_count_order_long(struct kunit *test)
 }
 #endif
 
+static u32 reference_bitrev(u32 val, unsigned int bits)
+{
+	u32 res = 0;
+	unsigned int i;
+
+	for (i = 0; i < bits; i++) {
+		res = (res << 1) | (val & 1U);
+		val >>= 1;
+	}
+
+	return res;
+}
+
+static void test_bitrev8(struct kunit *test)
+{
+	unsigned int i;
+
+	for (i = 0; i <= U8_MAX; i++) {
+		u8 val = i;
+		u8 rev;
+
+		OPTIMIZER_HIDE_VAR(val);
+		rev = bitrev8(val);
+		KUNIT_EXPECT_EQ(test, rev, (u8)reference_bitrev(i, 8));
+
+		OPTIMIZER_HIDE_VAR(rev);
+		KUNIT_EXPECT_EQ(test, bitrev8(rev), (u8)i);
+	}
+}
+
+static void test_bitrev16(struct kunit *test)
+{
+	static const struct {
+		u16 val;
+		u16 expected;
+	} cases[] = {
+		{ 0x0000, 0x0000 },
+		{ 0x0001, 0x8000 },
+		{ 0x8000, 0x0001 },
+		{ 0x00ff, 0xff00 },
+		{ 0xff00, 0x00ff },
+		{ 0x5555, 0xaaaa },
+		{ 0xaaaa, 0x5555 },
+		{ 0x0f0f, 0xf0f0 },
+		{ 0x1234, 0x2c48 },
+		{ U16_MAX, U16_MAX },
+	};
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		u16 val = cases[i].val;
+		u16 rev;
+
+		OPTIMIZER_HIDE_VAR(val);
+		rev = bitrev16(val);
+		KUNIT_EXPECT_EQ(test, rev, cases[i].expected);
+
+		OPTIMIZER_HIDE_VAR(rev);
+		KUNIT_EXPECT_EQ(test, bitrev16(rev), cases[i].val);
+	}
+
+	for (i = 0; i < 16; i++) {
+		u16 single = BIT(i);
+		u16 expected = BIT(15 - i);
+		u16 inverted = ~single;
+
+		OPTIMIZER_HIDE_VAR(single);
+		OPTIMIZER_HIDE_VAR(inverted);
+		KUNIT_EXPECT_EQ(test, bitrev16(single), expected);
+		KUNIT_EXPECT_EQ(test, bitrev16(inverted), (u16)~expected);
+	}
+}
+
+static void test_bitrev32(struct kunit *test)
+{
+	static const struct {
+		u32 val;
+		u32 expected;
+	} cases[] = {
+		{ 0x00000000U, 0x00000000U },
+		{ 0x00000001U, 0x80000000U },
+		{ 0x80000000U, 0x00000001U },
+		{ 0x0000ffffU, 0xffff0000U },
+		{ 0xffff0000U, 0x0000ffffU },
+		{ 0x55555555U, 0xaaaaaaaaU },
+		{ 0xaaaaaaaaU, 0x55555555U },
+		{ 0x12345678U, 0x1e6a2c48U },
+		{ U32_MAX, U32_MAX },
+	};
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		u32 val = cases[i].val;
+		u32 rev;
+
+		OPTIMIZER_HIDE_VAR(val);
+		rev = bitrev32(val);
+		KUNIT_EXPECT_EQ(test, rev, cases[i].expected);
+
+		OPTIMIZER_HIDE_VAR(rev);
+		KUNIT_EXPECT_EQ(test, bitrev32(rev), cases[i].val);
+	}
+
+	for (i = 0; i < 32; i++) {
+		u32 single = BIT(i);
+		u32 expected = BIT(31 - i);
+		u32 inverted = ~single;
+
+		OPTIMIZER_HIDE_VAR(single);
+		OPTIMIZER_HIDE_VAR(inverted);
+		KUNIT_EXPECT_EQ(test, bitrev32(single), expected);
+		KUNIT_EXPECT_EQ(test, bitrev32(inverted), ~expected);
+	}
+}
+
+static void test_bitrev8x4(struct kunit *test)
+{
+	static const struct {
+		u32 val;
+		u32 expected;
+	} cases[] = {
+		{ 0x00000000U, 0x00000000U },
+		{ 0x01020408U, 0x80402010U },
+		{ 0x80402010U, 0x01020408U },
+		{ 0x55555555U, 0xaaaaaaaaU },
+		{ 0xaaaaaaaaU, 0x55555555U },
+		{ 0x0f0f0f0fU, 0xf0f0f0f0U },
+		{ 0x12345678U, 0x482c6a1eU },
+		{ U32_MAX, U32_MAX },
+	};
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		u32 val = cases[i].val;
+		u32 rev;
+
+		OPTIMIZER_HIDE_VAR(val);
+		rev = bitrev8x4(val);
+		KUNIT_EXPECT_EQ(test, rev, cases[i].expected);
+
+		OPTIMIZER_HIDE_VAR(rev);
+		KUNIT_EXPECT_EQ(test, bitrev8x4(rev), cases[i].val);
+	}
+
+	for (i = 0; i < 32; i++) {
+		unsigned int byte_shift = (i / 8) * 8;
+		unsigned int bit_in_byte = i % 8;
+		u32 single = BIT(i);
+		u32 expected = BIT(byte_shift + (7 - bit_in_byte));
+
+		OPTIMIZER_HIDE_VAR(single);
+		KUNIT_EXPECT_EQ(test, bitrev8x4(single), expected);
+	}
+}
+
+static void test_bitrev_const(struct kunit *test)
+{
+	BUILD_BUG_ON(bitrev8(0x00) != 0x00);
+	BUILD_BUG_ON(bitrev8(0x01) != 0x80);
+	BUILD_BUG_ON(bitrev8(0xa5) != 0xa5);
+	BUILD_BUG_ON(bitrev8(0x12) != 0x48);
+	BUILD_BUG_ON(bitrev8(0xff) != 0xff);
+
+	BUILD_BUG_ON(bitrev16(0x0000) != 0x0000);
+	BUILD_BUG_ON(bitrev16(0x1234) != 0x2c48);
+	BUILD_BUG_ON(bitrev16(0xffff) != 0xffff);
+
+	BUILD_BUG_ON(bitrev32(0x00000000U) != 0x00000000U);
+	BUILD_BUG_ON(bitrev32(0x12345678U) != 0x1e6a2c48U);
+	BUILD_BUG_ON(bitrev32(0xffffffffU) != 0xffffffffU);
+
+	BUILD_BUG_ON(bitrev8x4(0x00000000U) != 0x00000000U);
+	BUILD_BUG_ON(bitrev8x4(0x12345678U) != 0x482c6a1eU);
+	BUILD_BUG_ON(bitrev8x4(0xffffffffU) != 0xffffffffU);
+
+	KUNIT_EXPECT_EQ(test, bitrev8(0x12), (u8)0x48);
+	KUNIT_EXPECT_EQ(test, bitrev16(0x1234), (u16)0x2c48);
+	KUNIT_EXPECT_EQ(test, bitrev32(0x12345678U), 0x1e6a2c48U);
+	KUNIT_EXPECT_EQ(test, bitrev8x4(0x12345678U), 0x482c6a1eU);
+}
+
 static struct kunit_case bitops_test_cases[] = {
 	KUNIT_CASE_PARAM(test_set_bit_clear_bit, bitops_gen_params),
 	KUNIT_CASE_PARAM(test_change_bit, bitops_gen_params),
@@ -188,6 +372,11 @@ static struct kunit_case bitops_test_cases[] = {
 #ifdef CONFIG_64BIT
 	KUNIT_CASE_PARAM(test_get_count_order_long, order_long_gen_params),
 #endif
+	KUNIT_CASE(test_bitrev8),
+	KUNIT_CASE(test_bitrev16),
+	KUNIT_CASE(test_bitrev32),
+	KUNIT_CASE(test_bitrev8x4),
+	KUNIT_CASE(test_bitrev_const),
 	{},
 };
 

---
base-commit: 0810bd27d7bbccb4f579f1fbb1afc98687c4c7c3
change-id: 20261205-bitrev-kunit-0aa52a7ed8b2

Best regards,
-- 
Masaharu Noguchi <nogunix@gmail.com>

