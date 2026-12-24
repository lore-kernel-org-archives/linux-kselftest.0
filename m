Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097317;
	b=R/u8RWC06Y//Fxt6ttkySPCzVgLljDTKe1jRvV21ze14CE9yxQYEVmDBchHuVO6oZ1mb
	 h8iSxaCnUIIyBOWiEbFb7ufuu1aBBd+8bojn9z9RN0qAgq3kX6SYvqSURsKgn3mTKgTmI
	 33MR5730tas3pZAlR+GTfYge3Ln758wNdZQ4FGJTG8rhwz4RsvwIctwfPVbeVIJjDwz75
	 DtxBUmXz7ou84gaqxpu0Z3YmgC0TJMzOVHdDl/k5T/Vgn6bYHdXuHDq6s+jnur26/LEEj
	 CM6AKA3MSkqxkjz6F+hJR5klizx2Jgcnw64G6qpJZ1hbxjvkMqsCff77e2e87aRyIkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gmOkwd1V+2mR5QieY37AHD0ssaNaiJW2ZaXxJY3D2Ao=;
	b=3rp5DxQCNckBAXqnH4RFuK0a+jlPRp8YAdArr6lRCu4flsDOS8EOJGL0gPR5+K2OtWA7
	 R6VkNQjAb34oyXcS0W2Lu+CJgbO060I8S9ZioG8vVsdEEepFAHnciiQ8QrOa/vu6PdsBR
	 Klizdjnlot4XwHUSkdv3Xv+Eh0Sc++DTjZAUEW3g6FJLnnQEfNOnDeW83JlDXG02P9vOI
	 M4LYW6nUCDNN37/yXemESl6G8ns52P2k0M2nbetty5l+gLE4lVOxJKiRjW1BXNOJIyCv9
	 CwNo49X3RdRwiZqiz39Y6J2AquQw7Yg9kn83+Blgv7ucUW31cAx05Qk5lkxc4g2aP6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xCdhZeN/";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A200606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 07:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A200606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xCdhZeN/
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso1233662a91.2
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 23:28:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097316; x=1798702116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gmOkwd1V+2mR5QieY37AHD0ssaNaiJW2ZaXxJY3D2Ao=;
        b=xCdhZeN/m6TsjL9Wwud4g3SyTpBkFeCXhwTLfBfp/LnmLOkcOcgsPRXJgp93GHMzxv
         BErul3laAukxK0Aus7+UI9WWfVBMFtXYkcTo/mtnejE7U7epj27a4C7gBsxTpFxHh9YM
         cjx8L7G9r5p/bSOqvHgKCX4yxBHprR3ncCExiGkatM/lLgBoq4bS9flhta2rHp/Jcnpt
         8GfqQl2szjrMqbJ6BK4JZY0K2kmNL8P3mKI1tiWzYVS9zf1LJyfYeeS+HHkxcB3UD9fE
         Dmv883hI3OwRHLmAj/6WtpvOtZPUYMNYKk+ZgNqwNSXH0xG395X38wdjj9vU4sVoyWmJ
         8vUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097316; x=1798702116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gmOkwd1V+2mR5QieY37AHD0ssaNaiJW2ZaXxJY3D2Ao=;
        b=oZQH0H9Vj0Qodd7hJgEkxIdJ+48UEuBSknj5Qw3OMfT9ns9U5o48i0XyJzWGMSgKpN
         Rgqi8X4a/dem0qED9YxQF5n0dNRVEDopBUIAI89a7Mz1fhFpm4S3U20DG9FQsOYGhyIy
         gyooLavtW9Q5EnbCO9HnfpEfyaLo+nD1PA1lgE6kPiS3/NPjjdbYr6y1qRtkSN63Tfou
         Hzg/ZYnrodbLcmL6Eo1xCufJ18yK01TSb9Hs3+zzIDJuvRqjCvCssQbfYT1G8Y9Xb0Bt
         0BYW/Tk0v3dtfNmz26+lQ+OVzZBSo9kEUcrGIQMTD4HAJZ2eEzC48fl7CmMDpf82TVAH
         Xx2Q==
X-Forwarded-Encrypted: i=1; AL+hErHu0jrb03HyVAryyCZKe/sf5888DKbCUa2pcNlrbEosH+jXmsw+CMyI4r3LhtmwKWd5AOX5zs0zz1yI46hQzw4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ2LwsTW5/hCaP/Q5uIfOWx71yKPpHn+WRXwgJ5MePOrVT8Kha
	F2yfYleSoBlB6c5ZXA7ujaPd0bcd9P7KAEh7XtthE3XdDVSo/kF74txc
X-Gm-Gg: AZFdTZf0Ii9jt4k2djcLQJDFcOupNI2iUDC/hDR8tTukok7v8c1DLCsCebPxI9GorD+
	JE7umo4gcBBZXuLuSim6EJ13U4DDtHEJ8nvSSCh1Jwc94GnWrLmH/enRhBHYHN4Xa+d2Z3Za9YU
	uztmadsyEQqWLvStGp9mDFzoriZM3AUYaxevq/s3Yk7AMqs5lmQcwSBNf4sHKSI7w11qlEkcqej
	bg1UF4+2NFXUv1QtBU6Gh7wUrNDPZJucsHWCb2cIXASUcu3LaCn3CyvdOQpQpAy2znkslAnNVAO
	5ZdHlfY0HeiPxljfxpycKBCNc84GKrFbqx45fokWh35A7A9+FQP084c2g7r2x1VZ5s1+PUzLdVI
	N3H93DRQS7d6uLSBZf1oDn7sxjVQ1cCrtrYIfhslCyYIb96VcfsW9RFnU23qdzC366Aj0JyX9zJ
	OP51B5QD6luhoSWxyFRwLckL9SKjlp1Dee+mHUAwnxSOmLu3LD66FKVJ+Bt630/XuSgMt5QGP00
	42BuOngR4ACFbj3r8flWPu+cbHggATQR/UDJr+18sS1Jag6NuD2T+Io5KaM7G47ZAeusCBvRXfy
	eqD37WDq/XB4ZcWMpCGE0XdB2aHmtNPe0rEJhC/k5ueGVAWZpBe9/kgROOzX6L7WeE9jz6qnCtK
	OKc9mO8wXS5C1
X-Received: by 2002:a17:90b:5806:b0:3ac:9e5e:d195 with SMTP id 98e67ed59e1d1-3bbbb7dc441mr6016774a91.61.1798097316388;
        Wed, 23 Dec 2026 23:28:36 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d142a3dsm12953103a12.12.2026.12.23.23.28.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:28:35 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Willy Tarreau <w@1wt.eu>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH 2/2] tools/nolibc: fix sscanf() when the input doesn't match
Date: Thu, 24 Dec 2026 12:58:26 +0530
Message-ID: <20261224072826.255416-2-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224072826.255416-1-danishkhateeb03@gmail.com>
References: <20261224072826.255416-1-danishkhateeb03@gmail.com>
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
    Tested in the same way as patch 1. I also compared 32 sscanf() calls
    with glibc, and the results are the same now.
    
    An LLM was used to help with this patch.

 tools/include/nolibc/stdio.h                 | 20 +++++++++++----
 tools/testing/selftests/nolibc/nolibc-test.c | 26 ++++++++++++++++++++
 2 files changed, 41 insertions(+), 5 deletions(-)

diff --git a/tools/include/nolibc/stdio.h b/tools/include/nolibc/stdio.h
index 00a95a267d90..d51eab9960c9 100644
--- a/tools/include/nolibc/stdio.h
+++ b/tools/include/nolibc/stdio.h
@@ -866,6 +866,9 @@ int vsscanf(const char *str, const char *format, va_list args)
 			lpref = 0;
 			format++;
 
+			while (isspace(*str))
+				str++;
+
 			if (*format == 'l') {
 				/* same as in printf() */
 				lpref = 1;
@@ -879,12 +882,14 @@ int vsscanf(const char *str, const char *format, va_list args)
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
@@ -894,6 +899,8 @@ int vsscanf(const char *str, const char *format, va_list args)
 			} else if (*format == 'u' || *format == 'x' || *format == 'X') {
 				base = *format == 'u' ? 10 : 16;
 				uval = strtoull(str, &endptr, base);
+				if (endptr == str)
+					break;
 				if (lpref == 0)
 					*va_arg(args, unsigned int *) = uval;
 				else if (lpref == 1)
@@ -901,7 +908,10 @@ int vsscanf(const char *str, const char *format, va_list args)
 				else if (lpref == 2)
 					*va_arg(args, unsigned long long *) = uval;
 			} else if (*format == 'p') {
-				*va_arg(args, void **) = (void *)strtoul(str, &endptr, 16);
+				uval = strtoul(str, &endptr, 16);
+				if (endptr == str)
+					break;
+				*va_arg(args, void **) = (void *)(uintptr_t)uval;
 			} else {
 				SET_ERRNO(EILSEQ);
 				goto done;
@@ -924,12 +934,12 @@ int vsscanf(const char *str, const char *format, va_list args)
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
index da008684de3d..90f402c0b9df 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -2243,10 +2243,36 @@ static int test_scanf(void)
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
+	if (sscanf("foo", "%d", &i) != 0)
+		return __LINE__;
+
+	if (i != 1)
+		return __LINE__;
+
+	if (sscanf("foo", "%u", &u) != 0)
+		return __LINE__;
+
+	if (sscanf("xyz", "%p", &p) != 0)
+		return __LINE__;
+
+	if (sscanf("123 foo", "%d %d", &i, &i) != 1)
+		return __LINE__;
+
+	if (i != 123)
+		return __LINE__;
+
 	/* test single placeholder */
 	if (sscanf("123", "%d", &i) != 1)
 		return __LINE__;
-- 
2.98.0

