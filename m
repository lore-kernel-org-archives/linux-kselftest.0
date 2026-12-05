Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505593;
	b=yeqNJw126RBI5BkZQzejhSMwMki5K1kdFRGScCUJj8p1XYsJ2utj+FR+VL8Qcg98Nig4
	 jtRg3e9oxJRELChYyg3ubPyFWIbD3gqW5MrZmHLIDW+8UkbE4PwgjM6wiZlZH3guzSQhf
	 bolqjG0yW/CkOtP9kYpcv7XqRr3wFhxPfSrwT+oiIzUhope+fbQ04WkX3AgKQdWHJBHVB
	 2lV0Cy6PowBKcD39If/ytHJWOwwFR8CyV0bQeoxAZwRXZyRyuIroDKNai1v3gzFvIkGVB
	 S/22pTt0AyHyWDxIna3WUol/EnaiC6eltWaUznR8HRs/EFqoGawg0QM8RiOHOzDc4Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eM96gF+NC7bBf1Cet0P9KkaL0/SW8L8kvxTZr0Tosjg=;
	b=ZPw8fOP4Uc548oYbEqDtJKFnxBF/h5taseo72jxfErlMWbKKGnrQFIK4e20TvK0I+arB
	 5PIaA+NytoAu6gUXjr1x5GokRQ6k8lcV5WwEPrKdBl7B+mvnFz0krs36hUIyjc5sL2kmq
	 M4SMS57EcQkqI0zwnt3H91La1jCBbkMO1Pihw/VLgff1TndveqiE+zSbD072IPCnm/C4G
	 VBps2mMIKYFDC/vGZSU1iKQgnpQtDcPtOBj16vmELRCi65fr/L/nZ4ezuruq8DEkaXOrn
	 +DIzeAkhFWShC54j9H43FU3eB7e96u7oVybQWZZSmbXoAYh/RICY9wXiC0CIsBOWFLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R54aLmyl;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1350606A334
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 21:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1350606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R54aLmyl
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1680099f8f.1
        for <linux-kselftest@vger.kernel.org>; Sat, 05 Dec 2026 13:19:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796505591; x=1797110391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eM96gF+NC7bBf1Cet0P9KkaL0/SW8L8kvxTZr0Tosjg=;
        b=R54aLmyl2yIcRduEgN6MWO0mxeK4ruNw0DoqJks1UpiN8BHmENW9hOf3eXcVDecVFC
         PXvquQ23jbxXRN91N7QbBGjZ3swHYoytFBu2M5dFaf4LYRfhreW/CS6m4x2/tU8FUP9Y
         x0P2IJ53l0ma5sIDEaMGKNYQEGhlhUMa5tJHY44QYtC6YtVmiHchoDn5+sIUZ5vl1nQc
         L2F6sMkqOvEff8kSwS1eWR3mvAd8z1nFc5FWSkDGLTYJ69R6VNYHLUFX8lU0gvOWDggr
         gsnEFzjEnBAX2cwcG/3ji7hUypO/8bAxOME5pNl/CRBPs8IRCrJLC6cbng/Zr9CIZd/H
         8l5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505591; x=1797110391;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eM96gF+NC7bBf1Cet0P9KkaL0/SW8L8kvxTZr0Tosjg=;
        b=cmspqCqIlcfHtzg9clbTeY9BG1xfw/C6DaNpSZ/pUl4eclEyLM0ZEKWDTUtheGAKaP
         RDiKXwQTEk8YE/GjsMt984ySxMMTOUmN8Fp3e84Rn+8QzxEhH80Af94EPoREIuvlOXHG
         MnXXcJgKccF8g6HAPOW4g394fTGnH+RGtvidEYcrjpacNVwPD/KO6yaFErcYQQSqY379
         T3CMIpGgHhE0F7WTT8XgU2giCdymBACZTbPtcIOWYz6q3zE70FTjOd91hPOiuJBznFZa
         3mHwm4cOTEYlIMQx/7RDVBOJNRVd51kem773skJH0e7Nm+tsvtRQZuu0czei99cq98Cl
         Xrkg==
X-Forwarded-Encrypted: i=1; AL+hErGVGKnAbo98ZYfdjd99j6f1tH/sVJ89YVeBsRg0pWTFtfJBCnzBjCZh4J5FUqS1LyWaBXa9+fJd+4RbMz5CJKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFO5uZIgQrJQMJbn3ceAvGq1xHcgUrYgLPq1p+bEMMji+qKowhs
	DXOXuB2jwxhh7YayU8N95t8aMHi9Hpi5HgH6e/vQqnlHxGSRSt7wyUuY
X-Gm-Gg: AZFdTZffSPnClgs2XTSixa3wu+S8pNXtNLtQfP0YFqauRGp3/NN6ayKFKG+ZtBsdmsO
	7Cyh8S4G4OR3Ycw++rStKBDqo9c7ZhqCHwRBOBhJXaBTdB8si7dBXSnUnIuv3hfWBu0Talaethy
	Ix1jCxrMNAz/tbc13db9fo6KdYlaaynQ6qhTw1zl/Bg5RJhJrLvtU0278v3EPKTjDSz9+Ec/StQ
	5k3uy0dPlPTPXGSva7h8CYJ7Fy5UhYt4lAJ5qGDbJzaB3+t0yOdlKGbZdXWrhjtmX9UxBHoYF7B
	N0kRHG8/pQrk89Lhp6PfDFlgYf1RQxF+aOzN5z/ArEkWZBBBP8Q9wxZP7kml7Yg1IBx0011WIue
	8N3Xt6+Q7+VF2e+TeDNJQB9u9Ha/JBqYWGAo+elajLhE3f1dNp2vso5SQHn83umo8TgGKX+94tn
	G+0KXHeLFUMcrG+izeGg0vNJzhjj/CD/Ot36x4DhtrNFZXpbWKKfiq/oph/YOgCx3qooECxnu9b
	u70mq6xI+hn3ICU4e2EMEb9pNLV50KXQ963KeR3UHnIAVQTiJeo6V4ML9QtkW3Efub1SxxqPvtX
	v7N2VO4vGumhpdLVItZdF7eKdQqa1lResEHh9P/Vw2iEsjW3QdwPXnfp4nf56j8e4qGBFQ==
X-Received: by 2002:a05:6000:1864:b0:4d6:2a4e:17a0 with SMTP id ffacd0b85a97d-4d62a4e17c0mr3133486f8f.40.1796505591171;
        Sat, 05 Dec 2026 13:19:51 -0800 (PST)
Received: from 164-37-236-41.. ([164.37.236.41])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c9bsm13423061f8f.3.2026.12.05.13.19.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:19:50 -0800 (PST)
From: =?UTF-8?q?Mehmet=20R=C4=B1fat=20=C3=96zkal?= <mehmetozkal12@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf 2/2] selftests/bpf: Test elf_resolve_syms_offsets() without .symtab
Date: Sun,  6 Dec 2026 00:19:39 +0300
Message-ID: <20261205211943.859833-3-mehmetozkal12@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205211943.859833-1-mehmetozkal12@gmail.com>
References: <20261205211943.859833-1-mehmetozkal12@gmail.com>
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

Build liburandom_read_stripped.so, a copy of liburandom_read.so without
.symtab, and add a uprobe_multi_test subtest that resolves two of its
functions with elf_resolve_syms_offsets(). Without the previous patch the
call fails with -ENOENT.

Written with the help of Claude Code, an AI coding assistant, and
reviewed by the author.

Signed-off-by: Mehmet Rıfat Özkal <mehmetozkal12@gmail.com>
---
 tools/testing/selftests/bpf/Makefile          | 12 +++++++--
 .../bpf/prog_tests/uprobe_multi_test.c        | 25 +++++++++++++++++++
 2 files changed, 35 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/bpf/Makefile b/tools/testing/selftests/bpf/Makefile
index c99e0f623..9188065af 100644
--- a/tools/testing/selftests/bpf/Makefile
+++ b/tools/testing/selftests/bpf/Makefile
@@ -61,7 +61,8 @@ TEST_GEN_PROGS_EXTENDED = \
 	xdp_synproxy \
 	xskxceiver
 
-TEST_GEN_FILES += $(TEST_KMODS) liburandom_read.so urandom_read sign-file uprobe_multi
+TEST_GEN_FILES += $(TEST_KMODS) liburandom_read.so liburandom_read_stripped.so \
+		  urandom_read sign-file uprobe_multi
 
 ifneq ($(V),1)
 submake_extras := feature_display=0
@@ -194,6 +195,11 @@ $(OUTPUT)/liburandom_read.so: urandom_read_lib1.c urandom_read_lib2.c liburandom
 		     -Wl,--version-script=liburandom_read.map \
 		     -fPIC -shared -o $@
 
+# The same library without .symtab, only .dynsym, as distributions ship them.
+$(OUTPUT)/liburandom_read_stripped.so: $(OUTPUT)/liburandom_read.so
+	$(call msg,STRIP,,$@)
+	$(Q)$(LLVM_STRIP) --strip-all -o $@ $<
+
 $(OUTPUT)/urandom_read: urandom_read.c urandom_read_aux.c $(OUTPUT)/liburandom_read.so
 	$(call msg,BINARY,,$@)
 	$(Q)$(CLANG) $(CLANG_TARGET_ARCH) \
@@ -463,6 +469,7 @@ RUNNER_PREREQS := $(INCLUDE_DIR)/vmlinux.h $(BPFOBJ) $(BPFTOOL)		\
 # Runtime fixtures for each test_progs flavor.
 RUNNER_EXTRA_FILES := $(OUTPUT)/urandom_read				\
 		      $(OUTPUT)/liburandom_read.so			\
+		      $(OUTPUT)/liburandom_read_stripped.so		\
 		      $(OUTPUT)/xdp_synproxy				\
 		      $(OUTPUT)/sign-file				\
 		      $(OUTPUT)/uprobe_multi				\
@@ -662,7 +669,8 @@ EXTRA_CLEAN := $(SCRATCH_DIR) $(HOST_SCRATCH_DIR)			\
 	$(addprefix $(OUTPUT)/,*.o *.d *.skel.h *.lskel.h *.subskel.h	\
 			       *.BTF *.BTF_ids *.BTF.base		\
 			       no_alu32 cpuv4 bpf_gcc			\
-			       liburandom_read.so)			\
+			       liburandom_read.so			\
+			       liburandom_read_stripped.so)		\
 	$(OUTPUT)/FEATURE-DUMP.selftests
 
 .PHONY: docs docs-clean
diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c b/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
index 7fbcfddc3..59f804d17 100644
--- a/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
+++ b/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
@@ -374,6 +374,29 @@ static void test_attach_api_syms(void)
 	test_attach_api("/proc/self/exe", NULL, &opts);
 }
 
+/*
+ * A stripped shared library has .dynsym but no .symtab: every symbol is
+ * found in .dynsym, the missing .symtab must not turn that into -ENOENT.
+ */
+static void test_resolve_syms_no_symtab(void)
+{
+	const char *path = "./liburandom_read_stripped.so";
+	const char *syms[2] = {
+		"urandlib_read_without_sema",
+		"urandlib_read_with_sema",
+	};
+	unsigned long *offsets = NULL;
+	int err;
+
+	err = elf_resolve_syms_offsets(path, ARRAY_SIZE(syms), syms, &offsets,
+				       STT_FUNC);
+	if (!ASSERT_OK(err, "elf_resolve_syms_offsets"))
+		return;
+	ASSERT_GT(offsets[0], 0, "offset_without_sema");
+	ASSERT_GT(offsets[1], 0, "offset_with_sema");
+	free(offsets);
+}
+
 static void test_attach_api_fails(void)
 {
 	LIBBPF_OPTS(bpf_link_create_opts, opts);
@@ -1442,6 +1465,8 @@ void test_uprobe_multi_test(void)
 		test_attach_api_pattern();
 	if (test__start_subtest("attach_api_syms"))
 		test_attach_api_syms();
+	if (test__start_subtest("resolve_syms_no_symtab"))
+		test_resolve_syms_no_symtab();
 	if (test__start_subtest("link_api"))
 		test_link_api();
 	if (test__start_subtest("link_api_path_fd"))
-- 
2.43.0

