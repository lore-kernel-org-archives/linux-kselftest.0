Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798785575;
	b=N/T7kGDdKDpzV9vmRGqFj0y1XafFHG+xW1s0A55l3y31+iwBg+gaFSVlVN5UqOrJEYKY
	 dLUYMRO6KYgXbWRY/+bKcyG/S1nLCis+RUK4In0A0ucQLvNVWB3X5nmg3tROQwMjmjnqQ
	 O69mUJ6OUrd+51rG03S8IqnGk+cX7WQXnV+AWWbNFyy8+5catinPOflNK/kHu4iNzDXIg
	 sCDn+FdemC6TQ0fUzjUGknuNsepIZUwOzJ1EWPGUujby0J5hm0kKK3xOkcELu7Uhnf5hl
	 G6+G930OPYJrEwCBeqLzmu8m5k0S0vq9J0HH234yTSIgLwuAaCsx3ft3mtXN4wxvrpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798785575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XEMfcnBy6db7Bgc33ymnV0SHTqloNB8b2gjcWz5P6dU=;
	b=3BrE5R/QUfoVREoK+bQ7LKcfgkvuAA20qHEauGoeWZOVtL4CMdftrMpJFCbiIAIz0V80
	 DcoZcPqgNfxWu/u8pgZnwBKSHVFohnBt6fuJnp2DqCAckfmf46GpOk/uEypzr2yE+CSn7
	 BiiRIidfgr6lRmeQJfKrV8L22CgtAvr/yjcJQn7ZrXtjuLOWCBn8Y1P4n4l2usJsArJPl
	 Kk4Ylt7UFMLKZPmBNvGkWJCDaBR6YK+2D2QXrrM4r3KQ04dDIwFJSaoDPSrsU996mQMuw
	 cQBsy8lc3UtHFJ0+/8a2sXesq/uplZ3owaeHv7X5v2/Rm+j3QLzeJ/PoQ6+GMtcZNZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eofQiCEJ;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB30606A31F
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 06:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EB30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eofQiCEJ
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3bd05d202b8so860759a91.0
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 22:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798785574; x=1799390374; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XEMfcnBy6db7Bgc33ymnV0SHTqloNB8b2gjcWz5P6dU=;
        b=eofQiCEJHGygRYhj3cdiS543CwlYAInt8NTHnS45OlY4+K4z5zoU0IXSQ5+QWCe9nR
         2Hc/Fpz8MqipId1dn7MQN3j/MsTMNbnGCxe2yKx0rePDLX0PvUs1+bnzSLGzyYxxd7fK
         E023SyEECSfOdUNdg+d1t/pP8oKeHPy4e+Msn68c8IW3s6HjYfr8t+pY5yzvV1EDs1B9
         MyXTLvAoW4VkMJiOR8SXx3dG8hgwjcjMtv5Rtqbd+fAyVx6P43e1XC2am1JvBFY0WofK
         quq+2mYvYWnSdGjSTIcAvVlqHZfqFhWu3XpSBr21igJiYwTrCj98IqDf8G3WDxp18iyX
         9v1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798785574; x=1799390374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XEMfcnBy6db7Bgc33ymnV0SHTqloNB8b2gjcWz5P6dU=;
        b=i9e8qABy3wFMC3z4RTsumPqs1ZUCNnqeWwdnqN/u6WVP6WCCkD70hTZat4oGvMSbRV
         n0pszwYtnMTrHnbXp7id+X8Lbo8LxjLEV6dmsnQ/RaVOCvY8AovCVUtM5c/tfgLM7OTV
         LddC9q+d/NxUea1h1qFnKoAGETFQ3Ou3H1oNBiNze+bCCGad2lJlXcTWyyvOL4PA2Zrt
         s32laN/KOdFVtbqvTuCrfcp2gPQFYSFMU+hCNawHT6tuHztjCJnpNrMM1NF7gxDqfY+2
         Xhp/bGDjjnxbN8Xh/VIgiqnZGle+G2TpFqGlouL0slco3ZX7mZpFF8d4jmXcvLjHVPhU
         t3rg==
X-Forwarded-Encrypted: i=1; AL+hErHQRKanzcq1TzbCFzmb0V09uxbfodinlgF3pci0ANEma1KBCWkLnI+TNcCshoWG3L7wWbdBARzFLToVQke2JME=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJY8VM72ez8rdDnsCgLY4+CftcolRqFlXtnIbWrtBD0NsWLAho
	p3i0BuBXb+QJ+D2/aRuaCPIVfRIJOKUENvD6YyzFQDsD0rti4nn8srO2
X-Gm-Gg: AZFdTZexbJZ0D+C1FKuiZCbXuquqcHsp3iWXYAhK+N9zQRF87iFsn8CEieUFbOlAiVj
	qr0EJ2G5t5nivgfhFxsN+5S7l4D5OoYApSX59Co1zoZqBWhb0eLcxALU/ucQsCIbccMNtpKp306
	JXlL/GbVtrm88NBz4H9Eqz7kMJu5ht3LWhheeKqUvGtmuYccJcISKqhJGyCFIgzPY3VHpUqkup3
	n5pzPy5Njug+05ins6aRp0khi46+zLxtXtjl2/naSyR2VQkV8asyfSMO7md4leCbhK+f7QCY8ff
	WBD3VYvFHHCBpvs/peMTebobWoTHapNNP5ugxcfLIBibXVeARk3vMVlecP+sIAWx/tJARyawB6E
	D5iNYyzK6yMlA5FxS/6DtNYTCJrlBo7//fT1HWPH9wM4T7k+pdDah0fiHOrruvDmWkWSchlyAp0
	oKFgjkMRxIbKnSAuPDow+lps3/CkMBEFTPb++PcPRkxqnojryenYRpUGGA/1zP/1G6kjDrDYM6q
	Ci/2cnnexgw3dgLrHryqejtRpjeSOAyaSF40DwbxsBcTucNwxmbPqCXGT6LO74QwWAYctGmOjQt
	aVbMby0tKGvv7j1hcr/mHbUhj6uJKZ2gvXbddeZvv5av1Lkle906WBE3zjE=
X-Received: by 2002:a17:90b:2644:b0:3b8:b73b:7333 with SMTP id 98e67ed59e1d1-3bbbb8de833mr24913897a91.54.1798785574174;
        Thu, 31 Dec 2026 22:39:34 -0800 (PST)
Received: from VM-0-12-ubuntu.. ([111.231.166.127])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc3cbbeca6sm37585983a91.0.2026.12.31.22.39.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 22:39:33 -0800 (PST)
From: JT Wang <ewilde1311@gmail.com>
To: bpf@vger.kernel.org
Cc: JT Wang <skyman-wftw@hotmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf v2 2/2] selftests/bpf: Test bpf_throw() in a subprog of an async callback
Date: Fri,  1 Jan 2027 14:39:15 +0800
Message-ID: <20270101063916.3698679-2-ewilde1311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101063916.3698679-1-ewilde1311@gmail.com>
References: <20270101063916.3698679-1-ewilde1311@gmail.com>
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

From: JT Wang <skyman-wftw@hotmail.com>

A bpf_timer callback of a cgroup_skb/egress program calls a static
subprog that throws 99, which is not a valid return value of the
program. Accept it, also when a recursive subprog makes the call. Reject
it when the main program calls the same subprog.

Without the previous patch the first two are rejected:

  At program exit the register R1 has smin=99 smax=99 should have been in [0, 3]

This patch and its commit message were prepared and tested with AI
assistance; I reviewed the code change, commit message, and test results.

Signed-off-by: JT Wang <skyman-wftw@hotmail.com>
---
 .../selftests/bpf/progs/exceptions_fail.c     | 84 +++++++++++++++++++
 1 file changed, 84 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/exceptions_fail.c b/tools/testing/selftests/bpf/progs/exceptions_fail.c
index 9481ee977..53086d0e7 100644
--- a/tools/testing/selftests/bpf/progs/exceptions_fail.c
+++ b/tools/testing/selftests/bpf/progs/exceptions_fail.c
@@ -447,4 +447,88 @@ int reject_subprog_throw_irq_lock(void *ctx)
 	return 0;
 }
 
+struct async_throw_timer_elem {
+	struct bpf_timer t;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, struct async_throw_timer_elem);
+} async_throw_timer_map SEC(".maps");
+
+int async_throw_sink;
+
+static __noinline int throw_99(int x)
+{
+	if (x > 5)
+		bpf_throw(99);
+	async_throw_sink += x;
+	return x;
+}
+
+static __noinline int throw_99_recursive(int n)
+{
+	int r;
+
+	if (n <= 0)
+		return 0;
+	throw_99(n);
+	r = throw_99_recursive(n - 1);
+	barrier_var(r);
+	async_throw_sink += r;
+	return r ^ n;
+}
+
+static int throw_99_timer_cb(void *map, int *key, struct bpf_timer *timer)
+{
+	throw_99(bpf_get_prandom_u32());
+	return 0;
+}
+
+static int throw_99_recursive_timer_cb(void *map, int *key, struct bpf_timer *timer)
+{
+	throw_99_recursive(bpf_get_prandom_u32());
+	return 0;
+}
+
+SEC("?cgroup_skb/egress")
+__success
+int async_cb_subprog_throw(struct __sk_buff *skb)
+{
+	struct async_throw_timer_elem *v;
+
+	v = bpf_map_lookup_elem(&async_throw_timer_map, &(__u32){0});
+	if (v)
+		bpf_timer_set_callback(&v->t, throw_99_timer_cb);
+	return 1;
+}
+
+SEC("?cgroup_skb/egress")
+__success
+int async_cb_recursive_subprog_throw(struct __sk_buff *skb)
+{
+	struct async_throw_timer_elem *v;
+
+	v = bpf_map_lookup_elem(&async_throw_timer_map, &(__u32){0});
+	if (v)
+		bpf_timer_set_callback(&v->t, throw_99_recursive_timer_cb);
+	return 1;
+}
+
+/* the value is checked when the main program calls the same subprog */
+SEC("?cgroup_skb/egress")
+__failure __msg("At program exit the register R1 has smin=99 smax=99 should have been in [0, 3]")
+int reject_async_cb_and_main_subprog_throw(struct __sk_buff *skb)
+{
+	struct async_throw_timer_elem *v;
+
+	v = bpf_map_lookup_elem(&async_throw_timer_map, &(__u32){0});
+	if (v)
+		bpf_timer_set_callback(&v->t, throw_99_timer_cb);
+	throw_99(bpf_get_prandom_u32());
+	return 1;
+}
+
 char _license[] SEC("license") = "GPL";
-- 
2.53.0

