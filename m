Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796461810;
	b=BbuPAWH1nf3/VrayPUo0avhOOVJa26BALZfD3VKQB7fDZ9mgU0EHxnKg3lU0uPH62wLq
	 A350acQRr+YnymttitATxsCaDWHxxb1uuthWkAa0uvq/0lGUIjlqAScVe8nuWXoPxp1GU
	 p2zLUPU1zblQ9rWzRMRx88vYL2cpMKDMk0dyjtymNwKJYVE5/eJeKd6x8XruDR1k90NZO
	 J9Fpz/0jFIXLzNtbQ5Vc3hwH5PJSNrj8VcJJc7KGZ6/mY7DnP2s5TZ5SOK4DQdnGwBg1T
	 23tJKc36xZAi2FX87Xcax4M+VmSGBPusjj8gDsg02XLJYSgPC8Rc1e1KKsg2UIENw0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796461810;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rk9zwRlTttBksi4lOeqqtwUyRt/yXdNlWvFDcE93ho0=;
	b=sMIUvvVOm9e3ugCwl9mkNGXnu+JwbscxcWT4UsSvzj1xDwH6bTo3jTa+T6SFQcYKp6pm
	 h+21TG4fI9ZlbPIcDzX6ejcNv42zCq2G6G0ds0GQQzrXZZUCtpWfxOoTt8YYGY5VKTzyF
	 YM5KReSUwcjwmGYmpovTVuReNbZEdHe/Kkbyw8yZ3qmZy2UbopFd1IIWB7p7DTZSUtvaQ
	 QGbX4r1oPSUtizv+oaksJKz59FPblpc3V0kZNSf6ICN/g7jGRxhR7DL6SEDbxqmBouHwA
	 IlmEoPL+j2U79pDVN4zoF4JdF/5yx36SNK+ktx6uUCqCdjEG/7pOuVe+GW8SqWJppWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=ubuntu.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17798606A322
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 09:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17798606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=ubuntu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386c71feeeaso2222063eec.0
        for <linux-kselftest@vger.kernel.org>; Sat, 05 Dec 2026 01:10:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796461809; x=1797066609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rk9zwRlTttBksi4lOeqqtwUyRt/yXdNlWvFDcE93ho0=;
        b=DRG3bZk6lSCh0dcmFZlUBG6yx2eJVWomvda+HFufJwhP/FYpYES4p9PovaDMKiyRne
         Rxk0VVcsMrexpIEgL8vPoGC9DZq8UUB6w6zzQHsUGP7cHjsy3C1vZu7ppVcuryIrwtN/
         AFbqPqGHfEi0ATz1pwHx4j+69bOpw0Rn7qu26TPquCgpFMJF4f2sfT8RFw63nqEktXpe
         USKB8JVg7JioG/tCoO8XnM/QvzTewPf7wM7bLi8Aj4HQMFuA50mjqM4+IMpO2A9nFWk6
         LlZ19H9SRl+zaA4JhpXg4s+unRW/I+VbleCVNzht30Hg5ti2CBjvQV2dpxD41MMG/1VF
         q8MA==
X-Forwarded-Encrypted: i=1; AL+hErF0FKYZLekCc2kU14bxi2uQi/cntnqtuPl9CyHLOG/BOrrBwqpgot9Z1BkwtyyFXArITz0CnvH7f1NBuVN01HA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeaUsBw+jfbtrYbjts3klZpd2D2vT7D7QSoVuWcwKvjo/uG4su
	wNb6nmooYCXsXOnAhBPifacr/ellWdtoj1saOZXBrY9KPVppT1wEp8t/
X-Gm-Gg: AZFdTZc0so7AvwdlwKeHYx5gawjqC6PmtOrOAbNjrJAvgLYynHyUmllaGHJ7PEOjbjF
	FpE9IK9+QjPVt/js3632K0pZmTYW71YcB39ZzbXb3YVdmVUpMLYGLK5lx5PqnZ1/FKVt1zGgZi7
	8KOyjtAF+4IQeH1FFER3yWUQhzoyM7c4vurZeJKP1tMS1ND8I/Sk6PbLAPqgz+Gynl/uM2mxEDq
	ZkMq8A1hD0AsZ/vldYLWtsN1n0KgBhJab0Objs4xadbbBSP2QS0yhWY39U5NtlYxglq0kQ70sET
	3mEnoxuPZNMyc1kCy1TaiHrt37HpZmV/DfCzs+ko+NKBEoX7fjrHUAipBieHM3r4CXbDOrDKxF6
	zgRBgSuePJkZh8vL8Q+riqk9+yXMv9EKPeVPdffmmBdK0EO+h2LnPYy+MQ7V8JK/h18Gn7rFEf5
	TRnpx9K2H5FbDLcS+RiFY/QzS8Xzc2mKE6Scxyf5Ir2CPPGeEBNAVRxgRPORik1z/1aQqAlrq0a
	/FKVSnbJ/Q0/q/FPNLOESYpXSHkbujQ9Upn2X1UYzUXyu5zB7LtJ+dHtspJ82mx7lFdwiWNO4sw
	0MHbE2enbDNwisGbceKFsd7CSJe0ZCq3Ct6Z+Hvw
X-Received: by 2002:a05:7300:d10a:b0:386:b896:319c with SMTP id 5a478bee46e88-387522101a7mr4421290eec.35.1796461809229;
        Sat, 05 Dec 2026 01:10:09 -0800 (PST)
Received: from x1c.tail178f29.ts.net ([2406:7400:bb:fb44:feef:834d:2032:98d5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm18481629eec.3.2026.12.05.01.10.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:10:08 -0800 (PST)
From: Pragyansh Chaturvedi <r41k0u@ubuntu.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	varunrmallya@gmail.com,
	kc@kcsrk.info,
	yonghong.song@linux.dev,
	memxor@gmail.com,
	ngs@cse.iitm.ac.in,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Pragyansh Chaturvedi <r41k0u@ubuntu.com>
Subject: [PATCH bpf 1/2] bpf: Give a raw_tp test_run program the largest context when it does tail calls
Date: Sat,  5 Dec 2026 14:39:33 +0530
Message-ID: <20261205090934.3813585-1-r41k0u@ubuntu.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axPUDKyHAFXUXdp_@x1c>
References: <axPUDKyHAFXUXdp_@x1c>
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

BPF_PROG_RUN for RAW_TRACEPOINT compares ctx_size_in with the
max_ctx_offset of the program that it runs. The target of a tail call
gets the same context:

  first:   bpf_tail_call(ctx, ...)      max_ctx_offset 0, ctx_size_in 8
  target:  r0 = *(u64 *)(ctx + 96)      out of bounds

The target is not known before the run. Pad the copy of the context
with zeros up to U16_MAX, no program can use more.

This is the raw_tp instance of commit 08c987904970 ("bpf: Give a
syscall program the largest context when it does tail calls"), which
applied the same fix to the syscall test_run path only. With KASAN
and BPF_JIT_KASAN the raw_tp path reports:

  BUG: KASAN: slab-out-of-bounds in bpf_prog_..._target+0x2a/0x259
  Read of size 8 at addr ffff88810486a818 by task rawtp_chain_leak/285
   bpf_prog_..._target+0x2a/0x259
   __bpf_prog_test_run_raw_tp+0x5b8/0x900
   bpf_prog_test_run_raw_tp+0x42f/0x7e0
  The buggy address belongs to the cache memdup_user-8 of size 8

The copy is accounted now. It comes from kmalloc-cg or vmalloc, not
from the caches of memdup_user().

Fixes: 04fd61ab36ec ("bpf: allow bpf programs to tail-call other bpf programs")
Signed-off-by: Pragyansh Chaturvedi <r41k0u@ubuntu.com>
---
 net/bpf/test_run.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/net/bpf/test_run.c b/net/bpf/test_run.c
index 8b8c4e9ded9..31c4c656d39 100644
--- a/net/bpf/test_run.c
+++ b/net/bpf/test_run.c
@@ -782,6 +782,7 @@ int bpf_prog_test_run_raw_tp(struct bpf_prog *prog,
 	__u32 ctx_size_in = kattr->test.ctx_size_in;
 	struct bpf_raw_tp_test_run_info info;
 	int cpu = kattr->test.cpu, err = 0;
+	u32 size = ctx_size_in;
 	int current_cpu;
 
 	/* doesn't support data_in/out, ctx_out, duration, or repeat */
@@ -804,10 +805,18 @@ int bpf_prog_test_run_raw_tp(struct bpf_prog *prog,
 	if (prog->sleepable && (kattr->test.flags & BPF_F_TEST_RUN_ON_CPU))
 		return -EINVAL;
 
-	if (ctx_size_in) {
-		info.ctx = memdup_user(ctx_in, ctx_size_in);
-		if (IS_ERR(info.ctx))
-			return PTR_ERR(info.ctx);
+	/* the target of a tail call can use that much */
+	if (prog->aux->tail_call_reachable)
+		size = max_t(u32, size, U16_MAX);
+
+	if (size) {
+		info.ctx = kvzalloc(size, GFP_KERNEL_ACCOUNT | __GFP_NOWARN);
+		if (!info.ctx)
+			return -ENOMEM;
+		if (copy_from_user(info.ctx, ctx_in, ctx_size_in)) {
+			err = -EFAULT;
+			goto out;
+		}
 	} else {
 		info.ctx = NULL;
 	}
@@ -842,7 +851,8 @@ int bpf_prog_test_run_raw_tp(struct bpf_prog *prog,
 	    copy_to_user(&uattr->test.retval, &info.retval, sizeof(u32)))
 		err = -EFAULT;
 
-	kfree(info.ctx);
+out:
+	kvfree(info.ctx);
 	return err;
 }
 
-- 
2.53.0

