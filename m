Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171579;
	b=hBKP92Qqfz+mAHE9ClvumTP6EOPLPQVdUUN4GFe/YECBRcyMncqQ9LFYZei/3g8z8tHu
	 GMIWXMnH+njVA4W50xDKfr0TYGw5aSdigO08pdqlUdIqx/I8aO/4CbdlorKaXh/gy6RGh
	 rVLTSDsSLvERdTNK24RJXWjepC6BjyRKNDUNBPPaHAMW68ht7wfvGhdaQ78S9vH/o43e1
	 EfPu1O6cvrKXBuzriSuQAGpAATenq87RScanyVFyXeafq6j4AYjYBb2a+cnGYsllSL1kX
	 hXSKttV5nz0Oqy+Eo7+1bQ1dWO39ripy3J8DemVP1SFpG3/Ae1XVXaCTZa4v2vTsH6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=AKBbLnP9RemUyfmOpLi6XHC6HPnBz0oDUrLAdgV1iXs=;
	b=MB9j3CkKJ95WBwXHTaT6/d8RRl8feFjWn4YzI5+agHFGhJTLonGFTBgWnaj+6JXdfUoP
	 hgmy7C0tI4e0f2mvkjadG4WFW8Xo+JS3qhilAU7jZm4KaTeD7kns84U/Ak6lq5AmhETot
	 8/sgFWidf7nJsFF/UGhKbWJX41+9XzNV0O8JF5jKZa65DjXwjMCszPQmN0HbKe0zP7Afs
	 Qo2vzPWpbyzVUIT4R11vSWg1FfijQmG2SnyGp0Q0Y9f0b31g9+oeRL7A4Ip1I7pZkozP8
	 bRDavWHzBVs2uRRGhVTY8vdcdfrBFihd3BmwBzwVjlJjJCP5Zdnc2X8tWKD/fdmb61A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tweek.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L6auKzMb;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87ABE606A322
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 00:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87ABE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tweek.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L6auKzMb
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b0a13ae043so13393930a91.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 16:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796171579; x=1796776379; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AKBbLnP9RemUyfmOpLi6XHC6HPnBz0oDUrLAdgV1iXs=;
        b=L6auKzMbMm5s1t5Urc46updJpxaes/yRdXbKsC5dkUhWnb7Pe5vw+fsz4HLsRAz58Z
         YqnCqJLCbscmmSoYM7atvMDxMhRambJqV37ijElQWSdQ2DeT9o9jwlOlIe1PCVf2Fmty
         hkh5vefNclUr8zijxpMYP75yKog4hv7Kay+QpHhJaNAz6CzrISo4Er2jSZjjPlXv4vVZ
         q2ZD4xWNMUo5Y4Wp0iQaX2XaSveaFBUqpy6G+dMii3iCZoi876TGyehmR1h/y23pgG7n
         PMykyOhq7ucXj8FcZ51BhXZfrH2Y4S5KJsS44IcFLR8d8y5q/w4Ag5wElj9K4kCUkGGO
         xGZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796171579; x=1796776379;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AKBbLnP9RemUyfmOpLi6XHC6HPnBz0oDUrLAdgV1iXs=;
        b=E4jmzj0wFD9wt2DR1XD3BVqlHKIgONdeqGLNgTiyZtKB7KZDJY8JqXjvY8caaN0Ckw
         j2DxTFrC8yfZNBaZxKAHAkVo3IOyN4CbSXyd9f9ZRHyOi/7/Q6qBoQ9ALcXbRasa28SV
         fDgP7fTcW6VCMpe97ucdtGc0nPJ0A4E1g8U3wSo/1oqYVOJW3gR9YjIj9rq1BHb9U0PU
         ruxKVHmmaStkZV+kxsMYfNU4sC/ZS/T1fEpF4W/NBXgbjeE3D4rQw5OLgQ7RgPgZha72
         bwlULgHaL7V0dwtzspby1gT8pDHdVLxMfruXjApgvYIgsVr9Y19r2roJGV8CFkD7jjLz
         Sl8g==
X-Forwarded-Encrypted: i=1; AL+hErF3rQhPJElQyY3DbOJII2AFYxNvOyq2NuqAx070mymkpWjSAz1WcScsP14G5DR8iaQ+g2FMPuS9b3G+b9XXNT4=@vger.kernel.org
X-Gm-Message-State: APuU4Z96R3a6l3COpDvceFq7yKSF30whkqkRvmiS4gj8KQ8UH1a/GbUu
	9eP3YNYz491+dEHidIdr/AyxkRgYTSRM4CqqQF7p6K86pAuneoVC6fWjSWA64nmfFk9iQboD9Fn
	geQ==
X-Received: from pgjx20.prod.google.com ([2002:a63:fe54:0:b0:cd3:da0f:7741])
 (user=tweek job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:2701:b0:3aa:fdad:7d6e
 with SMTP id 98e67ed59e1d1-3b41c8d9224mr37679769a91.10.1796171578580; Tue, 01
 Dec 2026 16:32:58 -0800 (PST)
Date: Wed,  2 Dec 2026 11:32:34 +1100
In-Reply-To: <20261202003234.2630157-1-tweek@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202003234.2630157-1-tweek@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261202003234.2630157-3-tweek@google.com>
Subject: [PATCH bpf-next 2/2] selftests/bpf: Test missing strong typeless ksym
 in light skeleton
From: "=?UTF-8?q?Thi=C3=A9baud=20Weksteen?=" <tweek@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	Siddharth Nayyar <sidnayyar@google.com>
Cc: "=?UTF-8?q?Thi=C3=A9baud=20Weksteen?=" <tweek@google.com>, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Add a test_ksyms_strong_typeless light skeleton and a
ksyms_btf/strong_typeless_lskel subtest referencing a nonexistent strong
typeless ksym. Light skeleton generation succeeds at build time even
though the symbol does not exist on the build host, and loading the
generated skeleton fails with -ENOENT on the target kernel.

Signed-off-by: Thi=C3=A9baud Weksteen <tweek@google.com>
---
 tools/testing/selftests/bpf/Makefile.skel     |  3 ++-
 .../selftests/bpf/prog_tests/ksyms_btf.c      | 19 +++++++++++++++++++
 .../bpf/progs/test_ksyms_strong_typeless.c    | 16 ++++++++++++++++
 3 files changed, 37 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/bpf/progs/test_ksyms_strong_typ=
eless.c

diff --git a/tools/testing/selftests/bpf/Makefile.skel b/tools/testing/self=
tests/bpf/Makefile.skel
index 334342928d01..1c639b089c99 100644
--- a/tools/testing/selftests/bpf/Makefile.skel
+++ b/tools/testing/selftests/bpf/Makefile.skel
@@ -35,7 +35,8 @@ LSKELS :=3D fexit_sleep.c trace_printk.c trace_vprintk.c =
map_ptr_kern.c 	\
 	core_kern.c core_kern_overflow.c test_ringbuf.c			\
 	test_ringbuf_n.c test_ringbuf_map_key.c test_ringbuf_write.c    \
 	test_ringbuf_overwrite.c callx_rodata.c many_progs.c		\
-	struct_ops_vmlinux.c struct_ops_mod.c
+	struct_ops_vmlinux.c struct_ops_mod.c				\
+	test_ksyms_strong_typeless.c
=20
 LSKELS_SIGNED :=3D fentry_test.c fexit_test.c atomics.c
=20
diff --git a/tools/testing/selftests/bpf/prog_tests/ksyms_btf.c b/tools/tes=
ting/selftests/bpf/prog_tests/ksyms_btf.c
index 1d7a2f1e0731..1bc3089f10fc 100644
--- a/tools/testing/selftests/bpf/prog_tests/ksyms_btf.c
+++ b/tools/testing/selftests/bpf/prog_tests/ksyms_btf.c
@@ -9,6 +9,7 @@
 #include "test_ksyms_weak.skel.h"
 #include "test_ksyms_weak.lskel.h"
 #include "test_ksyms_btf_write_check.skel.h"
+#include "test_ksyms_strong_typeless.lskel.h"
=20
 static int duration;
=20
@@ -138,6 +139,21 @@ static void test_weak_syms_lskel(void)
 	test_ksyms_weak_lskel__destroy(skel);
 }
=20
+static void test_strong_typeless_lskel(void)
+{
+	struct test_ksyms_strong_typeless_lskel *skel;
+	int err;
+
+	skel =3D test_ksyms_strong_typeless_lskel__open();
+	if (!ASSERT_OK_PTR(skel, "test_ksyms_strong_typeless_lskel__open"))
+		return;
+
+	err =3D test_ksyms_strong_typeless_lskel__load(skel);
+	ASSERT_EQ(err, -ENOENT, "strong_missing_ksym_load");
+
+	test_ksyms_strong_typeless_lskel__destroy(skel);
+}
+
 static void test_write_check(bool test_handler1)
 {
 	struct test_ksyms_btf_write_check *skel;
@@ -183,6 +199,9 @@ void test_ksyms_btf(void)
 	if (test__start_subtest("weak_ksyms_lskel"))
 		test_weak_syms_lskel();
=20
+	if (test__start_subtest("strong_typeless_lskel"))
+		test_strong_typeless_lskel();
+
 	if (test__start_subtest("write_check1"))
 		test_write_check(true);
=20
diff --git a/tools/testing/selftests/bpf/progs/test_ksyms_strong_typeless.c=
 b/tools/testing/selftests/bpf/progs/test_ksyms_strong_typeless.c
new file mode 100644
index 000000000000..e7f20cd34f0d
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_ksyms_strong_typeless.c
@@ -0,0 +1,16 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026 Google */
+
+#include <linux/bpf.h>
+#include <bpf/bpf_helpers.h>
+
+/* Strong typeless ksym that does not exist in the kernel. */
+extern const void bpf_nonexistent_strong_ksym __ksym;
+
+SEC("raw_tp/sys_enter")
+int handler(const void *ctx)
+{
+	return (int)(__u64)&bpf_nonexistent_strong_ksym;
+}
+
+char _license[] SEC("license") =3D "GPL";
--=20
2.56.1.987.g2ec0ab4260-goog

