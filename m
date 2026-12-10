Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891872;
	b=Pf3DRnK0zfPAq+n2Dae1I+VBG4caYoiu4g55K+lT2GXHtQlXS1/PsxnecpF8CdKqkeHu
	 mtrcMOSkyUB5xk9zJdIQXIGK8bX/wPbgp8hA6hDiHg6DfXYTXD52mI7s4FVUHUftGaey/
	 k0oqgdBPgrUtXJACdNvP3xlYEegN7PEqu+7FXNofDqhH3fuanDtVazp5vv6XlhpanlbwI
	 YBoavCz3Ik7ZP4QgaPU5mPovYngR1JcC+mg+ONBxo59ccGwAsxsQdz/woQRkccWNEqmdb
	 GCpPaoDVdMA9Qp0LtKZH+JQ6oznSGawaOvppesUkqYzugy7+TAgk/qlf0RYmVT4Aw0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HytrLDcBbdzeEbxbMbc2UcMA/0ajYeKQ5GYKVPmj/h4=;
	b=UV+X8svPrqgd67LjenxlXAV2IMJFqtnPhpM3oOIY2NsCuuQ30KOQg1W/iH4AdoNI3pMo
	 dW9muLZ9jPetUSFu4aKnkhankf2EKlPt9clrQsBdOmXR+5M86oFnhbcPenhfqcULSbIYm
	 RIriBPBVFaWoI+9n63Nnh+dj/t09EsCa1rZlIulxVxqvA+U37sZlT/HM0iWrICOh6k1u+
	 UCa3FoqA9EX6js0yAP9Z1VmCpYtqzp4wF2bt5jUCwrfepiUE7PPy/jRKMNdQnpnNqFAR+
	 CbJaVSSb7EzPSCIOzFHvF/X76+YYwQUbHfkwbrSU2WxF76pdYA0GKipNgm24c9NjCMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwFd7l44;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C173606A323
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 08:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C173606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwFd7l44
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso729966a12.3
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 00:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796891872; x=1797496672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HytrLDcBbdzeEbxbMbc2UcMA/0ajYeKQ5GYKVPmj/h4=;
        b=IwFd7l44d7g2sBdWCnIp+GMkOqOyLK/sJRHiIr4dA5PJq0BMs39h4qhqsx63W2FY2q
         gkZnsVlDKeYHOvfR/D+ZHqyge7ruRY2Lu47HAwseSoG0UVJ8EjNytBoBhlhxsQevTNJ5
         xrFrRfceSxl6rdtABVFBfy3e4blxl/6YxavykTXuTdmOFSPG5MmqVg+m84Lz+e/kDhsr
         v5LNQlMl9eogwNkQp6ZaWIi6Sg03XzyYqS3Kkd5mA/Rbi6KM588HwlnJFQEnI4QyJ1Jw
         Wcs0Rq/KbIYc0e+c6s6fj8PSAe+eNM4rFI5b/jcseaP4NceCZYJ7LIIp5M0abEuGQsuH
         l8uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891872; x=1797496672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HytrLDcBbdzeEbxbMbc2UcMA/0ajYeKQ5GYKVPmj/h4=;
        b=PUOqHjPRdBukRRs2zW/D6zDwdCJzOQtnVjh8hOGHuj3HBSelJ/OsUvaxrx+0jriTi5
         HSUV9HfT5DjjT3tPhAL0Tc7JnSVk24D0KKODO6Hz10eJQ6v6pi+CQzFm2Ac3zxpGcvGZ
         W/QvK6uOFPDbkze/x9spnC3iQkQgCsScLsoYXclfawIJSUg4lMAWgTcwJxdA0ML1h/MB
         rLEPJt+6bcxwVfAgUYnbslOHW1+f4E95DQpz+U0p9B4GHkVWhbS/zF55t061C701Paha
         e0TEpzI7ND2j59iwkpYMU48po8OYsV/+8pzMhvWtPlEF4tEOTuhcZzBWTZI5GeusrXUj
         X3EQ==
X-Forwarded-Encrypted: i=1; AL+hErHEq38NuieALF04Bz51SJEUP1Wq6l3f0w3ueS7+baj59EqYhhmp+z5v86nF32/1tLFcDsZn2k1fz89BouUQ7cs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HIYc76WficxUip0fqADD+2di3RVHzYtl1lz5ELZR6CGrU+aeg
	O0Xm95zoYP+wzdvbREzDIe62iXTca3YAI4WK0K3wKWgV/77dlFJzSwAB
X-Gm-Gg: AZFdTZf96rcqK75EsYV3BwmsjHij9T1qJgfImpHC4z/gCwf3ROfcaJgzdOLsOj6U+qx
	OonK6eoxQlAZu7gN9abl3VUiZvuUu/YYe+14R4DVI+YXEw2ovtWIDR6DL2RdhiokbEUksEKHk8R
	MBmnmFl+vaRDT+MGC676yBrHYkr96nS5xYQWwG0BcE2udZvznLonaqPwCqK/1nahzsLG+hJWWyS
	C/aW/vEUcVx995txq8EOFWCUhHos0xUnS0wZjtryxsrIIe5eYxMk0HfVXegTxdOgSeusbsZUPcV
	AUXhfVdvSYxmSYAtD9FrlDVMxbIwXULcEL9lzVcLT7NP7Mv+e5KMc5l72lKxDlg/7Myf/Aek+K+
	oCl2uMJmGRg80fBiguGlqFXOlD2uhf1NZpMvmnIqfMIFga1IB4FMrMAn2mAp2qODT0vAtJwLMbY
	x5rUzRtzgnnzD3mJzgfw08y4eJvhySlUzhqz/TQq3RtKE0EHpCGvmvg5xsMFFwwAqvLebh1NqSD
	3CKd8JIA5LMyCVbboo4H1k6Z4+cF7ZjrNfORMfifLhD7R5/Hmf02ONyB9WsXtkDdko2JxOUbMVZ
	x0/u2NDHDqzHi3ciZQqgxUlcLIlN7pDrlZI=
X-Received: by 2002:a05:6a21:e01a:b0:41c:2370:1961 with SMTP id adf61e73a8af0-41c5c0c5eb8mr4309410637.75.1796891871915;
        Thu, 10 Dec 2026 00:37:51 -0800 (PST)
Received: from dreamer-R7000P ([52.141.46.75])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17473f884sm3034572a12.20.2026.12.10.00.37.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:37:51 -0800 (PST)
From: Haowen Deng <denghaowen59@gmail.com>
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
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next v3 1/2] libbpf: Fix integer matching in CO-RE relocations
Date: Thu, 10 Dec 2026 16:37:23 +0800
Message-ID: <20261210083724.1489-2-denghaowen59@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
In-Reply-To: <20261210083724.1489-1-denghaowen59@gmail.com>
References: <20261210083724.1489-1-denghaowen59@gmail.com>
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

Clang and GCC can give the same integer type different BTF names. For
example, an unsigned short parameter can appear as "short unsigned int"
in GCC BTF and "unsigned short" in Clang BTF. Matching the names before
checking the integer representation rejects these equivalent types.

Match integers before the general name check. Require equal sizes, then
compare signedness unless either type is plain char. The kernel builds
with -funsigned-char while BPF programs can encode plain char as signed,
so allow two plain char types to match regardless of signedness. Keep
signed char and unsigned char distinct from plain char.

Codex assisted with implementing the proposed matching rule and
validating it with the CO-RE selftests.

Fixes: ec6209c8d42f ("bpf, libbpf: Add type match support")
Closes: https://github.com/libbpf/libbpf/issues/995
Closes: https://github.com/libbpf/libbpf/issues/996
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Suggested-by: Andrii Nakryiko <andrii@kernel.org>
Signed-off-by: Haowen Deng <denghaowen59@gmail.com>
---
 Documentation/bpf/llvm_reloc.rst |  4 ++-
 tools/lib/bpf/relo_core.c        | 42 ++++++++++++++++++++------------
 2 files changed, 29 insertions(+), 17 deletions(-)

diff --git a/Documentation/bpf/llvm_reloc.rst b/Documentation/bpf/llvm_reloc.rst
index 44188e219..d83669029 100644
--- a/Documentation/bpf/llvm_reloc.rst
+++ b/Documentation/bpf/llvm_reloc.rst
@@ -323,7 +323,9 @@ Notes:
 * The ``BPF_CORE_TYPE_MATCHES`` queries matching relation, defined as
   follows:
 
-  * for integers: types match if size and signedness match;
+  * for integers: sizes must match. Plain ``char`` only matches plain
+    ``char``, regardless of signedness. All other integer types match
+    if their signedness matches;
   * for arrays & pointers: target types are recursively matched;
   * for structs & unions:
 
diff --git a/tools/lib/bpf/relo_core.c b/tools/lib/bpf/relo_core.c
index b54227faf..166aaf221 100644
--- a/tools/lib/bpf/relo_core.c
+++ b/tools/lib/bpf/relo_core.c
@@ -1550,7 +1550,9 @@ static int bpf_core_composites_match(const struct btf *local_btf, const struct b
  *     enum64 (see below)
  * Then, depending on type:
  * - integers:
- *   - match if size and signedness match
+ *   - sizes must match
+ *   - if either type is plain char, both must be plain char
+ *   - otherwise signedness must match
  * - arrays & pointers:
  *   - target types are recursively matched
  * - structs & unions:
@@ -1585,6 +1587,29 @@ int __bpf_core_types_match(const struct btf *local_btf, __u32 local_id, const st
 	if (!local_t || !targ_t)
 		return -EINVAL;
 
+	local_k = btf_kind(local_t);
+	targ_k = btf_kind(targ_t);
+
+	if (local_k == BTF_KIND_INT) {
+		const char *local_name, *targ_name;
+		bool local_char, targ_char;
+
+		if (targ_k != BTF_KIND_INT || local_t->size != targ_t->size)
+			return 0;
+
+		local_name = btf__name_by_offset(local_btf, local_t->name_off);
+		targ_name = btf__name_by_offset(targ_btf, targ_t->name_off);
+		local_char = local_name && strcmp(local_name, "char") == 0;
+		targ_char = targ_name && strcmp(targ_name, "char") == 0;
+
+		/* The signedness of plain char depends on compiler flags. */
+		if (local_char || targ_char)
+			return local_char && targ_char;
+
+		return (btf_int_encoding(local_t) & BTF_INT_SIGNED) ==
+		       (btf_int_encoding(targ_t) & BTF_INT_SIGNED);
+	}
+
 	/* While the name check happens after typedefs are skipped, root-level
 	 * typedefs would still be name-matched as that's the contract with
 	 * callers.
@@ -1592,9 +1617,6 @@ int __bpf_core_types_match(const struct btf *local_btf, __u32 local_id, const st
 	if (!bpf_core_names_match(local_btf, local_t->name_off, targ_btf, targ_t->name_off))
 		return 0;
 
-	local_k = btf_kind(local_t);
-	targ_k = btf_kind(targ_t);
-
 	switch (local_k) {
 	case BTF_KIND_UNKN:
 		return local_k == targ_k;
@@ -1643,18 +1665,6 @@ int __bpf_core_types_match(const struct btf *local_btf, __u32 local_id, const st
 			return bpf_core_composites_match(local_btf, local_t, targ_btf, targ_t,
 							 behind_ptr, level);
 		}
-	case BTF_KIND_INT: {
-		__u8 local_sgn;
-		__u8 targ_sgn;
-
-		if (local_k != targ_k)
-			return 0;
-
-		local_sgn = btf_int_encoding(local_t) & BTF_INT_SIGNED;
-		targ_sgn = btf_int_encoding(targ_t) & BTF_INT_SIGNED;
-
-		return local_t->size == targ_t->size && local_sgn == targ_sgn;
-	}
 	case BTF_KIND_PTR:
 		if (local_k != targ_k)
 			return 0;
