Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639077;
	b=qHeQb0RlMf+CvNu077dFD7BL4gkk91Aw6hlrVdXd0wb1XzXh4cYyn05g6m+RaVkzfjKf
	 CoD4GwhT6bP/2MJc6JxGURJqbqnWVW6tYpKNmvIraRSEcyGhsD+kjj0MvHM2fowGKLBmX
	 yKQiKOVC1oBGCY53HtFn7e4zWo+/FMT1yjc6uwpzON998z7A7evfILF+9XljAPM+7X9s5
	 nBk9Dwnp8oyqI55cQu6xni6EpzPo91FD/X22cN71LLBOihQZwTPyUF6Y1KUbiJxwZwgR5
	 77hofi70K+1c6kUjdeIhSfsP6B8qVvWYf5LsVVrv/657FNATDzJ05b/CodAvGBRyeUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GTvc/DXPdLw/iPAaAc+gPIcseBOHKUNHgF26ac2rs8I=;
	b=q9hW1vlKZapw79IOukGqUjj0YvzaUmIvMPYvZvfnycO5O7tIB//rkLBkcr3Dgk3l6S9J
	 dvXiRL/C+TqLMjRFikfno0layqfdrqFVJk5XaK0Hb9aKvdul87vJxB1Y9iqKz6VGzb7LX
	 UKVBsgC5TIivHzTKYHxS0A7AoqUheCT72Ess4X52lk1ojrTXSwE2uDvAKrxD7B91Mm1oX
	 u4djYjBHnOAdTRP+9zknQJ5uFumH4/fYnt2hLZT2tUv5TJ84lTUxZm1Nz/ENU8VN3mhva
	 RgjpcD2mbQbiG0Kawm3cOL3OPlh7ghjiMrn9a4y2Aodb6X6QouqSQTvYbBxw25QqoMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijP1siEN;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06908606A684
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 13:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06908606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijP1siEN
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-7321702c4f9so3995473eaf.1
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 05:57:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639076; x=1799243876; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GTvc/DXPdLw/iPAaAc+gPIcseBOHKUNHgF26ac2rs8I=;
        b=ijP1siENCZi1jy/93Rs1N/mPWcMfNFIQ0Yu2HoyLxlfeU+qa5K2B6+yXatW6AMmbRj
         scOxIQuRxTz9DwBnnXRdiMNAidCAU8xGBXwnodJAsjVG07JqV8mH4pqvq/Ngns9lH3qh
         Ag4pbh8Ai7HAmEMFe6todfIssVj7pHE6UzCOhkG+GRJSOrKb1FyiIw2GNb49fPepArIL
         c/OaGNXOotJqRCWkVYlCGmhjRad5jDbzfhzBR5BvA2jMpy7StoDqofW22kyHpjOovIZm
         Dpct9hDT72Nb9HsqeevZGI59vTGLd1zeeiEK/hKtUhIdBsVC1Ze35s8Y6mAaAQwCIQ03
         bolw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639076; x=1799243876;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GTvc/DXPdLw/iPAaAc+gPIcseBOHKUNHgF26ac2rs8I=;
        b=YC6MLUma2WLwDvXJBvIXJ2lEGjwqmB2JIs6VZ68uVVK8EY1l7PCwlNPw9CjVtVrPvl
         t+WUMVprPce1OvgXAXWJNCBzSH9xcnJ/K8ODmAk6lIPjs1CbtmIuaWQnNCEHZyOOicGN
         JrX3KrxRGrltRglscK9AFjUHKWHy8368pGOZft8ly3mWLLRsY/gkUH826qba2eaje/au
         Tg6kbBouLCJBuQH8hdB5wT/+mOWi8zWzgYNIlfmAdIyO1YQnE9JSuXJgHb4IrhsIK2Bh
         KHL5Cikskn97XO0fQmXyp07SeClT6dQD7rMQ2V1AJiOeNx1p2ON5cIkCIIROLJdpZzye
         IHQA==
X-Forwarded-Encrypted: i=1; AL+hErHqqiDnkHp+Zuy7gU1WahX0/3fn+Dw9fWTM2MM9jeCeZ9f/KaVp7rNkCVzQhfn8W2fpFkP0i1E2xMyflBxwHm4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeUf6BaD970es0tIZnQZLwpYz1NCGxlybSDZR/5ja9UqqGpzJg
	Xk6VkChg/P9+CUFxIEfkusNf5i54e80kyaK3qprbcv/yvu4bt4q1G7cm
X-Gm-Gg: AZFdTZcFzYe1eEgJYfGHaxpOGPaiojv/YjqQwhf7Y0BbjQCfL6OGcf+W1pUPuIsHim8
	fn32F45+55LxdJP6wxRgP/Vp/9wjbV6PmwamPp5YN05aqxoOHHu4ns5pJtIrIRLtr7CzVH8Kr9G
	bGGMzGr+JzR1fP71pjCdD9Y87dg9Izx/e8qfkivXXOUb4wfL28IEWvN5ETweFD6q4mqgV9MigJz
	UO/KErsGteli3oUef0J1Ygz5Pqt6yJbvPGQ8LC0bFsJlaO5adElnjEVQBA0H6gTryTJWphmmtcj
	bANirQmiwVvdYuw5rnp/t+v86pJ45QXpalAiIu1oLZzszwXd80vSgM+wrR4c1S6vIv68Ozri8X6
	hq3cXrEHXzvfbwX/ydKgXdftbc0XLmmmIhMzGtRl6Std0qTEmoyX++UMoyzhsTJmTOsFuRSMoBj
	OMdTtD/j+iwKLiZm7Mvlbe0Q3XywZXBwAeo5pLqmdPuVyGsP7DmUK8Bf2rugcU2TTgly63sS9+m
	GvKzQdsm0b6eiCLBEtycIewVp6Lh5Acoy06gJ0OVaYNflwdRSR2hGZz2BQc1dWSP1Wrf7EwtcWV
	LBEfPsBKK+StK2B4TCBM8JFad5k+YC5oaFhLkhnByRXLufj7d8wO3dwN8WW+u7xLAe07V8YVRtB
	kf3UBC2CbWyxoD6+aYg==
X-Received: by 2002:a05:6820:f034:b0:71f:b7e2:526e with SMTP id 006d021491bc7-73ac6583404mr16984191eaf.41.1798639076005;
        Wed, 30 Dec 2026 05:57:56 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm26660576eaf.5.2026.12.30.05.57.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:57:54 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Willy Tarreau <w@1wt.eu>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Shuah Khan <shuah@kernel.org>,
	David Laight <david.laight.linux@gmail.com>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v2 2/5] tools/nolibc: reject base 1 in strtol()
Date: Wed, 30 Dec 2026 07:57:44 -0600
Message-ID: <20261230135747.406694-3-danishkhateeb03@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Base 1 is invalid, but strtol() accepts it.

Also return directly if the base is invalid. endptr is then no longer
set, which matches glibc and makes the next fix simpler.

Suggested-by: Thomas Weißschuh <linux@weissschuh.net>
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    An LLM was used to help with this patch.

 tools/include/nolibc/stdlib.h                | 4 ++--
 tools/testing/selftests/nolibc/nolibc-test.c | 3 ++-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/tools/include/nolibc/stdlib.h b/tools/include/nolibc/stdlib.h
index cccb8922bde7..1d5f2b000266 100644
--- a/tools/include/nolibc/stdlib.h
+++ b/tools/include/nolibc/stdlib.h
@@ -446,9 +446,9 @@ uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_lim
 	uintmax_t val = 0, limit, old_val;
 	char c;
 
-	if (base < 0 || base > 36) {
+	if (base < 0 || base == 1 || base > 36) {
 		SET_ERRNO(EINVAL);
-		goto out;
+		return 0;
 	}
 
 	while (isspace(*nptr))
diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index f8f1c30bf5ff..fa605a84737c 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -658,7 +658,7 @@ enum strtox_func {
 static __attribute__((unused))
 int expect_strtox(int llen, enum strtox_func func, const char *input, int base, intmax_t expected, int expected_chars, int expected_errno)
 {
-	char *endptr;
+	char *endptr = (char *)input;
 	int actual_errno, actual_chars;
 	intmax_t r;
 
@@ -2118,6 +2118,7 @@ int run_stdlib(int min, int max)
 		CASE_TEST(strtol_hex_ff);           EXPECT_STRTOX(1, strtol, "ff", 16, 255, -1, 0); break;
 		CASE_TEST(strtol_hex_prefix);       EXPECT_STRTOX(1, strtol, "0xFF", 16, 255, -1, 0); break;
 		CASE_TEST(strtol_trailer);          EXPECT_STRTOX(1, strtol, "35foo", 10, 35, 2, 0); break;
+		CASE_TEST(strtol_base1);            EXPECT_STRTOX(1, strtol, "0", 1, 0, 0, EINVAL); break;
 		CASE_TEST(strtol_overflow);         EXPECT_STRTOX(1, strtol, "0x8000000000000000", 16, LONG_MAX, -1, ERANGE); break;
 		CASE_TEST(strtol_underflow);        EXPECT_STRTOX(1, strtol, "-0x8000000000000001", 16, LONG_MIN, -1, ERANGE); break;
 		CASE_TEST(strtoul_negative);        EXPECT_STRTOX(1, strtoul, "-0x1", 16, ULONG_MAX, 4, 0); break;
-- 
2.56.1

