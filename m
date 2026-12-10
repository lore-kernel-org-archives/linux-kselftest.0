Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880037;
	b=jNJLvDpR+XYsC1f07B8p9vlSk5w3/GAPoPvCemm0O1PWQoRUT3Y1hP7Q/O6NS/V9ZjZM
	 g/i/rJQLaN54hkL7rjMB5kzlv9s51WZFsAZyiMHqi1hZQTgwW7He13VFAbk9Pk+JXqkYa
	 1RJWUlTbtrTMw31DR9Ph63sBIItK/qtjjFPKJRGZPEcIDyQ4Zodp9/56+eXZTqT5sVyH3
	 6nlnaKflqIJKkkbKLpG+stb1r9yXBNXk52Cb7+ELJfdYgbH/YN8ZDpmMHaVCSn4NiEhiC
	 DXaqpof69gCMvncv6U2AzMp+OXmWKw8J0b2NAbzN7lJlQ16EQXVFOoRUGi/IDGUIZMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iMjk36ZxEw0x50agVKaf/8BzKLfgcpm2ANiBOQE/1rM=;
	b=XPEythHXsdwaOGr/8BWfvhjxmE8h5Zzwd2hZvKxo/kXZMCgZz66I9c1TJddgZ3XeFhSH
	 cXudRleZ01FINFz+1gvzh9dEKzpnarudmujYhd3E5AgVdoYoUpCgnZNylnV/RBILx47p4
	 B6gAnk06zqpOXd+ts6RyifhVfgtvQtwDxhse82l+T2djl+vUgoRE2eEsXagL4fkDEE9ob
	 0myTYfG0vBR/fajFTVd9J7yq10sS+u3WyHXes9hqGuDMWR0iaSzWIu9owYpq3X1LbJVcS
	 Ol/qg6EDv6gfRcxZblmpTeE+YUm8zDrhAKYrL2T19KmVyFnw1tNbdrSIURCmdih03cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXXjrXDp;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC7F606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 05:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC7F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXXjrXDp
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo367463f8f.0
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 21:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880035; x=1797484835; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iMjk36ZxEw0x50agVKaf/8BzKLfgcpm2ANiBOQE/1rM=;
        b=EXXjrXDpkQrZEddE9Lai3EJ6GqWmO+V36UrbPLkzK2kMhoNHzpdIkEEsGUVKcYfQ+X
         nBNj2QItHNLq1iDiGU4q0C5tK67TuiR73ORMaMWZD3p2KQPhmnzpN6WUBI3/z5Z2qHjH
         g3rKKhn1t0ekpOlud95n9ebNVsIcCRwmBm486ccjWcQ2SZIxohAc8NZL6Y01VbJSHsxZ
         kG3AgW2gpfhkHxDlauDXMPpVQxDkViMvf7Tk4O8e3sGe53YCvo+r7OVEsvh3bTZNCeAZ
         0n1fU2CwS6XLcsKOpJ1djeVTBvsiewSqw5ZOu8GqAIsefQriZ7KLEt509xlnZL2fmW9N
         kE+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880035; x=1797484835;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iMjk36ZxEw0x50agVKaf/8BzKLfgcpm2ANiBOQE/1rM=;
        b=fKJYkqD9RcDYCeKOgC6enSe4n2LeDgWqLz2p9gkBt0LOBU478GAdCml98r1GJVNlN9
         mr0Dr1FNYbs9WcLXXBNI1y4Ma14dM3MgFah5vwHg2F7OcLbjdWHf3HM3J9z+3AcbQt6s
         gHxD7cNCX1SmpoeK556SumexRToCllDnqCGjyW9XM3SOAJ9rCnfPqU5uu+0sGegKeFmD
         7rNRfTA9LfjNE7rgClWAzxhbp9oNmhEWtM/R8FTBj0iKFM5dHF5sZbaPAXWCXGKxI8OJ
         Xp0R1NXWtcyK0bzGRtaw1htnK5+jwOkh6l5uKASvxCf5ixXCrUAU5Kvbm20noeJFzmf3
         Q+uQ==
X-Forwarded-Encrypted: i=1; AL+hErFiwKHPGZ0JcBUcoa3oCzzcVTtlBDDNvZ2gkU0rd34K1Lam88n55vC8qmRoUqHrWBitnhbEtZF/ImjQRBLw7jA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFn7gbQcayarWcpb8p0DMWCcVPITNcmNFy5I3jo0V50PMOigWWs
	qjHDqYl7gKGxW5NRix9d0DZ3ZumAu5pHT1l5JsxfsEmVyh2prd8xLLNJ
X-Gm-Gg: AZFdTZfDysS+grL042RSCVWyrpRWPxaN46DYYhL9qpJeZY65dzSbkBCxXLwlPuV9ZvV
	ywNhFGbvoLao9Hs4eRptYfPEUF7Bn+k6K0+X2OdJHAkdzLkIaRMamEOyS9LcsgVVV2BRFre9XS6
	PtMbfxyOm8z99p9QNqA+aiKB4DCpbTC8pIHJPb5g5bV0cx7MZMJaa3fB49HjGS5y6fu3rkUxIkT
	wUnI7qi/C1bDDvjW/6V2Q1GN3ek4JqfDsN9gZ+OwcOf54IqxIG5L/tkkICK78bOwNYzuvnyoPZw
	cgMt6VBIPEe1n+0ElEa5oDCtiCq2dXIPzm0ypoFFDhVyw5fZEBf0V6SR6JxItM3lLq8N3fhDvRF
	4pSmUjtfeVbGTXfu1TYWImDEJsVa2Kg40uCRG55wkqnoKFZ2GMzzSoSwpKiaDHIf3QznOFLTGtV
	E6SGxVFw8cDOwrFlFKuKLxsEOrVXUUzWCElt2UOZU/PiqvTZSqO75bMD9jTKNz/+KhBq1tHznLl
	u50/552ga39J874F+gx3cYXjWXkzwpPH3kfRjbxHdX0vev48JsOFdBW1pKJsdtZT+egFZqjF7Vt
	TFTC0kOym4aKky8aZL/4y9F7jJ+M7eFeBeF/t+scWVyJD1Jd8l/+uiAHt4GIGL/oC95S/A==
X-Received: by 2002:a05:6000:2984:20b0:491:eb12:e151 with SMTP id ffacd0b85a97d-4e1b7328076mr1998547f8f.4.1796880035536;
        Wed, 09 Dec 2026 21:20:35 -0800 (PST)
Received: from 164-37-236-41.. ([164.37.236.41])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm10562283f8f.56.2026.12.09.21.20.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:20:35 -0800 (PST)
From: =?UTF-8?q?Mehmet=20R=C4=B1fat=20=C3=96zkal?= <mehmetozkal12@gmail.com>
To: bpf@vger.kernel.org
Cc: andrii@kernel.org,
	eddyz87@gmail.com,
	ihor.solodrai@linux.dev,
	ast@kernel.org,
	daniel@iogearbox.net,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 4/4] selftests/bpf: Test libbpf on invalid BTF
Date: Thu, 10 Dec 2026 08:20:15 +0300
Message-ID: <20261210052021.119122-5-mehmetozkal12@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210052021.119122-1-mehmetozkal12@gmail.com>
References: <20261210052021.119122-1-mehmetozkal12@gmail.com>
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

Add a btf_invalid test with three subtests for the previous patches:

- func_proto_ret_type: BTF with a FUNC_PROTO whose return type ID does
  not exist is rejected, a FUNC_PROTO returning void is not.
- ref_loop: a PTR to itself and a CONST -> PTR -> CONST loop are
  rejected, a struct that points to itself is not.
- dump_zero_align: btf_dump prints a struct with a member of a size 0
  INT after a gap, instead of dividing by zero.

The BTF is built from raw bytes, as libbpf's btf__add_*() API refuses
these types. The test needs no BPF program and no kernel support.

Without the fixes, the first two subtests fail their assertions and the
third dies with SIGFPE; with them, all pass.

The test was written with the help of Claude Code, an AI coding
assistant, and reviewed and tested by the author.

Signed-off-by: Mehmet Rıfat Özkal <mehmetozkal12@gmail.com>
---
 .../selftests/bpf/prog_tests/btf_invalid.c    | 136 ++++++++++++++++++
 1 file changed, 136 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/btf_invalid.c

diff --git a/tools/testing/selftests/bpf/prog_tests/btf_invalid.c b/tools/testing/selftests/bpf/prog_tests/btf_invalid.c
new file mode 100644
index 000000000..ee0d32a25
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/btf_invalid.c
@@ -0,0 +1,136 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <test_progs.h>
+#include <linux/btf.h>
+#include <bpf/btf.h>
+#include "../test_btf.h"
+
+/* raw BTF with the given types and strings, followed by the string section */
+static struct btf *btf_from_raw(const __u32 *types, __u32 types_len,
+				const char *strs, __u32 strs_len)
+{
+	struct btf_header hdr = {
+		.magic = BTF_MAGIC,
+		.version = BTF_VERSION,
+		.hdr_len = sizeof(hdr),
+		.type_off = 0,
+		.type_len = types_len,
+		.str_off = types_len,
+		.str_len = strs_len,
+	};
+	char buf[512];
+	struct btf *btf;
+
+	if (sizeof(hdr) + types_len + strs_len > sizeof(buf))
+		return NULL;
+	memcpy(buf, &hdr, sizeof(hdr));
+	memcpy(buf + sizeof(hdr), types, types_len);
+	memcpy(buf + sizeof(hdr) + types_len, strs, strs_len);
+	btf = btf__new(buf, sizeof(hdr) + types_len + strs_len);
+	return libbpf_get_error(btf) ? NULL : btf;
+}
+
+static void test_func_proto_ret_type(void)
+{
+	static const __u32 types[] = {
+		BTF_FUNC_PROTO_ENC(100, 0),	/* [1] returns type 100 */
+		BTF_PTR_ENC(1),			/* [2] */
+	};
+	static const __u32 ok_types[] = {
+		BTF_FUNC_PROTO_ENC(0, 0),	/* [1] returns void */
+		BTF_PTR_ENC(1),			/* [2] */
+	};
+	struct btf *btf;
+
+	btf = btf_from_raw(types, sizeof(types), "", 1);
+	ASSERT_NULL(btf, "bad_ret_type");
+	btf__free(btf);
+
+	btf = btf_from_raw(ok_types, sizeof(ok_types), "", 1);
+	ASSERT_OK_PTR(btf, "void_ret_type");
+	btf__free(btf);
+}
+
+static void test_ref_loop(void)
+{
+	static const __u32 self_ptr[] = {
+		BTF_PTR_ENC(1),			/* [1] points to itself */
+	};
+	static const __u32 const_ptr[] = {
+		BTF_CONST_ENC(2),		/* [1] */
+		BTF_PTR_ENC(1),			/* [2] back to [1] */
+	};
+	static const __u32 struct_ptr[] = {
+		BTF_STRUCT_ENC(1, 1, 8),	/* [1] struct node */
+		BTF_MEMBER_ENC(6, 2, 0),	/*     struct node *next */
+		BTF_PTR_ENC(1),			/* [2] */
+	};
+	static const char strs[] = "\0node\0next";
+	struct btf *btf;
+
+	btf = btf_from_raw(self_ptr, sizeof(self_ptr), "", 1);
+	ASSERT_NULL(btf, "self_ptr");
+	btf__free(btf);
+
+	btf = btf_from_raw(const_ptr, sizeof(const_ptr), "", 1);
+	ASSERT_NULL(btf, "const_ptr_loop");
+	btf__free(btf);
+
+	/* a loop through a struct is fine */
+	btf = btf_from_raw(struct_ptr, sizeof(struct_ptr), strs, sizeof(strs));
+	ASSERT_OK_PTR(btf, "struct_ptr");
+	btf__free(btf);
+}
+
+static void dump_printf(void *ctx, const char *fmt, va_list args)
+{
+	vfprintf(ctx, fmt, args);
+}
+
+static void test_dump_zero_align(void)
+{
+	static const __u32 types[] = {
+		BTF_TYPE_INT_ENC(1, BTF_INT_SIGNED, 0, 8, 1),	/* [1] char */
+		BTF_TYPE_INT_ENC(6, 0, 0, 0, 0),		/* [2] z, size 0 */
+		BTF_STRUCT_ENC(8, 2, 8),			/* [3] struct s */
+		BTF_MEMBER_ENC(10, 1, 0),			/*     char a */
+		BTF_MEMBER_ENC(12, 2, 32),			/*     z b, after a gap */
+	};
+	static const char strs[] = "\0char\0z\0s\0a\0b";
+	struct btf_dump *d = NULL;
+	char *buf = NULL;
+	size_t buf_sz = 0;
+	FILE *f = NULL;
+	struct btf *btf;
+	int err;
+
+	btf = btf_from_raw(types, sizeof(types), strs, sizeof(strs));
+	if (!ASSERT_OK_PTR(btf, "btf"))
+		return;
+	f = open_memstream(&buf, &buf_sz);
+	if (!ASSERT_OK_PTR(f, "open_memstream"))
+		goto out;
+	d = btf_dump__new(btf, dump_printf, f, NULL);
+	if (!ASSERT_OK_PTR(d, "btf_dump__new"))
+		goto out;
+	/* divided by zero before the fix */
+	err = btf_dump__dump_type(d, 3);
+	ASSERT_OK(err, "dump_type");
+	fflush(f);
+	ASSERT_HAS_SUBSTR(buf, "struct s {", "dump");
+out:
+	btf_dump__free(d);
+	if (f)
+		fclose(f);
+	free(buf);
+	btf__free(btf);
+}
+
+void test_btf_invalid(void)
+{
+	if (test__start_subtest("func_proto_ret_type"))
+		test_func_proto_ret_type();
+	if (test__start_subtest("ref_loop"))
+		test_ref_loop();
+	if (test__start_subtest("dump_zero_align"))
+		test_dump_zero_align();
+}
-- 
2.43.0

