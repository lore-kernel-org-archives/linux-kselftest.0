Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004872;
	b=KyEZewtNue7Hf13ITGIEpRbTtU5p45Qao2PbXVUqQ5d4MNdOoJIKvF5hkMcqR+RJsgb8
	 tRA4EqfqUI3Vr8++dL0cysAo6wPgf01dLEFZUjDtXT0mFGSUsf1k8p0iK5TW5KDCExlOR
	 9iS61u0ICEZIllga/TbfCqQJLtasM7TURA/W3KThJw4hqB4/9W9EGPWwKMWlxlhGgl5NB
	 TZDT5nCN5yKEzeja/gs0mdK9Y/OReDQ7uwQNhtQJVzTJc9O+weyJoZXHXz+F+14DWd0yh
	 hnUhKbgTadpfohEYcXVkXZtAOLUOK1SGrDvdzDD/csk0QrJ+OpnWMTx2XZ+BVf5igqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mpRobgb8o8hgLnf99d2+f+FxyOqN47hO+oPBMcsuRPo=;
	b=DINo3aquRRa+Kg3uQL211P06Q//SNW3xL5yXedOyxgyYQemrXjbn+A7wnO5TKq4r/kz3
	 4J79V3/0zUfrzDt3c/Co6x1cgydEtsZyPVV6jnsX4XKztrXs4z/dd0g+ULnQkbsL4u4/n
	 7StLIfpyrcAIJQcZA7YP+vHkJkNf/SOf0PfRFaXrB//r32yWh4m9SXeQTvshH5c0g1orC
	 qbHOfrerwutK0w0b4iXbYi+lLwheAHLCTDrigIyHPq2iRqrVIKUEc7MUrXn75WYnb4y1z
	 2FWWnqqm1AW4c1ZbEjLWU1anc1FxXN7sK4boS/iZYPMXZQbL+5I8X5VWjnqwpMz45Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z/R5vF9N";
	arc=none smtp.remote-ip=74.125.229.133
Received: from mail-dl2-f5.google.com (mail-dl2-f5.google.com [74.125.229.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E8D606A333
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 05:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6E8D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z/R5vF9N
Received: by mail-dl2-f5.google.com with SMTP id a92af1059eb24-1bd2ee5d04eso684280c88.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 21:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004871; x=1798609671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mpRobgb8o8hgLnf99d2+f+FxyOqN47hO+oPBMcsuRPo=;
        b=z/R5vF9NQsL/6lWbbhYimAq9/8FhQefc3GW+rcvMTmAUzRpOnx9Mk3yqg6sDTUiha6
         hax7AtTHOFkrhue3ngmfr1O6pAPm8+dIlZXGdiuAcc2hcDNPkLqKpsa+OrfM+bemqqp3
         tp4qMsthXDIjWSJ2jMAMHJtnYLHG9cm4FIlr6rxfRKYCzg/eVqiQcBhArM+HIhLxOF7m
         yGEWr16ERmYzRD8tps3OL8GOCBJJtXUDxB8DHKtoyhWnoq0gt9dNHwicA73b5tn0dkiU
         fXZlmXvdyIYxZTVNytkb4gDkFjZv4gfVUprwuV8OY4EnWu76/X3v0DnD6vo/GNnRImsI
         CHyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004871; x=1798609671;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mpRobgb8o8hgLnf99d2+f+FxyOqN47hO+oPBMcsuRPo=;
        b=xtgnfS8d12j0g4pJx5Rf2EtSp2Caua0CHmRYQ+AOARVP72x9LD4beeotQUXv/NmK0f
         tyHAHJ1vefG6Jbi/hTPrwANnzvTrGgalVG0HQW3i2Qd2Kn0CHYlQ9K0hMcTWCHM4u5+j
         0WjH0GBHC0H0fsMBRNxg+aHSIMZU47AXRVv1ehvOITTgFN6cJGkcbWg14eWzBIHl3/ZK
         GpPrC7uZ7al2xzJ23JCkOyHdTt2ycL3ZCP8hNvpnv2zYJakCXD8FLWU1n8b2Xvby4EnR
         R1dAwgzIVHIzT+ZscA2TLWiOvb7ZS2ZloLgEid+/dkokXwjX7uPTcD4Pienp+LXpteh+
         7eGw==
X-Forwarded-Encrypted: i=1; AL+hErFNRpj5F9j1hUtW7Aqv54e28j3VU92UOHStv8f2/iPN0QJKF6JTYmwnk5ymImqdyL+CndVzgg3aU/dONRXzigY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhnVTbjSk45JB2vsGDASrP9QPSHtdWmt38gsuSS3hoslqU5LLI
	xxh5DRYSemoPvhefNh8N5Vw6DgQAB4/K6Z3IT1hxe/HOdged5ELAkHke
X-Gm-Gg: AZFdTZfkdD7+fnpqbiWS9HNDNmP3cdPd5GbeLJ2ynMRrTduM3EH0wn3vc6YX0WNAdmw
	QqDIrdJkgjx554dayALnFZsIe+QhebLCAnkj0MNcAjlPWCIrcVPfmBZNz33zUAD9LjJ/LMllGJU
	odCRd8El8+UCFAHVgXS/p4ntUnndsu6YhOmZxFvJBcvt4ZP+R+i7YWr05pCXKhYXcOZLorjj9KA
	RbGhXLeL5buwQd+vUcL2mc6CO6dGmq7KgTMDq2UV8SAoZyUtDb0rPziRZCu5/Y3bUpTr9lXj4RB
	UNwEUWJdQC1wNzCYpETxj5PDxJIYNweYFl8+r7gvbgealHVvTRp4zqQ4UUHXFSgkuBWkJpljb1K
	B6Kl9Ftfw03N12aMgwGT0SD30wzHUI4j7bxHzVSdlAb3PgWGyzgFdUQOEm5NWhVykop+hhl77ox
	Tr3OdiUlrqbE+Nw4w/y5QH+sbq6c/yeBLa0zW0mwKYBdiHmFPLWY0dKzU5EnN9VHlu3R3pGs2b3
	QaKAWbcHI8a7lQ9+ld6AZ6PIowN11rwmNX+e4JsD5Xkvhmq7DAqC87cCk54Xru/71xoDw5grM8B
	Kk323mF4a//AZT0tP/u1Qgp0ihfkOp41tnyORboGkCuN6PnvPyQ=
X-Received: by 2002:a05:701b:4518:10b0:1b7:7f4e:7fbd with SMTP id a92af1059eb24-1c9b8c29e89mr4326636c88.19.1798004870820;
        Tue, 22 Dec 2026 21:47:50 -0800 (PST)
Received: from [127.0.1.1] ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm38065383c88.14.2026.12.22.21.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:47:50 -0800 (PST)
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
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf v2 3/3] bpf: Take a char in bpf_strrchr()
Date: Wed, 23 Dec 2026 13:47:15 +0800
Message-ID: <20261223054712.3047320-4-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223054712.3047320-1-li.richking@gmail.com>
References: <20261223054712.3047320-1-li.richking@gmail.com>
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

bpf_strrchr() declares the character to look for as int, while its
siblings bpf_strchr(), bpf_strnchr() and bpf_strchrnul() declare it as
char. The kernel is built with -funsigned-char, so the byte read from
the string is zero-extended before the "sc == c" comparison. In BPF C
programs, where char is signed by default, a byte >= 0x80 is passed
sign-extended instead, and the two never compare equal.

For a string with 0xe9 at index 2 and 5, bpf_strchr(s, '\xe9') returns
2, but bpf_strrchr(s, '\xe9') gets c = 0xffffffe9 (-23) against
sc = 233 and returns -ENOENT instead of 5.

Take a char like the other string kfuncs so that both sides share the
same 1-byte BTF prototype. With the RV64 and LoongArch64 BPF JITs now
zero-extending unsigned 1-byte kfunc arguments as well, add a byte
>= 0x80 case to string_kfuncs_success.

Fixes: e91370550f1f ("bpf: Add kfuncs for read-only string operations")
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Changes in v2:
- Prepend RV64 and LoongArch64 BPF JIT unsigned 1-byte/2-byte kfunc
  zero-extension fixes (patches 1/3 and 2/3) so the new high-bit
  selftest passes across RV64 and LoongArch64 as well (Sashiko).
- Shorten test_strrchr_hi() to fit within 80 columns.
- Link to v1: https://lore.kernel.org/r/20261221065554.10647-1-li.richking@gmail.com

Tested in QEMU across x86_64, arm64, riscv64 and loongarch64:
  before: test_strrchr_hi  retval=-2 expected=5 FAIL
  after:  test_strrchr_hi  retval=5  expected=5 PASS

AI tooling assisted with finding this mismatch, writing the selftest
case and running the multi-architecture QEMU tests.

 kernel/bpf/helpers.c                                      | 2 +-
 tools/testing/selftests/bpf/progs/string_kfuncs_success.c | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index b35b37ca09f0..1ee410de90f8 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -4228,7 +4228,7 @@ __bpf_kfunc int bpf_strchrnul(const char *s__ign, char c)
  * * %-E2BIG  - @s__ign is too large
  * * %-ERANGE - @s__ign is outside of kernel address space
  */
-__bpf_kfunc int bpf_strrchr(const char *s__ign, int c)
+__bpf_kfunc int bpf_strrchr(const char *s__ign, char c)
 {
 	char sc;
 	int i, last = -ENOENT;
diff --git a/tools/testing/selftests/bpf/progs/string_kfuncs_success.c b/tools/testing/selftests/bpf/progs/string_kfuncs_success.c
index f65b1226a81a..e1a718df3229 100644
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
-- 
2.43.0
