Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713763;
	b=XNEJNESr9tPIjUhMhhwsvVaZHeMRdH/DvddN79DpfmbkyzKxRL6W2DYd3yO/4ClxVuRA
	 YIprotx0e/DKtceLT+84TyZEH/7dIfsulawIEv3/cE58p4wC6Z/kdQVBlDmO0MoeViUom
	 kRot/NxpWudDy6OSx6rqXhX+ENA+t57pi7LqPgJYf/15oacwTwN9FgH9on2plimsv2w1N
	 cYcoO/K0xG4PRSo4DRMvsz2vQ/c8NJeHIbGd/80Tl3qEszTKhNKg85Onqm2QzbPmSVbmA
	 3uVzFhvhYDyhKQTc0VwUhWm8oDBvNawxNzH8myw87+qRe99B/JDMyOuyVxNcu0EaMwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713763;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GIFqHN7KYS1HdXRm7tZTyiJceSOiffg5jIMJLrl+ExQ=;
	b=J5K4Mw7wAJB5gjd+NmKeLlLRTBr2uKxulVtEG8lbLYtu3MwLnlzbe7iK4rEOiUDSGxl+
	 ZG0r+uYn5vzB1JYMd59sWBpj2hsLEq0rzFsPg7b7S0cfsoTGOVaemjZ0wsmxLGhMPP6za
	 BCzm9WYmvEe91CnA6ZknlTwkCwaXEk1uNbC+lvPJ9X9Z2QU2toIw+V+S1RooT+KPvZzwV
	 xYcJPzAEIm8bJklLZq4HhOpmTqNL04OSoie+5Kfwv3L3JEPkpwYncidL9/OaCfaJIyPoH
	 6evNMRpHYFTX5RZodulMuQzomav5Ip548yE4bgNilBtf9PcBerpeTfFQr7LHN5CoTCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=ubuntu.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB87606A681
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 07:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBB87606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=ubuntu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso7517544eec.0
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 23:09:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713762; x=1797318562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GIFqHN7KYS1HdXRm7tZTyiJceSOiffg5jIMJLrl+ExQ=;
        b=rcGE6VS4DXYLKEyc+uMvfalvInWU8FnYCTQo2m6wPwyLJpb2rauNTSi8w5qMRjmMEY
         dj4Fug+WDXYeUGQwjsmxkYQe5oQhJy71NXnsAvmJ70hyDfJxmcz1447kIRsWMig55dH1
         PezQFZq+Np0THm2uBPLFigN+w9Bo2XyXMsGKStQ31ymOatlT+KkEBapn+MERAxFOMJ8P
         Zq+zqmc5N6gC9aUlrQWXIdANus2w07ICr8pX+dn4EvRcrFpjVSRyGQgf8M5rYW+K0CYK
         d20dylI3KGZXJcsXJ85OltLFlqPpUra4i6RonINitVC0Z7nd5yMKy5vaH4zPSfjvgufc
         sx5g==
X-Forwarded-Encrypted: i=1; AL+hErGIUonXUqoYiHSn4H8E2z6fsGUCmjrMTaw56askAyS5ruta3qSGNC95FifKGeiNINtP5ZQxch7AE8voXXnfBkE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0pLrXcy5vjD+WUkvDb6raaiJi464clO13gDsvOJf0OV6N8bJz
	7cTgpErn3LN9T4JIa8hOk1KjwaDBYUyavLPV+OwlWaXNeOUi4kYFGo1U
X-Gm-Gg: AZFdTZcyakafdRWHJRsjXppY6owwpOMk1FI5IOi1q7adZ57Ye5j8+tOegbHXm4GLhcV
	xuYOSWsmtM4ypciVBuDutAmvfJTTHHyJJ7bpqwQ0oOeI7b9OOk3KEAGzTCkcTakOZ8reNjH1AFr
	oXwQ1vE8beLdPyxnql+IpdaTEZADgDVWyOYIypJc/VsOHm5y7tryTpiS/XYPBAgR70bmGd3dsco
	KTl14qrNlla/XdyB23JPb2DQITGHHm4wWxa50ILRd10ZB6RzR+OtY7brc2mz05StBEp8IgDvSby
	XgeKqe2/P4RvoFdlkaIe7B6xRG98a5WUaLUSQBgGOBkG5dMEatlA2ey2cCDjsu9w1dwiLA9/5bB
	3r9BNztxdBNLmwKcVGGtnayu/IrFIVYta0tLBPhwtB0wyfPWdy6nz1KSNCwj0lLZulF6cXCb3pn
	AfR6k/GvtHjXVL8nB13VlFvyd8WxG9tPhQcYoBSL6zt6oZeCzZXIQqxoKyIGpsZ5EnciGDCxUzf
	ZoKa3Aa79Or+OcW5tVqXchRDACZyFtFE7rbP8T1Cow+WupwXx7VbKNH+BobwX1L0gcV5eLkXbKc
	fsoMYogCf8QvHQ==
X-Received: by 2002:a05:7301:618b:10b0:386:cef4:1ffc with SMTP id 5a478bee46e88-3875215e1abmr11743115eec.12.1796713761798;
        Mon, 07 Dec 2026 23:09:21 -0800 (PST)
Received: from x1c ([103.158.43.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm49652858eec.27.2026.12.07.23.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:09:21 -0800 (PST)
From: Pragyansh Chaturvedi <r41k0u@ubuntu.com>
To: bpf@vger.kernel.org
Cc: varunrmallya@gmail.com,
	kc@kcsrk.info,
	ngs@cse.iitm.ac.in,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	yonghong.song@linux.dev,
	memxor@gmail.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Pragyansh Chaturvedi <r41k0u@ubuntu.com>
Subject: [PATCH bpf v2 1/2] bpf: Back the full raw_tp context in test_run
Date: Tue,  8 Dec 2026 12:39:04 +0530
Message-ID: <20261208070905.128385-2-r41k0u@ubuntu.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208070905.128385-1-r41k0u@ubuntu.com>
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
  target:  r0 = *(u64 *)(ctx + 88)      out of bounds

The target is not known before the run, and the tail_call_reachable
flag of the entry program does not fully account for who can reach
the ctx: a freplace extension that contains a tail call can attach to
a raw_tp program that has none (bpf_tracing_prog_attach() rejects that
combination for SYSCALL targets only). With ctx_size_in 0 the entry
even runs with a NULL ctx.

Allocate MAX_BPF_FUNC_ARGS zeroed u64 slots (the raw_tp verifier
limit, see bpf_tracing_ctx_access()) unconditionally. The first
ctx_size_in bytes come from userspace; the remaining bytes up to the
limit are zero. Empty input keeps its old semantics: ctx_in is not
touched.

With KASAN and BPF_JIT_KASAN the unpatched kernel reports:

  BUG: KASAN: slab-out-of-bounds in bpf_prog_..._target+0x2a/0x259
  Read of size 8 at addr ffff88810486a818 by task rawtp_chain_leak/285
   bpf_prog_..._target+0x2a/0x259
   __bpf_prog_test_run_raw_tp+0x5b8/0x900
   bpf_prog_test_run_raw_tp+0x42f/0x7e0
  The buggy address belongs to the cache memdup_user-8 of size 8

The copy is accounted now. It comes from kmalloc-cg, not from the
caches of memdup_user().

Fixes: 1b4d60ec162f ("bpf: Enable BPF_PROG_TEST_RUN for raw_tracepoint")
Signed-off-by: Pragyansh Chaturvedi <r41k0u@ubuntu.com>
---
 net/bpf/test_run.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/net/bpf/test_run.c b/net/bpf/test_run.c
index 8b8c4e9ded9..3479d6bf177 100644
--- a/net/bpf/test_run.c
+++ b/net/bpf/test_run.c
@@ -782,6 +782,7 @@ int bpf_prog_test_run_raw_tp(struct bpf_prog *prog,
 	__u32 ctx_size_in = kattr->test.ctx_size_in;
 	struct bpf_raw_tp_test_run_info info;
 	int cpu = kattr->test.cpu, err = 0;
+	__u64 *ctx;
 	int current_cpu;
 
 	/* doesn't support data_in/out, ctx_out, duration, or repeat */
@@ -804,13 +805,18 @@ int bpf_prog_test_run_raw_tp(struct bpf_prog *prog,
 	if (prog->sleepable && (kattr->test.flags & BPF_F_TEST_RUN_ON_CPU))
 		return -EINVAL;
 
-	if (ctx_size_in) {
-		info.ctx = memdup_user(ctx_in, ctx_size_in);
-		if (IS_ERR(info.ctx))
-			return PTR_ERR(info.ctx);
-	} else {
-		info.ctx = NULL;
+	/*
+	 * A tail call hands the ctx to another program; back everything
+	 * the verifier lets a raw_tp program read.
+	 */
+	ctx = kzalloc_objs(*ctx, MAX_BPF_FUNC_ARGS, GFP_KERNEL_ACCOUNT);
+	if (!ctx)
+		return -ENOMEM;
+	if (ctx_size_in && copy_from_user(ctx, ctx_in, ctx_size_in)) {
+		kfree(ctx);
+		return -EFAULT;
 	}
+	info.ctx = ctx;
 
 	info.retval = 0;
 	info.prog = prog;
-- 
2.53.0

