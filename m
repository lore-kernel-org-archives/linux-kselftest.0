Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639084;
	b=3h55+KDJ1O5F1Nx9rRxk6BIxqeZWhRVYj55JqeYsiqUSxawv/SM9g9ztwoxUEE6+Y1R4
	 M0qn6+GdJPmlsQ5lE/nyZR1yNrBzNLnI9E95jGsa3pcKLSsVuX7UHquA7NUtocLAfrADa
	 wXzeMhy1MZnslbhIgl46i+bvfjYyqqi9f7Dm7hEKwIw41yU8e0MbdBLCN1VAmNVRg9qyj
	 dxJkHdFeOBFSLivHgEGj8EoHGrMgeA1wioJ7VZc/PLlJHsiSTRh5DGVyX4r9Lek3eTtFX
	 4IcW81ORNmG7fgDzwBpPzIZqojrn+odcmbwxmhRHwgFb/DFjrMUIi/388W+91cl+gWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c41tLGeyWZgOci8fvSvNVwQ7YVcVc56Xp4ianRZo1dU=;
	b=eruHzev6wZTx1yLPOfWifMhENp0iJMF51LbadXngN8lYb9EUVwVs1CnPoaBdPE/lJzuX
	 IAUij7Us/K4kXMCWxGeyywFFTE2bfAyt4kObpuDT2o4UiQ++w47ik6Ep58cm6mj7gLgFA
	 deHebzjrQT4X1J+p4XpQZAowMc41QKYT7m5FmOIj9654rU7NCIVAO8oF1SP3+SqEV2ff9
	 3AukDS1YhQUgDSRuYYZc7zxQwy5CXH04OodgceAVKNcJiKu6xFsq6DuAY4dc/+wgkJj8Q
	 UBqwydgbksmymMx239opwCPJ1tLVQprjLDN4ep7RQc1j5cr/5WNGlDKBglPLsagWCOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D/5ZiS6E";
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670C7606A690
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 13:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 670C7606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D/5ZiS6E
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71dcdd1b8f7so3800596eaf.1
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 05:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639083; x=1799243883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c41tLGeyWZgOci8fvSvNVwQ7YVcVc56Xp4ianRZo1dU=;
        b=D/5ZiS6ELL9PolSCVdN/uBG0lvOVXi3At9zqWV7RDjudPcpSefb5ZnnbYY+EePYPY8
         4Sz5uQXxeZod9qD/j7zCUhThOwMPORv/tZwcCoZzMM9vXzW5BiWFTwZ6mBo3Jsr+w3Ij
         rJMfTpThiRfsjo0GdPFgjM6O6qsJ2FV5m8AqX2J2iLcSGiluyrcvme3KifwLAkvXHM3r
         Lns8XmVXGFhGe8jwLtA4vVIjL1cZZg7bSnRfXnJHsE8rxHMDAflA9LcrK8+9nsz0bHCN
         EU9ZnzuSMZFtt923bWsQp5xYxQNbo/+pGRNeyIf+rCOTdhlxj/hK3DBRqceENoGiXYW1
         qhoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639083; x=1799243883;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c41tLGeyWZgOci8fvSvNVwQ7YVcVc56Xp4ianRZo1dU=;
        b=qIatY4elOvFPx/7yld49bnUxucVsT3sFF4TBt145dPW1Uh8Rz6ZvJFy290LIDx3+WL
         JgI+Wde26E3Ve+EypO0FsxSuqEQCMgafv1eAFWSemqLzVqYD8lhvo4mlh4Bhf0+fWkOW
         5OOlJ5w3fc5WsHgH9YpIHj0V1vLOZiCdQ5UipjpwF1fuqNSQoqC5zWk+MRZyGg8NqruH
         EsLllCECnkQ047k4YLBU8B8156FniezVCWbE81eZP1NyyoYjsaX/iJQeQgadx/AE3NK2
         L5Pef2VJWFnS7Nu7UDl8Cy7StQG9xai8g6yJadko0tEFx8VexGkV6Mtg3QUoczZ3fqqn
         ke0w==
X-Forwarded-Encrypted: i=1; AL+hErHj2P6XbFVLo96I1Jeq4BQIOG9xgkb/QqhwH4p2L/sKv+nqSIMIwGhdVR48iiW3A3AEKAtWIxcwvLOrOoABcH8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXSFoUgSg/cb+Wd5v2H/VdYeadU3kM7anQWWPx5FyPV86CfHNq
	L51sTCD7ek9e4DOfbpv/H4gc0CnqRUwwQGM6bV6e5peQ8pvKPygbE/j5
X-Gm-Gg: AZFdTZcGxaYp1FES3yvfAPRdfwCCSD5D/y9B/voUJwWgXa9hYrmlsrBWWJQqTW3J2PE
	UzT+xWo4BesYX8L3Y5bLkNfSnBGCLP/236KsHmnEY3FfqtxJwrr+v3HALBN1t04Ht2NCDdnVHFK
	eVkP8WG+X+SYdNPwZ2fMyUeKyhpBivm3mWW80PfXlG8ojteESiYuGMmOAz6Qp1sUd98r+ERmlIb
	Wul/+GLRuKtylv5KVC+YBy/IsueHAKigzYVD+MKW9y+HrCnWBMH/S6z78Baolgh2LM44bMNOz1z
	tfmT1SGyKs5NKQ3Xi20gyxiXQHb7Tdo7WF1PwcnoNHXUIK00DzkRb4IFfeI0LQ3g3Of52EQWAAs
	NJeI9H50DiPaSIQoPWvtnnHLi0eoLzT62R86F0TRIENelXLFOiSACFeQ1lcz9hFDzmF3Jhh0OSH
	KsEcRLfo9Ba7j3QczDPN3XpSem7nISE+6cw0ODKTf8fd8Xb4XFKeJYPe3fhkJXHonUQZK4l1xoF
	mBkXvvGqWA3NMnzO4SsvAecNkjQqhC8lsZqcresrYQ8+aGhGNkSwiWz3D65FIC6esPULT9c+vA+
	uUqeYo6I38IjIBB5x4mMt7VF1hRk5Z/47H90IX7KssnZ7ezbYfg64FsdnNG0IRzFoEI2L/KUl7F
	I7KM7Mt6ulfhnNCKB8g==
X-Received: by 2002:a05:6820:1c8d:b0:745:f54b:f310 with SMTP id 006d021491bc7-745f54c08c1mr13424618eaf.4.1798639083388;
        Wed, 30 Dec 2026 05:58:03 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm26660576eaf.5.2026.12.30.05.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:58:02 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Willy Tarreau <w@1wt.eu>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Shuah Khan <shuah@kernel.org>,
	David Laight <david.laight.linux@gmail.com>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v2 5/5] tools/nolibc: fix sscanf() when the input doesn't match
Date: Wed, 30 Dec 2026 07:57:47 -0600
Message-ID: <20261230135747.406694-6-danishkhateeb03@gmail.com>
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

sscanf("foo", "%d", &i) returns 1 and sets i to 0, because nothing
checks whether strtoll() found a number. It should return 0 and leave i
alone. sscanf("foo", "bar") returns EOF instead of 0, but EOF is only
for input that ends before the first conversion.

Stop at the first conversion that finds no number, and only return EOF
at the end of the input.

Fixes: 22edf1f8d4dc ("tools/nolibc: add support for [v]sscanf()")
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    I also compared 450 sscanf() calls with glibc. The only difference left is
    "0x" without a hex digit after it, for %x and %p: glibc finds no number
    there, but nolibc reads the 0.
    
    An LLM was used to help with this patch.

 tools/include/nolibc/stdio.h                 | 18 +++++++++++++-----
 tools/testing/selftests/nolibc/nolibc-test.c | 14 ++++++++++++++
 2 files changed, 27 insertions(+), 5 deletions(-)

diff --git a/tools/include/nolibc/stdio.h b/tools/include/nolibc/stdio.h
index 2614f9cfc3df..9c81d6c93999 100644
--- a/tools/include/nolibc/stdio.h
+++ b/tools/include/nolibc/stdio.h
@@ -853,6 +853,7 @@ int vsscanf(const char *str, const char *format, va_list args)
 {
 	uintmax_t uval;
 	intmax_t ival;
+	void *pval;
 	int base;
 	char *endptr;
 	int matches;
@@ -882,12 +883,14 @@ int vsscanf(const char *str, const char *format, va_list args)
 			if (*format == '%') {
 				/* literal % */
 				if ('%' != *str)
-					goto done;
+					break;
 				str++;
 				format++;
 				continue;
 			} else if (*format == 'd') {
 				ival = strtoll(str, &endptr, 10);
+				if (endptr == str)
+					break;
 				if (lpref == 0)
 					*va_arg(args, int *) = ival;
 				else if (lpref == 1)
@@ -897,6 +900,8 @@ int vsscanf(const char *str, const char *format, va_list args)
 			} else if (*format == 'u' || *format == 'x' || *format == 'X') {
 				base = *format == 'u' ? 10 : 16;
 				uval = strtoull(str, &endptr, base);
+				if (endptr == str)
+					break;
 				if (lpref == 0)
 					*va_arg(args, unsigned int *) = uval;
 				else if (lpref == 1)
@@ -904,7 +909,10 @@ int vsscanf(const char *str, const char *format, va_list args)
 				else if (lpref == 2)
 					*va_arg(args, unsigned long long *) = uval;
 			} else if (*format == 'p') {
-				*va_arg(args, void **) = (void *)strtoul(str, &endptr, 16);
+				pval = (void *)strtoul(str, &endptr, 16);
+				if (endptr == str)
+					break;
+				*va_arg(args, void **) = pval;
 			} else {
 				SET_ERRNO(EILSEQ);
 				goto done;
@@ -927,12 +935,12 @@ int vsscanf(const char *str, const char *format, va_list args)
 			format++;
 			str++;
 		} else {
-			if (!matches)
-				matches = EOF;
-			goto done;
+			break;
 		}
 	}
 
+	if (!matches && !*str)
+		matches = EOF;
 done:
 	return matches;
 }
diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index 0a7a717f13b4..c3b766484306 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -2246,10 +2246,24 @@ static int test_scanf(void)
 	if (sscanf("", "foo") != EOF)
 		return __LINE__;
 
+	if (sscanf(" ", "%d", &i) != EOF)
+		return __LINE__;
+
 	/* test simple literal without placeholder */
 	if (sscanf("foo", "foo") != 0)
 		return __LINE__;
 
+	/* test mismatches */
+	if (sscanf("foo", "bar") != 0)
+		return __LINE__;
+
+	i = 1;
+	if (sscanf("foo", "%d", &i) != 0 || i != 1)
+		return __LINE__;
+
+	if (sscanf("123 foo", "%d %u", &i, &u) != 1)
+		return __LINE__;
+
 	/* test single placeholder */
 	if (sscanf("123", "%d", &i) != 1)
 		return __LINE__;
-- 
2.56.1

