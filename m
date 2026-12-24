Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109183;
	b=hmv9Q3A+PuNBSi8mu/a+3nigF1RaWSLHudg2+1rHyFqNFIHU02itlLaW4aTF9MB5t9zu
	 Yyne2/EhPhhsG0u4+wwNGu4Bzhz639MZ+Q2Li6XVR8+lqnKanmKjOCk7hhhJFu/v8piac
	 ceigsE/yZwMN8bPy4eL1afZF8uLdE5U5l7xUTGvLdpJWfPrspa/Sm00O9nT1THXosP6vl
	 nPPYAl5e7qxwPqgw8vHwIiENzkONPC91qIbwczu0klPnBjsE68ic4LeeaIUWqfp8Xe8vi
	 NATcmwFeWdEbR29byzAWf6g8JypcL3HLf5eZowlHZ+0DAo5ncyvGGOyTjWGab9n8z/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wT5QERhYxaAY/2h4Vm2HPuUmmZ39umobu5ucP7i4PUA=;
	b=JJ35ItmblwVE8uN+JGuBszI+461sMUNw3xclE2tNgLhFt86dmETkskZrfUYJ+cH+TE2l
	 ox+LBk0PEzBB2/cEx3c48HNG9IK/crh/5x5QDmh5yLZRIOMd4goX3yva8bh+FldmVjST4
	 P5im3SKleJWWKfVFNhpxrbD1RUd7SD/VVDtEQBSFgkABTpuPsW85X0jrYhUR2+U1LI7Q9
	 uk+UNTUEGSy2nPqMpzD+f90KNh78FcRsrxpBE7ETNIcBw+uTI01GRyr00tIz7nzmVPIae
	 fr94l8aQcTBojF39EP1gfVr+Dx1aPk7rH8axr1WYpFO6Q+W1Aac+Kx5SdsQxD0d7TgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mCd9YoNn;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92084606A31F
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 10:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92084606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mCd9YoNn
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38ada2def17so2149058eec.1
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 02:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798109182; x=1798713982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wT5QERhYxaAY/2h4Vm2HPuUmmZ39umobu5ucP7i4PUA=;
        b=mCd9YoNnqhQTI2R1sSqLxYPQJt3GIqDXXqAV2NKVDz4PBJcUo4l38/Dmg8uyCbeHO1
         xtcaWkIQKwyLmO8ZmP5Gv72rYTh3Z1rW5vM31cpeqfsa3OeLoCXDbWwpiselpoQ4xoSr
         cTRFtCBZjU6+sgl8+ROJcXinoYcmgQRSJFplDLA2AJvE0Bu4OPw9RZAYisMVHYxRgGB8
         rtWji/WaMU6A72qbtFVjoZsSBwAH+QJaQGX5th9ZX8Tq/YDhFyHHw+auK+UeDRqV7zsX
         gGkm3cwflUdb8feEAVnGGUuuchsWWqJDRlkiyO6mplEay3++OQil3qLK3fxRn+GCw96v
         pLlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798109182; x=1798713982;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wT5QERhYxaAY/2h4Vm2HPuUmmZ39umobu5ucP7i4PUA=;
        b=xboQk8Pf2eAsMOqhG038VeK3moP7BfwruYhQsamT540DvAKQfDP7Jcrz/9TLW/eC4j
         RZf6ZuuKVizi8P+artdzuOEDh1QxuafYslN1dxv6VICTEaZbxFaIj0v3JyeLiLFK0sP3
         BuoIM8DjZZoTZVLpgi+poLOEMN1DaFKENNcqFOdX8oDrkYAxBZpcNicBiCFzcfNOsL1a
         6Y9dLgyJ43/ImJ7g2sHo3GS+ueLkoJPPw9r94LDl7iDcCYIA11EfDx7spweQvwFagUZ/
         dtJ3PrL9N0xiwxcL+2h22KZe3nn+09UwZDK8XSQNPz1JnB20g5OAYETUSzBRuLCV/PHD
         rHvw==
X-Forwarded-Encrypted: i=1; AL+hErGPdgK/CKANmcS4aG7vUU7/kYbgIuIIhc58swNkleglSsC9UIgmQ96COR1r7HT3GQDgrRtnk2ovZ3utzMi7vN0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmwFvtM3xTN9Swd6Sr5PruSg68lhkMXz/u/bWjEruR/Ed7fld9
	CfZoldzguofyrXXtrfSzOzLw2JV8ikSnUj7oKTE3r7DBpk7eU2qrUJvy
X-Gm-Gg: AZFdTZdan3nNTa8wzWUQqiXW8NkBMHi4Wx5SEr/QE/NETE2+8jlwVMCR1Oyx/bqSN3i
	JFXKztcRTq0i5+a4ATpozy/q6dJvXyQ+EH4vlpseGmNrBePdnQD1W0Wkdpgf+D7gNKgq9Uk3YZM
	u6rpZgF7CV3pgzfyZmjCO6hh9NWyAGkSlWzQhnqIEviWkyRpqPHqj3QoJxNWC2ZdyNdX8ZqF5yw
	RxAad7YdAqJxq2J3r428MHTWf4DteRpuMiG2K2EMAoZvgH0LHll9EWfJE6nnjTc1uHhovZKk6tP
	srekO1z401vrscKR9vWt1y5w5zDKIp0/T6Kz5Ktnit3c3U0zdNQJ3khX0C+BVKLi+IgDqb81O1S
	RREx3Ycqkme+Fu5v0DI9Hemm7XThbXbjvIuYA9KwQF57/bgBSrN+UyaE6nBBfj8t3bWP/Ua0Wns
	O/SHWQVyovv5MbKc1szCAA7P/t2djCb+gjcMxevgsW/9d1kb17uRCE0Ve7g9MyrjLA4/gZLXQf2
	ZYO4NyLDmGUbBzl94mwDFzgXCfZJhobjbH5NwfHZSw5/QRYkAeFYP3Q5NbVR3b4zKZ7LKJqjamC
	sodOkAUh7idrXS+wE0hESpggisr65/6ODo0jO+qGMO5DFA==
X-Received: by 2002:a05:7300:d505:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38b27967c3dmr12273211eec.20.1798109181647;
        Thu, 24 Dec 2026 02:46:21 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm1460677eec.22.2026.12.24.02.46.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:46:21 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	Viktor Malik <vmalik@redhat.com>,
	Yuzuki Ishiyama <ishiyama@hpc.is.uec.ac.jp>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Alexei Starovoitov <alexei.starovoitov@gmail.com>
Subject: [PATCH bpf v3] bpf: Compare search characters as char in string kfuncs
Date: Thu, 24 Dec 2026 18:46:09 +0800
Message-ID: <20261224104612.3158986-1-li.richking@gmail.com>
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

Plain char can be signed in a BPF program and unsigned in the kernel.
When a program passes '\xe9' as -23, bpf_strrchr() compares that int
with the byte value 233 and returns -ENOENT instead of 5 for the last
occurrence in "ab\351cd\351".

The other three character searches take a plain char by value, so
they depend on how the argument is extended at the call site. Match
lib/string.c by taking an int in bpf_strnchr(), bpf_strchr(),
bpf_strchrnul(), and bpf_strrchr() and converting it to char when
comparing it with a string byte.

Add a regression test for the last occurrence of a high-bit byte.

Fixes: e91370550f1f ("bpf: Add kfuncs for read-only string operations")
Suggested-by: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Link: https://lore.kernel.org/r/DNRVTVJ1Y4WB.1ZPSVPHBDI7Y4@gmail.com
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Changes since v2:
- Drop both JIT patches and convert the int argument to char at the
  comparison in all four string search kfuncs (Alexei Starovoitov).
- Keep the high-bit selftest from v2 3/3.
- v2: https://lore.kernel.org/r/20261223054712.3047320-1-li.richking@gmail.com

Tested with test_progs -t string_kfuncs on x86_64 and arm64 (139/139
subtests pass).
OpenAI Codex helped apply the review feedback and run the tests.

 kernel/bpf/helpers.c                                 | 12 ++++++------
 .../selftests/bpf/progs/string_kfuncs_success.c      |  2 ++
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index b35b37ca09f0..c0efe1cf3e0d 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -4142,7 +4142,7 @@ __bpf_kfunc int bpf_strncasecmp(const char *s1__ign, const char *s2__ign, size_t
  * * %-E2BIG  - @s__ign is too large
  * * %-ERANGE - @s__ign is outside of kernel address space
  */
-__bpf_kfunc int bpf_strnchr(const char *s__ign, size_t count, char c)
+__bpf_kfunc int bpf_strnchr(const char *s__ign, size_t count, int c)
 {
 	char sc;
 	int i;
@@ -4153,7 +4153,7 @@ __bpf_kfunc int bpf_strnchr(const char *s__ign, size_t count, char c)
 	guard(pagefault)();
 	for (i = 0; i < count && i < XATTR_SIZE_MAX; i++) {
 		__get_kernel_nofault(&sc, s__ign, char, err_out);
-		if (sc == c)
+		if (sc == (char)c)
 			return i;
 		if (sc == '\0')
 			return -ENOENT;
@@ -4179,7 +4179,7 @@ __bpf_kfunc int bpf_strnchr(const char *s__ign, size_t count, char c)
  * * %-E2BIG  - @s__ign is too large
  * * %-ERANGE - @s__ign is outside of kernel address space
  */
-__bpf_kfunc int bpf_strchr(const char *s__ign, char c)
+__bpf_kfunc int bpf_strchr(const char *s__ign, int c)
 {
 	return bpf_strnchr(s__ign, XATTR_SIZE_MAX, c);
 }
@@ -4196,7 +4196,7 @@ __bpf_kfunc int bpf_strchr(const char *s__ign, char c)
  * * %-E2BIG  - @s__ign is too large
  * * %-ERANGE - @s__ign is outside of kernel address space
  */
-__bpf_kfunc int bpf_strchrnul(const char *s__ign, char c)
+__bpf_kfunc int bpf_strchrnul(const char *s__ign, int c)
 {
 	char sc;
 	int i;
@@ -4207,7 +4207,7 @@ __bpf_kfunc int bpf_strchrnul(const char *s__ign, char c)
 	guard(pagefault)();
 	for (i = 0; i < XATTR_SIZE_MAX; i++) {
 		__get_kernel_nofault(&sc, s__ign, char, err_out);
-		if (sc == '\0' || sc == c)
+		if (sc == '\0' || sc == (char)c)
 			return i;
 		s__ign++;
 	}
@@ -4239,7 +4239,7 @@ __bpf_kfunc int bpf_strrchr(const char *s__ign, int c)
 	guard(pagefault)();
 	for (i = 0; i < XATTR_SIZE_MAX; i++) {
 		__get_kernel_nofault(&sc, s__ign, char, err_out);
-		if (sc == c)
+		if (sc == (char)c)
 			last = i;
 		if (sc == '\0')
 			return last;
diff --git a/tools/testing/selftests/bpf/progs/string_kfuncs_success.c b/tools/testing/selftests/bpf/progs/string_kfuncs_success.c
index f65b1226a81a..53b97fdb1b1a 100644
--- a/tools/testing/selftests/bpf/progs/string_kfuncs_success.c
+++ b/tools/testing/selftests/bpf/progs/string_kfuncs_success.c
@@ -6,6 +6,7 @@
 #include "errno.h"
 
 char str[] = "hello world";
+char str_hi[] = "ab\351cd\351";
 
 #define __test(retval) SEC("syscall") __success __retval(retval)
 
@@ -34,6 +35,7 @@ __test(11) int test_strnchr_null(void *ctx) { return bpf_strnchr(str, 12, '\0');
 __test(-ENOENT) int test_strnchr_notfound(void *ctx) { return bpf_strnchr(str, 5, 'w'); }
 __test(9) int test_strrchr_found(void *ctx) { return bpf_strrchr(str, 'l'); }
 __test(11) int test_strrchr_null(void *ctx) { return bpf_strrchr(str, '\0'); }
+__test(5) int test_strrchr_hi(void *ctx) { return bpf_strrchr(str_hi, '\xe9'); }
 __test(-ENOENT) int test_strrchr_notfound(void *ctx) { return bpf_strrchr(str, 'x'); }
 __test(11) int test_strlen(void *ctx) { return bpf_strlen(str); }
 __test(11) int test_strnlen(void *ctx) { return bpf_strnlen(str, 12); }
