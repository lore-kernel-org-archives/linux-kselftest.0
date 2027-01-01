Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798783154;
	b=lYSQjStdRzaegP8dGgwONCa5KyxCDhwZr31t+WgpRmPo5spox9UCFooG+xdMDR0jI45E
	 vkjRMtnw0bZlrjNKMv7aQwptlpI5H0dO7smGlu1LMeFN9D8/2qaESy7gKB4m1VsXI4G2a
	 u4ZEQEfyORcsz7XJ/Nlr43iLgoNsQP9u4OfO8OAqFnqnukqRni8AY0X5dDp3IHYhDdBw6
	 SyRK9crV3x+5MHEiD6Zp+aw1NgfDLAgjTYEePt31n3pk6/G5JCA3vMaixtLo2htrdaNzl
	 ks7MJgOT9ft7an/Oix3i5Cn+DLUDcVF5stIRAI0DXoZgtwS2n046yRgm39dwstLPLPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798783154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fG61nYyLwgOrtsQ+/O+t+108Zp3CBUEUGFl4D26++rg=;
	b=R35ZIg3UTzETgxdXy6V7mnfdq30sAof+cqTDmt628flFtN3gtNycGAgB7a5AGYpI9cmP
	 a0DlcAAdmsL3ETs5YrZyT27JVcub6dZ6BopHG/rnS14+zry7ZjkwX0iYbEqUjhSED/n5d
	 lTkMnA048WRjdX4SYQI1YJqlSpBRhe9tlMucf3IbqHyx50ZeQw12OS7DkJS/GhUqnVq5a
	 5FRWu2vSTCQChSrorGUtu/wLrZBP4qPXOZN/JhVjDrF1BjvPZDKvxyY8nEWYOXQRzCAlO
	 6WHAa19VygUbyc4diqRLCihRiBxeZCwjfgbSeegp0Yts4qF/l2+5kDOSR7v0+VU3ZBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0T+e80F;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABE9606A683
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 05:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ABE9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0T+e80F
Received: by mail-pj2-f6.google.com with SMTP id 98e67ed59e1d1-3bca033a6aaso1499015a91.1
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 21:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798783153; x=1799387953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fG61nYyLwgOrtsQ+/O+t+108Zp3CBUEUGFl4D26++rg=;
        b=z0T+e80FdXAb8j/KEcrA08eIGlvJrU3Yo6zn1zO9fxUMQdXU7uLquP4ID0cwyLGwGM
         CAdEHiHz2dkz/nof+oDMKBDjK3MDUDkiy8o3TqW3P5Z1ADEOvorZng2WKKHMqji3S4qM
         BLoP1nhWBCsipoKlJyH3HP4L+Eiuj0hsBZzGS3FHwyX3ixgCl0230ieXee3ErbsxYoF5
         /K/SnGr+/NHzed+s+XgKt+bhup0OmlbhVwlXKuHvXc55ZXLSkHLMD0nBbzTgZASt7ORx
         9LTUzpDhkDO4VDemhe79NF/rpS1WfiRW2E/NAoY0789AcsVh/eJ2csK7nceMuR5rLgn9
         ho+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798783153; x=1799387953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fG61nYyLwgOrtsQ+/O+t+108Zp3CBUEUGFl4D26++rg=;
        b=ROc0rCcZBJItjR1HPkWj8f+zNU3uD5BI3TgYc8jAz+YGPWN9ufGwQnFX9Gz4L2w3bF
         gQitXk2JEL9/UOYFqOvToeN3UZqYqqh+rsDrp4owk/DWG5TybMgSIbx09PyrXDlMD2FD
         QXUT+Lzp//wGHIOzke0ToQ9y+vKdb2VLcU23yISGR4AP1REZdZFZWdw74WXtkZ5IeFab
         yL8bRFjh3Ebdqpi3bmScv8Dn54vdiaN7btnOos+ZttJjCRlCL4vFXKXB3wEAjyhGC5jf
         g7XlIVINAKIwp2GMNAyT8ib4FJ/KeCcOlunkW9ld9JTdGZdMLe7QOuAmkaoar+b4MQiQ
         zrdg==
X-Forwarded-Encrypted: i=1; AL+hErG/9kxqfvYlm+G/Ll4B7k1xHAJf1hczaoBeKY/+QQoTZ7k9csT2gRyK/GiFMFge6u5BI6ubaUnorlggxX51xyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3yZTIj9xr2N6VA1oBouSAWuJOQUKqXUe1IzVK+QlnQwtthw3y
	8oo2QU4xTDS+CBE3ShZfqQpqlidg71j1wInuzlMj5vcl9F8QYBvIl84R
X-Gm-Gg: AZFdTZewdc1trDYOdiJny7Jjwspsb4wLT4NAU2lAWemmdpf/TvEC/vBiVT1h5RO0VT3
	DHndlKD0c6Bd/noAhBKdluJNLb3iGM5OuNEx+xYLvO0QRErxab34To35nTr4IoQuRgamtlnzV/H
	cbAR+U8plDpw+D9lgYZlvjKIky4LtTXlrFMVKI/krRv5qmHIue2IKScMi/f2A4E2vOnCpmGJTqo
	oU3kWoi+Dt4WJfyOe645tRle+10g7qUparNvGDmoqS2tvZud71gWByYNSof6ZHJ/19dns1HL2UF
	fPrkkxaavAsr4Zs2majuedU08w8UTo5Nldx48KNhFJIuDeen/DD55tI9i8W2A+dgQ1b2cRa18Fh
	cMAq+hkLKDTSFB4jN08FOiGoruXMuY+43hZk7WwkCGFuw30y/9CZWd6s1/9y5lpdleUnPwxKFGc
	cQWDadaCs8bciAKyvHaVHzVEeo6rtdtDNvM1k0gNVfABtJo+fzw4x+aMOQuFg5/aYyA3qPfhykW
	nqEsKSuLdJHfUZJkipgvgwyax6aF3AODNj/feyx0I6HvXta5UtqUGcFXrG1/8uwCJrr4twNeUTt
	N1sYnKuPIoQBlyPX0CLHRZsqIVIqR0ca0xaptvcK40lSGHWsoUyswFyQFiA=
X-Received: by 2002:a17:90b:570e:b0:3bb:9909:b837 with SMTP id 98e67ed59e1d1-3bbbb7c6c97mr23798368a91.40.1798783153618;
        Thu, 31 Dec 2026 21:59:13 -0800 (PST)
Received: from VM-0-12-ubuntu.. ([111.231.166.127])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb508ed91sm10393684a91.3.2026.12.31.21.59.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:59:13 -0800 (PST)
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
Subject: [PATCH bpf 2/2] selftests/bpf: Test bpf_throw() in a subprog of an async callback
Date: Fri,  1 Jan 2027 13:58:58 +0800
Message-ID: <20270101055858.3684963-2-ewilde1311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101055858.3684963-1-ewilde1311@gmail.com>
References: <20270101055858.3684963-1-ewilde1311@gmail.com>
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
program. Without the previous patch the program is rejected:

  At program exit the register R1 has smin=99 smax=99 should have been in [0, 3]

This patch and its commit message were prepared and tested with AI
assistance; I reviewed the code change, commit message, and test results.

Signed-off-by: JT Wang <skyman-wftw@hotmail.com>
---
 .../selftests/bpf/progs/exceptions_fail.c     | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/exceptions_fail.c b/tools/testing/selftests/bpf/progs/exceptions_fail.c
index 9481ee977..9ed0e3207 100644
--- a/tools/testing/selftests/bpf/progs/exceptions_fail.c
+++ b/tools/testing/selftests/bpf/progs/exceptions_fail.c
@@ -447,4 +447,43 @@ int reject_subprog_throw_irq_lock(void *ctx)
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
+static __noinline int static_subprog_throw_99(int x)
+{
+	if (x)
+		bpf_throw(99);
+	return 0;
+}
+
+static int async_throw_timer_cb(void *map, int *key, struct bpf_timer *timer)
+{
+	return static_subprog_throw_99(1);
+}
+
+SEC("?cgroup_skb/egress")
+__success
+int async_cb_static_subprog_throw(struct __sk_buff *skb)
+{
+	__u32 k = 0;
+	struct async_throw_timer_elem *v;
+
+	v = bpf_map_lookup_elem(&async_throw_timer_map, &k);
+	if (!v)
+		return 1;
+	bpf_timer_init(&v->t, &async_throw_timer_map, 1);
+	bpf_timer_set_callback(&v->t, async_throw_timer_cb);
+	bpf_timer_start(&v->t, 1000, 0);
+	return 1;
+}
+
 char _license[] SEC("license") = "GPL";
-- 
2.53.0

