Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798864782;
	b=DQjsMM1miZLdB65Pik6Vms7ZLpkAOmRt5SWPWvdTighO3cDXmAnPpAmSxgJ1TQ8pkQyF
	 8w7go5XvVzTIBhZ1tPB9Db7zKuD03Fz0bSKDo1X/sWAYc6nJbRg5z6Akalu3Ydm+jrd3T
	 xxhBSEWXPxtyq7WjTdAEOlQtT7bPRpH2Fpmsjuayy7BZDu9qhxz7b1ueXZR/6zPCCkYEZ
	 dAMTvh0RpiP0uMvdMk+AgvaaFa1FLB5Hf/Oy2M3FimlbKr5PJFe8UfmXNII//QF4sqoTb
	 doxXR2nEi2lb046IsPZTlv8V2hXN1jdlmNG42nWJIz3JeiF2zzZuNGrnNSI9TuxRX1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Yp6+H1qZQRTngMmNa1sDp7+tbHhVSgrKaZLTkuxoJo=;
	b=4uaEVybyY3il9n9RWhzdfTeq1ZWMeiLa33z+stgJibqBbPpcApWM+1BnyNTWuoM+FYs3
	 ggXYREGBpC4vamfV3mrNqQ0uuJio1/qE2RfndTOlq63sNwGe4gsRBAirHoCn2vtG/2RGk
	 wqOvsdoe4kjl8ugCuWv2+HdV1f7LPQI4igyRLvze4CKngprsBh9SM/aHo8Ip8sK9xEprn
	 6yvRxM+HjGu2g3n3F7wq+a1owGMQxvuQu6lPhQxaleAGVWb4EHj1od7vmUBLxoTd625sz
	 ewxDGj0KialI6W9fp6+0XQFit3ritEPQRslt8xZWny/ks87WVeZjGCknUvWCOzIsUyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnZH5+Ed;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC77B606A31F
	for <linux-kselftest@vger.kernel.org>; Sat,  2 Jan 2027 04:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC77B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnZH5+Ed
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38aa42d64daso15479868eec.0
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 20:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798864781; x=1799469581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Yp6+H1qZQRTngMmNa1sDp7+tbHhVSgrKaZLTkuxoJo=;
        b=SnZH5+EdO9fNK+uxO34oxLvlVcZkcXPLPN3P0/2Gi+xUBYsxV+6O23OnC6ruQ0iEIc
         yzKYYYvrelB9N0R0LWM5szTu1ZWQZYjKEdoh2NmPVS4iudm1K73EQQa5VeuPHCNdF3yT
         wL2UoP7NoXFNq6KN2LY5PNbjoz70howKEN04OsV6ECiyoKyUDNmR46/cgOEVpUD9WhHG
         jquITU7KxbvtZY1vvE2+phmiTUh5/SB0ZcvgC+rSErBZQHlRgQAwDFdcMpBPksBN/VSK
         Z106T224K7f8vZs88tOvVVWutL7QXmWBykYHde4hZZuQmo8QnVtFqXrgU27PlRHkKsAA
         aptQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798864781; x=1799469581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Yp6+H1qZQRTngMmNa1sDp7+tbHhVSgrKaZLTkuxoJo=;
        b=ZTPSUeJqWkOUALIICWWUVFhKMO9UaQbJig/TP9m3Rd8Dpi6iLJ1/C9ULZuxIXbKGOj
         ummGO4bW4iNPZV3KTTv+4QxmsMiyywpxoOYPgVYkxgVdFbmaQCvud4g7/Hs9/1GyZWzZ
         XcW3w66qWgQA+WdcGuAvQl7+m18vqJ57CKLSJLgSOHIrkQzx6cza1aTtBJqtkcouVc60
         S/6mwZFg/0vNRPgt3TaREbyJwwCjWuzLc537yLUhz82EcZCKf/tv6cBN9iOEoBt+3wmY
         oTzSWQ0URY5b+3N1Lvvdv3+FW3npxxnOp1ZslJuGhG7TLTMwnbXBwYmMLTMiVKKu3jyo
         qTGg==
X-Forwarded-Encrypted: i=1; AL+hErF99rF5k0vaSRS9HWngYs8phSqwZZxmNcWIRk6k54icdyFq6TNaOE5GsFbTsRpppGSZRFTEjxN0XlYfaK4VGyQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXJiinlNDDQC7F8CbRuqdi5W096IJSHTvXwtM8jjqXDrcw6/Ha
	UyuHi0E/OPoPpzOpwDpHQy/kgPLxhrDOrSFEmo0Ue+phtrjArXtocWSW
X-Gm-Gg: AZFdTZf90Xh5EJ5kddxRA1kSCUXQh0oqMu8ApacPTIK5U5QX2d42cP4xnpfCDqprgre
	76LJ8boYbx3ju3w21E0kUYUFXDoPyVjfgq1QDI2lGLkiXE5NjUDwfHQTKK89GWYhQT1FiNLZQh8
	nzc+aPYAcewayAFHj9OUeEiwa5jzy0gt555jHYLabPO2r+VcByurtB0w9pITWS6lVaHizC74DAC
	6cVwN9IeWwxIWBSPPmQ7KH25G0uEDxObB0byDbsj/HHLbx2VgmQJ8aF7nm4Wz5h95b67E4YEARC
	RXsQ7jZJiLVuuxp239I2iQJa/uLmw4zxFFZWTQzUx9XzMoFh2C5OnS5a8B6razVv5Md6O70tHEu
	b3NA6+do7mMBDhhTuQ43kT5ZfWdLrEfRO7ve5ay3BoAtUzMc1HyT8K6bWdQ4vBcvaiSZrEe8UQj
	AVoofNvg9OU7Twl/wemvT+GLx/26lAFTdAZ90qeJMvn2uqOc+0k0ydfzxu39/KSElcOvpOqp5bT
	GJYhQMdBDvTNTBrpSDi/V1wj1ojWfhGOfBYrcUwBZFsG4JvTELML7Dfvyt+BUIsQP7U8ALv9eXE
	KjlunnnJqQM02BJ7sOjeabLPYB1bGEUZ0SL3b71U1HQRuI24/gyyqGwZFTIJS36C8WsttwOxYJQ
	bzhYPDrRuA7FyRWp8Czro+51YEBg=
X-Received: by 2002:a05:693c:37cb:b0:38d:6a0e:32d4 with SMTP id 5a478bee46e88-38d6a0e3492mr18294371eec.31.1798864780882;
        Fri, 01 Jan 2027 20:39:40 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm67648468eec.18.2027.01.01.20.39.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 20:39:40 -0800 (PST)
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
Subject: [PATCH bpf 2/2] selftests/bpf: Test buffer types passed to bpf_dynptr_slice(_rdwr)()
Date: Sat,  2 Jan 2027 12:39:18 +0800
Message-Id: <20270102043918.65126-3-fanjingbo1@gmail.com>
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

Add load-time verifier selftests in progs/dynptr_fail.c covering
fallback buffer validation for bpf_dynptr_slice() and
bpf_dynptr_slice_rdwr():

- Reject ringbuf reservations passed to bpf_dynptr_slice(),
  bpf_dynptr_slice_rdwr(), and file dynptr slices.
- Reject data slices from a ringbuf dynptr or another skb dynptr whose
  lifetime does not match the target dynptr.
- Reject bpf_obj_new() allocations passed as a slice buffer.
- Accept map values, chained slices of the same dynptr, and direct
  packet pointers for packet dynptrs.

Compiled dynptr_fail.bpf.o with clang -Wall -Werror
-Wno-compare-distinct-pointer-types and ran all 126 dynptr_fail
subtests via test_loader.c in QEMU on bpf/bpf (204d9a62039b): before
patch 1, all 6 new negative tests unexpectedly load (120/126 pass);
after patch 1, all 126/126 pass.

Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 .../testing/selftests/bpf/progs/dynptr_fail.c | 205 ++++++++++++++++++
 1 file changed, 205 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/dynptr_fail.c b/tools/testing/selftests/bpf/progs/dynptr_fail.c
index 186be986d..1f85eed07 100644
--- a/tools/testing/selftests/bpf/progs/dynptr_fail.c
+++ b/tools/testing/selftests/bpf/progs/dynptr_fail.c
@@ -7,6 +7,7 @@
 #include <linux/bpf.h>
 #include <bpf/bpf_helpers.h>
 #include <bpf/bpf_tracing.h>
+#include <bpf/bpf_core_read.h>
 #include <linux/if_ether.h>
 #include "bpf_misc.h"
 #include "bpf_kfuncs.h"
@@ -1559,6 +1560,210 @@ int slice_buf_dynptr_arg(struct __sk_buff *skb)
 	return slice_buf_global(&ptr);
 }
 
+struct slice_buf_obj {
+	__u64 data;
+};
+
+int bpf_dynptr_file_discard(struct bpf_dynptr *ptr) __weak __ksym;
+void *bpf_obj_new_impl(__u64 local_type_id, void *meta) __weak __ksym;
+void bpf_obj_drop_impl(void *kptr, void *meta) __weak __ksym;
+
+/* A ringbuf reservation cannot be passed as a dynptr slice fallback buffer */
+SEC("?tc")
+__failure __msg("R3 type=ringbuf_mem is not allowed as dynptr slice buffer")
+int slice_buf_ringbuf(struct __sk_buff *skb)
+{
+	struct bpf_dynptr ptr;
+	__u64 *rb, *p;
+
+	rb = bpf_ringbuf_reserve(&ringbuf, sizeof(*rb), 0);
+	if (!rb)
+		return SK_DROP;
+
+	bpf_dynptr_from_skb(skb, 0, &ptr);
+	p = bpf_dynptr_slice(&ptr, 0, rb, sizeof(*rb));
+	if (p)
+		val = *p;
+	bpf_ringbuf_discard(rb, 0);
+	return SK_PASS;
+}
+
+SEC("?tc")
+__failure __msg("R3 type=ringbuf_mem is not allowed as dynptr slice buffer")
+int slice_buf_ringbuf_rdwr(struct __sk_buff *skb)
+{
+	struct bpf_dynptr ptr;
+	__u64 *rb, *p;
+
+	rb = bpf_ringbuf_reserve(&ringbuf, sizeof(*rb), 0);
+	if (!rb)
+		return SK_DROP;
+
+	bpf_dynptr_from_skb(skb, 0, &ptr);
+	p = bpf_dynptr_slice_rdwr(&ptr, 0, rb, sizeof(*rb));
+	if (p)
+		*p = 1;
+	bpf_ringbuf_discard(rb, 0);
+	return SK_PASS;
+}
+
+/* A data slice from a ringbuf dynptr cannot be used as a slice buffer for another dynptr */
+SEC("?tc")
+__failure __msg("R3 lifetime does not match dynptr for slice buffer")
+int slice_buf_ringbuf_dynptr(struct __sk_buff *skb)
+{
+	struct bpf_dynptr skb_ptr, rb_ptr;
+	__u64 *rb_data, *p;
+
+	if (bpf_ringbuf_reserve_dynptr(&ringbuf, sizeof(*rb_data), 0, &rb_ptr)) {
+		bpf_ringbuf_discard_dynptr(&rb_ptr, 0);
+		return SK_DROP;
+	}
+
+	rb_data = bpf_dynptr_data(&rb_ptr, 0, sizeof(*rb_data));
+	if (!rb_data) {
+		bpf_ringbuf_discard_dynptr(&rb_ptr, 0);
+		return SK_DROP;
+	}
+
+	bpf_dynptr_from_skb(skb, 0, &skb_ptr);
+	p = bpf_dynptr_slice_rdwr(&skb_ptr, 0, rb_data, sizeof(*rb_data));
+	if (p)
+		*p = 1;
+	bpf_ringbuf_discard_dynptr(&rb_ptr, 0);
+	return SK_PASS;
+}
+
+/* A slice from one skb dynptr cannot be used as the buffer for a different skb dynptr */
+SEC("?tc")
+__failure __msg("R3 lifetime does not match dynptr for slice buffer")
+int slice_buf_other_dynptr(struct __sk_buff *skb)
+{
+	struct bpf_dynptr ptr1, ptr2;
+	__u64 buf = 0, *s1, *s2;
+
+	bpf_dynptr_from_skb(skb, 0, &ptr1);
+	bpf_dynptr_from_skb(skb, 0, &ptr2);
+
+	s1 = bpf_dynptr_slice_rdwr(&ptr1, 0, &buf, sizeof(buf));
+	if (!s1)
+		return SK_DROP;
+
+	s2 = bpf_dynptr_slice_rdwr(&ptr2, 0, s1, sizeof(buf));
+	if (!s2)
+		return SK_DROP;
+
+	*s2 = 1;
+	return SK_PASS;
+}
+
+/* A bpf_obj_new() allocation cannot be passed as a dynptr slice fallback buffer */
+SEC("?tc")
+__failure __msg("R3 type=ptr_ is not allowed as dynptr slice buffer")
+int slice_buf_alloc_obj(struct __sk_buff *skb)
+{
+	struct slice_buf_obj *obj;
+	struct bpf_dynptr ptr;
+	__u64 *p;
+
+	obj = bpf_obj_new_impl(bpf_core_type_id_local(struct slice_buf_obj), NULL);
+	if (!obj)
+		return SK_DROP;
+
+	bpf_dynptr_from_skb(skb, 0, &ptr);
+	p = bpf_dynptr_slice_rdwr(&ptr, 0, obj, sizeof(*obj));
+	if (p)
+		*p = 1;
+	bpf_obj_drop_impl(obj, NULL);
+	return SK_PASS;
+}
+
+/* A file dynptr slice also rejects ringbuf memory as its fallback buffer */
+SEC("?lsm.s/file_open")
+__failure __msg("R3 type=ringbuf_mem is not allowed as dynptr slice buffer")
+int BPF_PROG(slice_buf_file_ringbuf, struct file *file)
+{
+	struct bpf_dynptr ptr;
+	__u64 *rb, *p;
+
+	rb = bpf_ringbuf_reserve(&ringbuf, sizeof(*rb), 0);
+	if (!rb)
+		return 0;
+
+	bpf_dynptr_from_file(file, 0, &ptr);
+	p = bpf_dynptr_slice(&ptr, 0, rb, sizeof(*rb));
+	if (p)
+		val = *p;
+	bpf_ringbuf_discard(rb, 0);
+	bpf_dynptr_file_discard(&ptr);
+	return 0;
+}
+
+/* A map value is allowed as a dynptr slice fallback buffer */
+SEC("?tc")
+__success
+int slice_buf_map_value(struct __sk_buff *skb)
+{
+	struct bpf_dynptr ptr;
+	__u32 key = 0;
+	__u64 *map_val, *p;
+
+	map_val = bpf_map_lookup_elem(&array_map4, &key);
+	if (!map_val)
+		return SK_DROP;
+
+	bpf_dynptr_from_skb(skb, 0, &ptr);
+	p = bpf_dynptr_slice_rdwr(&ptr, 0, map_val, sizeof(*map_val));
+	if (!p)
+		return SK_DROP;
+
+	*p = 1;
+	return SK_PASS;
+}
+
+/* Chaining slices of the same dynptr is allowed */
+SEC("?tc")
+__success
+int slice_buf_same_dynptr(struct __sk_buff *skb)
+{
+	struct bpf_dynptr ptr;
+	__u64 buf = 0, *s1, *s2;
+
+	bpf_dynptr_from_skb(skb, 0, &ptr);
+	s1 = bpf_dynptr_slice_rdwr(&ptr, 0, &buf, sizeof(buf));
+	if (!s1)
+		return SK_DROP;
+
+	s2 = bpf_dynptr_slice_rdwr(&ptr, 0, s1, sizeof(buf));
+	if (!s2)
+		return SK_DROP;
+
+	*s2 = 1;
+	return SK_PASS;
+}
+
+/* A direct packet pointer is allowed as a slice buffer for a packet dynptr */
+SEC("?tc")
+__success
+int slice_buf_pkt(struct __sk_buff *skb)
+{
+	void *data = (void *)(long)skb->data;
+	void *data_end = (void *)(long)skb->data_end;
+	struct bpf_dynptr ptr;
+	__u64 *p;
+
+	if (data + sizeof(*p) > data_end)
+		return SK_PASS;
+
+	bpf_dynptr_from_skb(skb, 0, &ptr);
+	p = bpf_dynptr_slice(&ptr, 0, data, sizeof(*p));
+	if (!p)
+		return SK_DROP;
+
+	val = *p;
+	return SK_PASS;
+}
+
 /* Read-only skb data slice is invalidated on write to skb metadata */
 SEC("?tc")
 __failure __msg("invalid mem access 'scalar'")
-- 
2.53.0

