Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097314;
	b=GEA1FW+GfBuhUNPI5i4rJWUi2mECWG3DYS/Vu3ZLGCkhSjaaESrlZzbebLqYfMaxKP9k
	 FjG/6dRfVDXWNLKezsOkzYUhObXUaRQpYF/qSIA4peZazs3D9M6uDsxU9uiDwG9+n/DlQ
	 rWyLNKYnOuW7gibwxyrmrcwQgcKDq6q8ztm4EdP+hPlcpRcQXSYPKZMWbwWWgaA7HNXje
	 o4/NyGNYa3DgVAF9vOE51o7uPiyaGgfc8siKMPGgg2bHB3hKWMtVd529Z8gDhStGvbhUa
	 YDkIfpoJIt/DcbDHQowg4snID+akLWTLaKJpH0jwBiH+6ZAh/8kV2/GQU7jrG70FqRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dXPb1ewZfYtZsJjM+LF9Nofdu3LncsqYyu/q0Znats4=;
	b=Xychi31KSWHI4POjl5MkgG9KoT5f4gGp9j1uaOrE4E9qe4PlmPkxbtVoMYegA21VZStG
	 1ySMYbyWFH9qkKklLyH3gtkxj6wK1DPShG5DkUluZUw89Qsl3bXlqLK1mJQmLrV4UyGxF
	 o8s8IQzB98By0jm0NUhxrnErGPkcBDxHwvIas7z6xHp3SvPz94jrEB3orq0sbF06EgCKp
	 cxlUYr7K5IK3kYxkaEyxbLiGqnr3yLK0vbvDosWugTF4YWzvfrVYfnYolUE75//IU4sIS
	 Z7ZCFRgOKdaGq4Zt1D+lSN2dAmMNJHt6zGiE/nunnR1F+4XOhNPZsMnqLa5yyph3qZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IB8TF/vc";
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEF1606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 07:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FEF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IB8TF/vc
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so1360017a12.1
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 23:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097313; x=1798702113; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dXPb1ewZfYtZsJjM+LF9Nofdu3LncsqYyu/q0Znats4=;
        b=IB8TF/vcbYRlo53qmpoDdEjLV713zrJu0vEr6TQMa9QTwprwzz5eHex/jung/YALd/
         Bve9DO/MUNvFVZRsj728JOCTOVEZJxPCtIAapqP8FIL78xRrpTru5oO4CN067RB30sN/
         h2TfzkcosaTII7zHS8BCC5ci/CB3gEn1jMHdNH9b4YwxIw//UWB7AfW1J/HMxkbH5YaD
         7w3dTMq8EFK9PUDxXg73QTm21OBWO+4vFLaS7lVi6zmlOmutq/bpjFEadwGR/SfhDiTQ
         2iq3V7p7Nh4+ViolaAQrUAVtXdu3H7k+C8fS2an2Gwc9MZPyEWhX4py92ZeTjmPFUGez
         HfYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097313; x=1798702113;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dXPb1ewZfYtZsJjM+LF9Nofdu3LncsqYyu/q0Znats4=;
        b=esfykEyDYkI5qxdOwrwN8imcEhPJCsBz6KMWO8UWx9fOWyRly8tGkXr/YnIcq8k2wV
         zs6fvYxq24C0HUwEQuSSQpaCof/X4NqLluXSdXK8/aPkCT6uXyNnABVG2eEuXWZCueoF
         PKcRmVMaBQIKuLeVuPreIWXWDCudSlqCoQ/lpS2CaEl2kdjoLjqEDTQrIi2tFmC1i7II
         veHNkZLYRNVpdqyVyqZAb4geilwJAwyBa2PXk1rSKRv3HLz6ux0kk/tXtHdQDTFNdtkC
         2izOEGWwC+f6Nc7qo/q8zHWzVc/JP0hJIv5SJAn7dmbng65rDLttiyRHy2E023oTNZNU
         qQUg==
X-Forwarded-Encrypted: i=1; AL+hErGei61tNq8uqx6Uu3SQkwSYDJD8LnQNkVma4ZPrQEwXctX9K6FLN6dSzsf2kl3LmbQTMnJCRxWd0Caiz9x5q6c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFq9fA7fdGPSqnHIRwomjMR76A6X6xxnH8D62NwOxznS2rlh9DP
	ion8aVx6eWDQN74jmaXv6rnMwUeysY6ToUQXQqo6z6XAZqaQ6yzrSJCt
X-Gm-Gg: AZFdTZceRvh3YjSe1qq96igiMjx17sAcy9+PT8s2MRf7vqJbnn51/88hvREzeJBGEyG
	Uc3YO5sLSn66uSSGTsGqSYHtyLBq6+rEjNqJ5gabfA4l5D0jCCZwsanPAEPB5/TYbW+VSyjmdrj
	ibfXUhPNC8XVPPPUiKgAzPAlL1sWCD7pU36eFmPO42iT2cS6VOdaK7UG91C3QJCZnE+N1e2FCSP
	rkAVu24k2gQz3dGUmb5RYzkFh/9yzGjWy7ffY9Ogyv9qZekN8+noPF6opXcy9Pfgr0kTIlYjCE7
	a3/0cmNk0V4+2YVC3Aiferx3Vro4uIAG7foafA2a9WMNEnhnMFnU0I/4zehZXos7r4j/QrC/wTa
	Q180h7QBCkN2+UQte/NRdUkHhWD13j/7z0lsPKhtw9gbfAkAp02DZMoQxbVHVFk/U1sGpMkcmBR
	ndCcKe5Ay82VZbfTGuQ00xv3OcsoxmzPWnKPRVDRU/KbP1Oz9iZ04G9KSKXC4iquYqrvrOaP07g
	KmsQCXVrN1x7IHJ8+EQ1ZOpFUadGrJScHJXxkMfdirlRQEBjXONfmbSslN9kVjzMgFVb7HXwb4F
	tNiV/Ikb9DkkSWZAK6xlIuo94NbGqwuDPqGjsxxfCJyGvQ2f90QLnD1igx4Z0VoS4P8owX1n5+/
	pF9iOEk7GBGpk
X-Received: by 2002:a05:6a21:8210:b0:42d:2b03:e7cc with SMTP id adf61e73a8af0-430df9cc4b4mr7199850637.57.1798097312864;
        Wed, 23 Dec 2026 23:28:32 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d142a3dsm12953103a12.12.2026.12.23.23.28.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:28:32 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Willy Tarreau <w@1wt.eu>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH 1/2] tools/nolibc: fix strtol() endptr when there are no digits
Date: Thu, 24 Dec 2026 12:58:25 +0530
Message-ID: <20261224072826.255416-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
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

If there is nothing to convert, strtol() has to set endptr to the start
of the string, but nolibc leaves it after any whitespace and sign. A
caller that compares the two to detect this gets it wrong.

A "0x" without a hex digit after it is also skipped completely, although
only the "0" is part of the number.

Fixes: 0cf24d36bb27 ("tools/nolibc: implement strtol() and friends")
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    Tested with nolibc-test under qemu-user on x86_64, i386, arm64, arm,
    ppc64, s390x, riscv32 and m68k with GCC, and on x86_64 and arm64 with
    clang. The new tests also pass with glibc.
    
    This applies cleanly together with Thomas' pending overflow fix:
    https://lore.kernel.org/all/20261219-nolibc-strtox-overflow-v1-1-14f1460799bd@weissschuh.net/
    
    An LLM was used to help with this patch.

 tools/include/nolibc/stdlib.h                | 8 ++++++--
 tools/testing/selftests/nolibc/nolibc-test.c | 3 +++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/tools/include/nolibc/stdlib.h b/tools/include/nolibc/stdlib.h
index cccb8922bde7..c9785ad9fe84 100644
--- a/tools/include/nolibc/stdlib.h
+++ b/tools/include/nolibc/stdlib.h
@@ -441,6 +441,7 @@ char *u64toa(uint64_t in)
 static __attribute__((unused))
 uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_limit, uintmax_t upper_limit)
 {
+	const char *start = nptr, *digits = nptr;
 	const char signed_ = lower_limit != 0;
 	unsigned char neg = 0, overflow = 0;
 	uintmax_t val = 0, limit, old_val;
@@ -467,16 +468,17 @@ uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_lim
 		limit = upper_limit;
 
 	if ((base == 0 || base == 16) &&
-	    (strncmp(nptr, "0x", 2) == 0 || strncmp(nptr, "0X", 2) == 0)) {
+	    (strncmp(nptr, "0x", 2) == 0 || strncmp(nptr, "0X", 2) == 0) &&
+	    isxdigit(nptr[2])) {
 		base = 16;
 		nptr += 2;
 	} else if (base == 0 && strncmp(nptr, "0", 1) == 0) {
 		base = 8;
-		nptr += 1;
 	} else if (base == 0) {
 		base = 10;
 	}
 
+	digits = nptr;
 	while (*nptr) {
 		c = *nptr;
 
@@ -506,6 +508,8 @@ uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_lim
 		SET_ERRNO(ERANGE);
 		val = limit;
 	}
+	if (nptr == digits)
+		nptr = start;
 	if (endptr)
 		*endptr = (char *)nptr;
 	return neg ? -val : val;
diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index a924d53260fd..da008684de3d 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -2115,6 +2115,9 @@ int run_stdlib(int min, int max)
 		CASE_TEST(strtol_hex_ff);           EXPECT_STRTOX(1, strtol, "ff", 16, 255, -1, 0); break;
 		CASE_TEST(strtol_hex_prefix);       EXPECT_STRTOX(1, strtol, "0xFF", 16, 255, -1, 0); break;
 		CASE_TEST(strtol_trailer);          EXPECT_STRTOX(1, strtol, "35foo", 10, 35, 2, 0); break;
+		CASE_TEST(strtol_no_digits);        EXPECT_STRTOX(1, strtol, " -foo", 10, 0, 0, 0); break;
+		CASE_TEST(strtol_hex_no_digits);    EXPECT_STRTOX(1, strtol, "0xg", 16, 0, 1, 0); break;
+		CASE_TEST(strtol_zero_auto);        EXPECT_STRTOX(1, strtol, "0", 0, 0, -1, 0); break;
 		CASE_TEST(strtol_overflow);         EXPECT_STRTOX(1, strtol, "0x8000000000000000", 16, LONG_MAX, -1, ERANGE); break;
 		CASE_TEST(strtol_underflow);        EXPECT_STRTOX(1, strtol, "-0x8000000000000001", 16, LONG_MIN, -1, ERANGE); break;
 		CASE_TEST(strtoul_negative);        EXPECT_STRTOX(1, strtoul, "-0x1", 16, ULONG_MAX, 4, 0); break;

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.98.0

