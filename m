Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798864778;
	b=SV+vCKSDeRm6AaaOnxRSLktKpYCefwGzlLSxG8GaTHvcJqxglTNvIqjkmb4TbupJGFUF
	 iD2XnodZuii1fBDdtUXYaS/cmOISX16H4mbT4wpfN1nGLebGFteR6Mnz7B5iSmLiQiaR1
	 Echv6HidSX+MgBhZGoPv2wIPB8upYRVjv5eWpaBJCa3c+uPnYqZ+DkMi1Utc8Jt7Vj37L
	 wVfbpy895XgP9mV02B8b1SUw6F6K09ViRsdwznNQAt7x/nIa2VqeQygEoPMxG5IECZ6X4
	 3Rkg58haqdzaK5bswTbbz9euj1Yj9V/QHvA1aFwk04goK6nfe9QV5sg0TcgwCW0idwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BQvInx4DLn87mV2xM1w7HvI0Kv5u/x5dQf5BYaQalhk=;
	b=x3JlFy+4xns2T3cXZYH5ByE6QJCwx6/iKNRcaqz10P//z0h/S+pR4ef4BXozjXaXgzSv
	 dCGmGnajr0hKbJWCMWZIj2kBtneqE5sMtM66cJQz4AZGWN0jQGDKSFjWDepvavqvtNt15
	 B0SaR6TgBuTT5iDBX8lLzO0/P0s5/ja3UGwwvlmCYSN4shrh55r5a/y3jNFG+hp/58zrB
	 jVsB8rQY9oXNwTHWN9o1UstpZcoYgihRCBTv1hXENAbB7Tni9Sfz1uKrL/Ajaq7Bbr+wz
	 h7vIJho4Fb1OQkHbN17hbkgBsuFCWlQtzKFfJeHdpJqGVALLon1Z6usTMKDfaZgnMWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q+/eyr34";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F0C606A683
	for <linux-kselftest@vger.kernel.org>; Sat,  2 Jan 2027 04:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F0C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+/eyr34
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33fb4680717so233212eec.1
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 20:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798864776; x=1799469576; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BQvInx4DLn87mV2xM1w7HvI0Kv5u/x5dQf5BYaQalhk=;
        b=Q+/eyr34dCV36K9sX6GzTLKJA1pYkVMUnrtuABaJ4s+BOiqmhJrz31ba7T297lB01k
         +bv9YipkQQDT0225hRFJF7Le68Zkr9CyRy8Aw95921x8TsAXCthajUh5XM6+O0YhNL0Z
         rjqhKlij31WvHm11rE9D1JmnG7lSc8CA4yIrSCPoRLQxHcPR2K5waPm5754Kbz9bdxvS
         IPkvKZnh1tvbklreEviUlcE6rsVW4JuP0Zl3EyAw770OMeGBTXr5ekWKQUt4iCvzvJ9V
         aznNw7U/1Gu1Bns0L12VQoewYzEKERk8xebkqfqcayG3LEeGgJtayjMslbxcBFXvbzwk
         P8Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798864776; x=1799469576;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BQvInx4DLn87mV2xM1w7HvI0Kv5u/x5dQf5BYaQalhk=;
        b=MD5gTdF/6Fy2SM5K2wR9vankvOVXJmS7IxmW8LDuVQFUxduZrqhMGvwCX52eTUiS7c
         5If8zATIQCMhLGyKCZt4lAVGd4/xmXlhla0TuhUubmBX9cnJc4DtHa+228Vhy8/1OMcH
         CSI9Y9KnsDbpT1W1yES+ezz3J1yKOWdcwS+5hzYJcDhILbFgg8E0Ncgkq1fKCtKDsToL
         b4Yl2siUU/aIwuj5nb+5PHIvg6/sHIGmv+jidWH+PJY0ZyEQwa3Zp6meqhXGShI+0cpZ
         aCe8s27A3h8ACH2H5W6fKUz1xPk5ZW8lV5c0ISj9LpnYJ09f2tYQn2daWPxNA4FZvpVk
         M3rQ==
X-Forwarded-Encrypted: i=1; AL+hErH5QrU1oTF614uyAwcMM10vAZVwSstGIxY0qprwDGWpyf6zyFC/wJU+lY2Xoy72Ni8DjwtMFE/i1vbN3D4m0qU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF12fvAwCUDjSGwDFFzNg3pX+n5S1ZCHo/WTQhvf++QgMVVwWIN
	aOnSI34nd4HlhnfbIFnrmcW8fb8xpuk0c2Wl/FyuRR8TmTMVH/Qas/Sq
X-Gm-Gg: AZFdTZfCLYUR+HXVpz8YFg8X7jm7hmte5B5llEoy4C7e/XgOgYLUqL4SumbeeFZBa0E
	mPyCNuFdZPUu15piYoJWQy5dPZ/aP4qosU/F6S90NChxRu3ky0bIFOT563MG6wJrgLKR91Y21FX
	4pW4z/Bnr9gCaN9r81E3kWCH2i7iBS6/W4tG+dqTkWU5L4/gG7QG9JAmHNZRNj4JEJMt4Gacy+I
	frLr0gOfSfHZkX3T0a74iKLYYowuJs746CyDDOKe6cSZ93nx3/w3Nuy8Vx36iYBoQNZFAHPK04X
	ge75cUD88iY9ltxPpmG11KQKEIQeEFhOXFfK0ZnhnQtFceTn/T7URb703rSg+TFBMAvroaCs6DE
	rQRDsfI2sBmv2hRt66+My/q/4u62yjIGMizzP+OVEi/J6aYRDkA/VaLH1Sp6ffDCHp/usILvxg+
	8DD0fcGNjAwuAWilxNWCgPP9lLymI65AeZTq9ykFuumA+A5YnRVNq0POt5tCB+ns9JBjnGKhwFl
	RxEH7tyw2qnpQWVdPFQ5EjCK2uQcqfglRUQEE4+nKsDQutnvbX+i81JnCW2vbyu9R/Eg3nrKACt
	hLvVa3c3CZvZ92MehEN14o/zy76qCjCl6K9HxmEXnPAEmCIN98lURjINapPIaYJbHxXbL516tcO
	lHZ6dFZ4QeCcADz2YYIjlnz5VsLM=
X-Received: by 2002:a05:7300:434b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38b2790a7efmr49482403eec.12.1798864775949;
        Fri, 01 Jan 2027 20:39:35 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm67648468eec.18.2027.01.01.20.39.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 20:39:35 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: John Fastabend <john.fastabend@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	Joanne Koong <joannelkoong@gmail.com>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf 1/2] bpf: Restrict buffer types passed to bpf_dynptr_slice(_rdwr)()
Date: Sat,  2 Jan 2027 12:39:17 +0800
Message-Id: <20270102043918.65126-2-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20270102043918.65126-1-fanjingbo1@gmail.com>
References: <20270102043918.65126-1-fanjingbo1@gmail.com>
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

When a dynptr slice may return the caller-supplied fallback buffer R3
(skb, xdp, and file dynptrs), bpf_dynptr_slice() and
bpf_dynptr_slice_rdwr() return a PTR_TO_MEM slice whose verifier state
associates R0's parent_id solely with the target dynptr's id (plus
packet invalidation flags for skb/xdp dynptrs).  In check_func_args(),
check_reg_type() enforces generic memory register compatibility
(folding PTR_TO_BTF_ID | MEM_ALLOC to PTR_TO_MEM for kfuncs) and
check_mem_size_reg() enforces access permissions and size bounds on
R3, but neither checks whether R3 carries an independent lifetime or
incompatible packet-invalidation tracking.  Note that
bpf_dynptr_slice() can return R3 for read-only file dynptrs, whereas
bpf_dynptr_slice_rdwr() returns NULL at runtime for read-only dynptrs.

Passing a buffer whose lifetime or invalidation semantics differ from
the target dynptr allows the returned slice to lose R3's original
tracking:

- A ringbuf reservation (PTR_TO_MEM | MEM_RINGBUF) or bpf_obj_new()
  allocation (PTR_TO_BTF_ID | MEM_ALLOC) can be released via
  bpf_ringbuf_discard(), bpf_ringbuf_submit(), or bpf_obj_drop() while
  the returned slice remains usable.
- A data slice from a different dynptr (such as a ringbuf dynptr or
  another skb dynptr) has R0's parent_id associated only with the
  target dynptr, leaving the returned slice usable after the backing
  dynptr is released or overwritten.
- A packet pointer or packet slice passed into a non-packet dynptr
  slice loses packet invalidation tracking if packet data changes.

Validate R3 in check_dynptr_slice_buf() whenever
dynptr_slice_may_be_buffer() is true, and document the buffer
restriction in the kfunc comments.  Permit only NULL, plain
PTR_TO_STACK/PTR_TO_MAP_VALUE/PTR_TO_BUF/PTR_TO_CTX pointers without a
separate lifetime ID, packet pointers for packet dynptrs, and
PTR_TO_MEM buffers with compatible type flags and either no separate
lifetime ID or a lifetime ID matching the target dynptr (preserving
slice_buf chaining for slices of the same dynptr).

Because a returned slice register tracks only a single parent_id,
requiring R3's lifetime ID to match the target dynptr conservatively
rejects passing a slice from one dynptr descriptor as the buffer for a
second descriptor, even when both descriptors refer to the same skb or
xdp object; otherwise overwriting or destroying the first descriptor
would fail to invalidate the derived slice.

Found by code inspection.  Verified on bpf/bpf (204d9a62039b) with W=1
builds (GCC 15.2.0 and Clang 21.1.8, 0 warnings) and in a KASAN-enabled
x86_64 QEMU guest using the dynptr_fail verifier selftest suite
(126/126 subtests pass after the fix, vs 120/126 before) plus a
separate runtime BPF_PROG_TEST_RUN check exercising a paged non-linear
skb slice with a ringbuf fallback buffer.  Full test_progs and
non-x86_64 builds were not run.

Fixes: 66e3a13e7c2c ("bpf: Add bpf_dynptr_slice and bpf_dynptr_slice_rdwr")
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
Please consider this fix for stable kernels.

 kernel/bpf/helpers.c  | 10 +++++++
 kernel/bpf/verifier.c | 70 ++++++++++++++++++++++++++++++++++++-------
 2 files changed, 69 insertions(+), 11 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index b35b37ca0..8f8678158 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -3199,6 +3199,11 @@ __bpf_kfunc struct task_struct *bpf_task_from_vpid(s32 vpid)
  * the returned pointer when the program stores to the buffer (helpers and kfuncs
  * may fill it), or returns from the function that has it.
  *
+ * Buffers with independent lifetimes (such as ringbuf reservations,
+ * bpf_obj_new() allocations, or slices of a different dynptr) or incompatible
+ * packet-invalidation tracking cannot be passed as buffer__nullable when the
+ * slice may return the buffer.
+ *
  * Return: NULL if the call failed (eg invalid dynptr), pointer to a read-only
  * data slice (can be either direct pointer to the data or a pointer to the user
  * provided buffer, with its contents containing the data, if unable to obtain
@@ -3291,6 +3296,11 @@ __bpf_kfunc void *bpf_dynptr_slice(const struct bpf_dynptr *p, u64 offset,
  * the returned pointer, and before the comparison with the buffer, as in the
  * example above: after it the compiler may use one pointer in place of the other.
  *
+ * Buffers with independent lifetimes (such as ringbuf reservations,
+ * bpf_obj_new() allocations, or slices of a different dynptr) or incompatible
+ * packet-invalidation tracking cannot be passed as buffer__nullable when the
+ * slice may return the buffer.
+ *
  * Please also note that in the case of skb and xdp dynptrs, bpf_dynptr_slice_rdwr
  * does not change the underlying packet data pointers, so a call to
  * bpf_dynptr_slice_rdwr will not invalidate any ctx->data/data_end pointers in
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 03817f2f7..f4aacb2eb 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -16621,6 +16621,62 @@ bool bpf_obj_free_runs_dtor(const struct btf *btf, u32 btf_id)
 					    BPF_GRAPH_ROOT | BPF_KPTR_REF | BPF_KPTR_PERCPU);
 }
 
+static int check_dynptr_slice_buf(struct bpf_verifier_env *env,
+				  struct bpf_call_arg_meta *meta,
+				  struct bpf_reg_state *buf)
+{
+	bool dynptr_is_pkt = meta->dynptr.type == BPF_DYNPTR_TYPE_SKB ||
+			     meta->dynptr.type == BPF_DYNPTR_TYPE_XDP;
+	u32 buf_id;
+
+	if (bpf_register_is_null(buf))
+		return 0;
+
+	buf_id = reg_lifetime_id(env, buf);
+
+	switch (base_type(buf->type)) {
+	case PTR_TO_STACK:
+		if (!(type_flag(buf->type) & ~PTR_MAYBE_NULL) && !buf_id) {
+			meta->slice_buf.frameno = buf->frameno;
+			meta->slice_buf.off = reg_smin(buf);
+			meta->slice_buf.size = reg_smax(buf) - reg_smin(buf) +
+					       meta->arg_constant.value;
+			return 0;
+		}
+		break;
+	case PTR_TO_MAP_VALUE:
+	case PTR_TO_BUF:
+	case PTR_TO_CTX:
+		if (!(type_flag(buf->type) & ~PTR_MAYBE_NULL) && !buf_id)
+			return 0;
+		break;
+	case PTR_TO_PACKET:
+	case PTR_TO_PACKET_META:
+		if (!(type_flag(buf->type) & ~PTR_MAYBE_NULL) &&
+		    dynptr_is_pkt && !buf_id)
+			return 0;
+		break;
+	case PTR_TO_MEM:
+		if ((type_flag(buf->type) &
+		     ~(PTR_MAYBE_NULL | DYNPTR_TYPE_FLAG_MASK)) ||
+		    (reg_is_dynptr_slice_pkt(buf) && !dynptr_is_pkt))
+			break;
+		if (buf_id && buf_id != meta->dynptr.id) {
+			verbose(env, "R3 lifetime does not match dynptr for slice buffer\n");
+			return -EINVAL;
+		}
+		/* a slice is the buffer of the next one */
+		meta->slice_buf = buf->buf;
+		return 0;
+	default:
+		break;
+	}
+
+	verbose(env, "R3 type=%s is not allowed as dynptr slice buffer\n",
+		reg_type_str(env, buf->type));
+	return -EINVAL;
+}
+
 static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 			    int *insn_idx_p)
 {
@@ -16934,17 +16990,9 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 	if ((is_kfunc_call(&meta, special_kfunc_list[KF_bpf_dynptr_slice]) ||
 	     is_kfunc_call(&meta, special_kfunc_list[KF_bpf_dynptr_slice_rdwr])) &&
 	    dynptr_slice_may_be_buffer(meta.dynptr.type)) {
-		struct bpf_reg_state *buf = &regs[BPF_REG_3];
-
-		if (buf->type == PTR_TO_STACK) {
-			meta.slice_buf.frameno = buf->frameno;
-			meta.slice_buf.off = reg_smin(buf);
-			meta.slice_buf.size = reg_smax(buf) - reg_smin(buf) +
-					      meta.arg_constant.value;
-		} else if (base_type(buf->type) == PTR_TO_MEM) {
-			/* a slice is the buffer of the next one */
-			meta.slice_buf = buf->buf;
-		}
+		err = check_dynptr_slice_buf(env, &meta, &regs[BPF_REG_3]);
+		if (err)
+			return err;
 	}
 
 	/* bpf_throw() is never called. The frame is cancelled here, see unwind_frame(). */
-- 
2.53.0

