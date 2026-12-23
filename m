Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026155;
	b=Kd6HkjWbwgJ+XJuvWnOmNfAj88Ibx1VoGyeO3LGH81JxP6W9gsbcqCt64MAnzpRf4r50
	 v1niM00HE08BpU6JfSw6OYymrmL1u3IQWYRUC+YkEAibogozKEgVndCGaZyEas8DG89RK
	 L9JcwTla2OIfx23k71v5V+L3AEeSkLgOUd8EK8sgLioTjxIbKGHYTLQ/xa4tOJqweFmRu
	 2E954uKvM4Iy2hmq3Gc/EtyV100oz7F0akPn80VziujbVJN8F6Ld3nC+Bc+JjT9xGu52j
	 MvAqLilkdE8G1j04OgbcPHWACGL3xpYvd7jbtDS00fD5IQG93tlV5zaXWxrE9QYq9TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OVWbYPbOQsFUz/6yGZy3Qmx0WieSQltHTsG+Z5Ki89c=;
	b=Jed+9apfqgYDalOmBvRvS4YOIGMQNNK3bPIh2Myb5M6I7SsJhgdN1xZXe+xpyhaezNV3
	 Cqxkhbhs95/jjFM33jyW+ZKp0MU5rA7A2m/rBl8ebLRKdkMCP3Xr2fCBmWhEHfl+UjWgx
	 J4XKY+omEDcRb97XXZRBJlzeuB2z6RMTgXe0LVVhhWzkEx2CDlXJBJM3qpS6I/FzrHJy3
	 5262vRMAKS7lQN0RdlqXyni32TLvmWaeftd7ItHRFamDeFe6HjGEkzMMifhYCQqduFpdf
	 R5EM/d2cmo+b/7Zuov7vOKM6F9Cf6zeecripGz41FyhVuTGp9Go/SLBEyJ3/edkJNPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n41UT6zm;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578AD606A31F
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 11:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 578AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n41UT6zm
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so1258118a91.0
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026155; x=1798630955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OVWbYPbOQsFUz/6yGZy3Qmx0WieSQltHTsG+Z5Ki89c=;
        b=n41UT6zmRks4xufqzZBsWwjcB3LBKvlCrNJ5BvuDxDijbd/7duOWFabkRtRQ8zQkxL
         m+iApv0RlhsXB4VuCKj5LCK5maVVtrLCtLALLY4og9q6QWV73Z6LpOuM2hBUsuqbIifi
         l6SP7TnO9U8Y0xZePXn7DxGNvpozgL7y8A/c9Eic9nRYp5kIMKov03zngicFXgUx7IjH
         TCTzia0dXL9FOjF5GT9eJjeAjr5b6IFOov8TKHxwjldQY30sTxLjHSCJxieh7U9Lpc6w
         JwA4pj0nCecEy7wcttl0m+jATsf/poy1lxH5XN00aQRmusx/fvtuCe5hj57E8+y3/nuw
         e2DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026155; x=1798630955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OVWbYPbOQsFUz/6yGZy3Qmx0WieSQltHTsG+Z5Ki89c=;
        b=nW78GOwob6fBpU7H/HiUXwQ1YIaTTWo04c716kgyoNBunax/0rFnzCTjZ4T357XGWJ
         Odz7ZKwMwDsaCYo075fqwNQ/u+TyOY/NeGs15oPa2y1xUq7rJXWF/5vOhtWeRQJB1vul
         QzhsvcpKp06gUsyPz45c1rd5dKXN3XWsPPUx19k8hsxsR9EvnR29Jq8R3uPLRCg5BecP
         KYHSV0Q8Xma9WoTjBgVLFpH3USyyEL0OjbyFC7/9b7ejlXp0HAyo3fm3AltiVBK0PPFT
         NSe2ayo8WBM2GF1mbLho858xeoRXxG/a5eTpm6IAExgOvMZPVgCN1528po8WJg+ceby9
         jn6w==
X-Forwarded-Encrypted: i=1; AL+hErFZNSFf40cjLXZQocUpgDrxJgwV7uLtHhRH8ZV3Bx+J5RSZqkDyVDq1CFkGH7X3GQR+Uji74kgAAVVAgZ1SYcs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYVty+Jy03meON26dALVYWh3+I1rtZY3bN6eJb/HDHFbtlbp+3
	thMYZXplxKm925shkPStL6U3+dLb8WRJvOO/4KxmtylaQF4LIKn0ub4H
X-Gm-Gg: AZFdTZdbMHsRRxVbf8rsPPYW0kWgR9Bah71YKpE2n/6sLKUXbxwUNhiGAYmWbOLkVQ9
	A9LwP9Yb6CI6QtMP+f3YE4dJCyzp2l9u+DmzVTmkmIeQ5YohJOA6R1CpnY/UiOYmRLK+As6sCnk
	a9CCVfKVIpa60Xelmy9K2msjHtHrcpiz4L2XQbIcd83ld/nA1upd3S3UiInn/rDMGWq3oXrrDxA
	grPtQwaTBROfyGbOe/xjgIwxrQX1Eh9tiDGSakRzML8exPQnEHDSm8yJP7fR2psIWfCdpYYwH3e
	STARcRVBlJf93+o3dBwrwb3nTdf2KdHax1yo10SBMEvbEfPzAZOoBI9MyNIxOI/jGEYzNSL1vMy
	DL1v5R2lg0CAQuXt3OIQ6GEHEsKotywEt1MLkc0AdZVLzXrgvJbyeDXn/UWvwsFhrdmHtllyc20
	nhFkv9sOQiQ8PtUFnEiuE+Ui5rmLAJ/2XdNSsjuLOfVh0DQvhD5FXQ4zVUYrM/oVDmtAHw+JqTE
	pJQYMbwmEEg7nZCx6ssLbGGFAa2OQtOvmgLDSAO2reU8iQIEDNl+vUzkiHiPegq0zPviDEvkoAK
	VkcQDXoKTsFNsOM3VY+68ba2rupw0/c9r9KmF28GzTqF/vK32XlVgI3cVnVXk82HaTgQP4yLCBW
	7
X-Received: by 2002:a17:90b:588d:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3bbbb441d0fmr3060933a91.14.1798026154524;
        Wed, 23 Dec 2026 03:42:34 -0800 (PST)
Received: from dreamer-R7000P ([52.141.46.75])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm20172254a91.10.2026.12.23.03.42.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:42:34 -0800 (PST)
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
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 1/2] libbpf: Allow clearing a program's log buffer after object load
Date: Wed, 23 Dec 2026 19:42:09 +0800
Message-ID: <20261223114210.675-2-denghaowen59@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
In-Reply-To: <20261223114210.675-1-denghaowen59@gmail.com>
References: <20261223114210.675-1-denghaowen59@gmail.com>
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

A caller that provides a per-program verifier log buffer can free it
after the object is loaded. However, bpf_program__set_log_buf(prog,
NULL, 0) returns -EBUSY for an automatically loaded program, leaving
bpf_program__log_buf() reporting the old pointer and size.

Allow callers to clear the buffer after loading so they can drop the
reference before freeing the memory. Keep rejecting attempts to install
a non-NULL buffer for automatically loaded programs. Manual programs
can still set a buffer before a later bpf_program__load().

The issue was reported on GitHub and reproduced by loading a program
and checking the setter's return value and the getter's output.
Codex assisted with the implementation and regression testing.

Closes: https://github.com/libbpf/libbpf/issues/750
Signed-off-by: Haowen Deng <denghaowen59@gmail.com>
---
 tools/lib/bpf/libbpf.c | 2 +-
 tools/lib/bpf/libbpf.h | 8 +++++---
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 1efdd4bf1..e2a5b1786 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -11301,7 +11301,7 @@ int bpf_program__set_log_buf(struct bpf_program *prog, char *log_buf, size_t log
 		return libbpf_err(-EINVAL);
 	if (log_size > UINT_MAX)
 		return libbpf_err(-EINVAL);
-	if (prog->obj->state >= OBJ_LOADED &&
+	if (log_buf && prog->obj->state >= OBJ_LOADED &&
 	    prog->load_strategy != BPF_PROG_LOAD_STRATEGY_MANUAL)
 		return libbpf_err(-EBUSY);
 
diff --git a/tools/lib/bpf/libbpf.h b/tools/lib/bpf/libbpf.h
index 56300be81..5876fc428 100644
--- a/tools/lib/bpf/libbpf.h
+++ b/tools/lib/bpf/libbpf.h
@@ -1094,9 +1094,11 @@ LIBBPF_API const char *bpf_program__log_buf(const struct bpf_program *prog, size
  * @brief **bpf_program__set_log_buf()** sets the buffer the verifier log of
  * the BPF program is written to when it is loaded.
  *
- * Fails with -EBUSY once the enclosing bpf_object is loaded, unless the
- * program's load strategy is BPF_PROG_LOAD_STRATEGY_MANUAL, as such a program
- * can still be loaded afterwards with bpf_program__load().
+ * Passing NULL and zero clears the buffer even after the enclosing
+ * bpf_object is loaded. Setting a non-NULL buffer after loading fails
+ * with -EBUSY unless the program's load strategy is
+ * BPF_PROG_LOAD_STRATEGY_MANUAL, as such a program can still be loaded
+ * afterwards with bpf_program__load().
  *
  * @param prog BPF program to set the log buffer for
  * @param log_buf buffer for the verifier log, or NULL to use the object's
