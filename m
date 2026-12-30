Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639079;
	b=3WKg1z5GulpwceUbzPdJ7i9VI0pnRSMcTtxvGFwD+tr3f3PaLFqafOo0wRWmP9gRmI7m
	 Wd824mcBm6wW60yVoM3sisc5Xe8+8j4FoH2PLpJeZafiUWJktYkI8StddwPATgTCBNadc
	 cSMfQ65m0zXjNfEAAiHXmn+Ije9mq7hj/3qBGe7BcH7wt7PsLgzwCpgsoNV6twQr6gyd3
	 Cl+ZmvDswJ+ivDm48KwjGOPczjjh86+qOWpZ3pcmOzby2M3qRwmQZv/YORFj7s7lsOiAK
	 9m5uKnE/ZcDhkgYF5wSUbAgQWl2Nr3pg16fw7pwV6ncRHQjKb1Z58MJ478dac6cRMMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gtrkf7Rg2WfC53rDSBrl1gNdVOF5ryQPFz5XCkmW2ps=;
	b=pa8zYq+vx70N2Fdjf/Cclh7fFaA/My48hIkYeMDdYPFAKsd/EMs/ofjekIgbtNK1eM1R
	 gacESGDNFe7Vgk7xCEHORjW5hHYuUGL5iusRz631hnlClVLYkCFx8r+vsVhp1QlwBuh48
	 N7Iz9j7KtXmifGBSqcv2Mc16CqM6sq6U5oVbpa433swOWO99Z1HJa5w1dhFWzlPrc72CE
	 8UrWOPiuXlsaC69ELA75pYdB6zfZNnjz3ExEhg3xvisx0PqtDZWJ3s+XqXJydijtfpMBe
	 3h6geGW/MpekLW/0s59Pp9nQM41wo70sNdKSam2pftcNNlimCPSUVeJji4kh/AkdmPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1dwuX9F;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D00A606A68C
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 13:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D00A606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1dwuX9F
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-7215fde316dso3885337eaf.0
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 05:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639078; x=1799243878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gtrkf7Rg2WfC53rDSBrl1gNdVOF5ryQPFz5XCkmW2ps=;
        b=J1dwuX9FdkGbOvlmCVz8jKpaY5Vv09RMthm3GYF9GiO8qN0sWkDmUYgUTTNYvFLp84
         aVy2WUNF2YxXDO66/2C0Ur2UUZlTjtIjMCFo2sSY0a/j4rFndp0ebcizwGzAc8cwa+Hv
         xlV00RlyZlQ4gobjd3enOSypYsSXLgWlrZIjWgSXjdnhcHvh8lRFKf4KqlYkkVjOacua
         PDn+lQJcj9+RIKTuXxJPDttWJ5UhI6mEkrm+9MhgB/NB4H4EGoqU3sIj1kSp2sk0q0UB
         lsmmLYwpPIJUQ5NK++UK72Ijcs5QAiHvJWSKkOvt8HnfkrUgj0RtDZYStKcw/vmA4Za8
         gacw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639078; x=1799243878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gtrkf7Rg2WfC53rDSBrl1gNdVOF5ryQPFz5XCkmW2ps=;
        b=tOKY3y++4ICOHUGgeGaerriCgZd7z62pQPx5ABivwtSWm5iRdHRBoHU0RhgvGdaZwJ
         jrVyxBwpRXac3AvOfAsBuxWp5DUIzHwnS7gdWGuPUCr5JWl7OVCJjtrPji4oNTryt2kY
         91APiwt1k2ZwAiISCCxhY7l5/vUq4Bfk14VLQuWfcpMdjou0rtDj2WOJoHSbklRVK5v8
         yhaVGsLowMJL30/Ue7wybCRHVrM8N8VnHhytI60Yo0lP1GrhSPNglIzUpVgAC0p55htx
         gNWFzxTOvddfka2bQtshTaeXEexOe3JiCEqn/uBKN/nZwQiX9Ocno9kGIJ/DZ7EvCRAR
         3bzQ==
X-Forwarded-Encrypted: i=1; AL+hErHPYRI+vIRI9rpQjMuUbgxatG7Y+BktkuEfQJioKfmc7GED4+OYwuP+vk2xTUUEa4sr49TZ7SVYI8YIZmVD4n4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfZv7TK/f4TQjyIs4vaFfKOjb41rDzZoTPPbWvvcu4d6KOvmfc
	sRXZAdiS6R6LA7l49O5jyVOvWbKsXvKXD4GqzK6aGkv/OyWoVlEKk9uy
X-Gm-Gg: AZFdTZebaJgLEjnFOKIEXMhVmpa8pu69krspzqMluBwMV0uxvcduGT7vQUGRIKE1T97
	dgyKlRk19fUuzXGlHJR3L9Sj5XfORHOoNIT1xa6thdfqmTan0NClVLO3aIKIi4dd6juaYe4UV+i
	yeU8X9EcMY7bxELSfGZN4OVZJrkwZanIJxNdosZl4h9JAYI3UeiYYgQB7ibYoBuJb6rA9E7emXn
	AvM787HKuFSGK6HDTd53gkCkzovD751gYtRMXpTHSNxbCkWJnN6441Vy1GejYLfaDycbRV0U3Py
	1KeC7ufxghsn8Y5rcwSk4bKc5NOZvRiy31LuNO/NniJgJXTFJdG0XjTIulaTJKHwftHYPV7mXao
	GX7pyltLX7/Y6JNNhC7UUsLFEKw2FInLg5Jtyp5Oe8mtjsfU8I7g6GAQkgvHcnEjuQ+InTcHi//
	Ma/7YQfYDO8FENiTfXPixLbkmtPFrkGq9w+UgNlbjqf7pT45bQ2tegTht1Ps4MIlXOsepGyU1OJ
	4hEWjUMfndJDRVEwrvKWxDXeE2ipDwsf7jrcHUHY1yzYXSsuvtQoQP3uh4+Fh8/6UrVaZE4ik1n
	TitjpMSf00ALZk6fQDHZ5Zexu0q8CShcB0zg0rEAgHFMvNtST/8qHsI+f7o+6yU/Nt5ZbTHUbS4
	GrNnUtGS8TXrRdPgTdg==
X-Received: by 2002:a05:6820:3382:20b0:71a:fce6:c045 with SMTP id 006d021491bc7-73ac79bf5ebmr14429498eaf.68.1798639078188;
        Wed, 30 Dec 2026 05:57:58 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm26660576eaf.5.2026.12.30.05.57.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:57:56 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Willy Tarreau <w@1wt.eu>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Shuah Khan <shuah@kernel.org>,
	David Laight <david.laight.linux@gmail.com>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v2 3/5] tools/nolibc: fix strtol() endptr when there are no digits
Date: Wed, 30 Dec 2026 07:57:45 -0600
Message-ID: <20261230135747.406694-4-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230135747.406694-1-danishkhateeb03@gmail.com>
References: <20261230135747.406694-1-danishkhateeb03@gmail.com>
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
    An LLM was used to help with this patch.

 tools/include/nolibc/stdlib.h                | 8 ++++++--
 tools/testing/selftests/nolibc/nolibc-test.c | 2 ++
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/tools/include/nolibc/stdlib.h b/tools/include/nolibc/stdlib.h
index 1d5f2b000266..fda908249c7a 100644
--- a/tools/include/nolibc/stdlib.h
+++ b/tools/include/nolibc/stdlib.h
@@ -441,6 +441,7 @@ char *u64toa(uint64_t in)
 static __attribute__((unused))
 uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_limit, uintmax_t upper_limit)
 {
+	const char *start = nptr, *digits;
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
index fa605a84737c..6bbd042df432 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -2119,6 +2119,8 @@ int run_stdlib(int min, int max)
 		CASE_TEST(strtol_hex_prefix);       EXPECT_STRTOX(1, strtol, "0xFF", 16, 255, -1, 0); break;
 		CASE_TEST(strtol_trailer);          EXPECT_STRTOX(1, strtol, "35foo", 10, 35, 2, 0); break;
 		CASE_TEST(strtol_base1);            EXPECT_STRTOX(1, strtol, "0", 1, 0, 0, EINVAL); break;
+		CASE_TEST(strtol_no_digits);        EXPECT_STRTOX(is_nolibc || is_glibc, strtol, " -foo", 10, 0, 0, 0); break;
+		CASE_TEST(strtol_hex_no_digits);    EXPECT_STRTOX(1, strtol, "0xg", 16, 0, 1, 0); break;
 		CASE_TEST(strtol_overflow);         EXPECT_STRTOX(1, strtol, "0x8000000000000000", 16, LONG_MAX, -1, ERANGE); break;
 		CASE_TEST(strtol_underflow);        EXPECT_STRTOX(1, strtol, "-0x8000000000000001", 16, LONG_MIN, -1, ERANGE); break;
 		CASE_TEST(strtoul_negative);        EXPECT_STRTOX(1, strtoul, "-0x1", 16, ULONG_MAX, 4, 0); break;
-- 
2.56.1

