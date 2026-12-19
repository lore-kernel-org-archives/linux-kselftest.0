Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663495;
	b=kE7xrVfEp1vEA130S6YcqDzWKm67hL3Mxtjm72pbqFFlpwUu9HichtifS8yvgO7Fvqy2
	 NyDFtJf9NPtRfJ23F5BFaxLn69wZdSSEybW16hSPqRsFaq1gICmrrjSHll0qjzWgxdW4r
	 LDtiCotqgS8uXaok9rZYRF4dKfXaeO8Pluas7ATvDYJ//oIILjgj3Br+pNC7tiaYSZ07s
	 r7Diu0RT3p9sLoMMmVlYwUZSACpa7ZzxuNQNUT88C3XqOnffsEB59xMGWvxlYx3q3W8VQ
	 aOsuginQDRr+HyPblfjqiNuZ0q9yollUF9UMAFENe5kjjid34PDLLftbF6X3S+GIdTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=Izlt7U+9ml6wyPflmW4ZIbHzd7G/1tqDa42SAnAWXVc=;
	b=Q2htKkGnuh/53tNnhS3yPyHyud8w9gHuR9ym/cuDjjmQelhE4WtIvqq9sSAg3VCHClQP
	 dYgMRjYq83TsI2tVfaquHdgAPNbkLQ+C54Gj8317rFOZg0UXBHlrzrUNMmtk5S4gSCq+d
	 vuUfN6SEyVas6meNSasZLr/mFi/P9hu1FD87IsV4XfE1lhNwtH9CGkEZu88ZTbASowgdy
	 aPFzrFDOL0QYMgj0NXHxyAdSHu/R2Ij8UccY5M/8fsvP1CFaBbhFjKNQDCgjjn0yvSAhh
	 ICW1m0pLjwz2p6aN27CK30s4hUa+a/HBOlqXWNAXK5khB7r2C6iZDXQNo3BSmajXe5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBNxgdqR;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B42C606A331
	for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 06:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B42C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBNxgdqR
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f1c795bc47so1113354e0c.2
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 22:58:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797663493; x=1798268293; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Izlt7U+9ml6wyPflmW4ZIbHzd7G/1tqDa42SAnAWXVc=;
        b=GBNxgdqR2lGYT2yWW7Udjh+irEOp1IctbubrjpQ8LLjNSMDuamEST4S95QA2A9/OMz
         Hb/M4VNwS1hDxNZySuMwJbGXtayLLu4hDkKwHTjfyUojIpEc5oSgvkDGjZaBY3vcFJrQ
         Cf+sh21KziAVho72uBMznIdK/C5bLI/2fcGM36sNiYiTEN3ORXa05eBHB0kR+P+t/0KG
         6QkysQIsFk7HWbVbxB+6p9AwQugParAys3LJRD5Q7UMp/Imn+wlCefVaj40H89ZnbAwF
         7BpVTiE5QgyOAU1jNgjTmRENgT2S8k/lQho4xdw0T8RTiRmMjNUWndaK4KugROrXCrqd
         yFjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663493; x=1798268293;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Izlt7U+9ml6wyPflmW4ZIbHzd7G/1tqDa42SAnAWXVc=;
        b=CLo1t7zRj8HBgPzDkPZBqm1foiI47oP3JXw2uwyLnHcORJ0EGAs2NqY4q0vYz6eQwZ
         5nx3EKuXl6oWDeLRMYGlFCUspAeZ1J9Ta1a4JoC4moRittCuZ3Qi3D/CzI5DcC9rmIZl
         SWeAjMqz0q1a9SSBgVJ7tgEsrG+zj8mRn7UML19ERTpv81rIU19Qjj4NYAJfvHQJbtC3
         NhqkJq0Er03aA0Q7QuItTfXSDksDcthQiegjph0EYZIi9NXywSpePT/l4CtBYWATngDr
         dYeZysE1Oo0oXJj4+UqUKKUMIijyWwm1PrrbB3375JxGdklJYjeSdJM3gRt4+E3wyRGF
         37tg==
X-Forwarded-Encrypted: i=1; AL+hErEL/Q2gKS3vdRlTPg3/tC1I6hRj+lHw0au0RaOONB3LNnRVFVcr37VNWcHf8armtC8H6iVyPhvrZkj2EHkQXww=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJth+9+vcR/knkaVL7k/Y4urTlPUqJYzjPIfSs9DoIgw+0DYBj
	AWpEh3YbzlXIfSMnfkSMlNXyyzfUfCMlCb0vFpR6kVabM/WUrT2EzcBQ
X-Gm-Gg: AZFdTZeggPMKvoeo7KZRl1SiX3knSi2BMEH39HI0qwmbP/DjGB0J1pHCQNuR5AmvBnY
	RM2pIvqzN+uCxxV5i6zxXWJetI7irhgyjQ7tv0hEqQ2hpHGQN1veQJ8vx3ZsRQzcfQaypof7t7n
	AbRL3VGKjxE5T2ASAe9Rt/1yjLBxat11mYunKLtW3m1vswXY6XLrKAoi5HV1U7LO28ndj+Twdwu
	nJXx1OiqDNLfIyO0pKQH1obn4KkDCnMz8gAYvxdzS+JYhs2rL8C299kipSTU4tBHW6gE/c8K9kJ
	jrZdiM5yhMA8UtvHmZ4P8d6fbzePXAFnMOZLw7EBkt9vUaVoAqrqoQS6d0XTo6kxMVRS1jmmNu9
	Pu36C/utTr5oMVgy40URUuIw4TSp8+Q5YTOMshkqORcpI+XpYiXtYgWKALYnFvEZpFc20NNFQUo
	DHjoVu5C6htLP7al8JlVvWwnBJvksmeifjkodteNkheQrZpTkF9+sMDvBvyZosSpbN/aDLfnShO
	LpdhRKtZk8OLBVRMjTC/C+8WW2YKh1ub33AUzYKZux0SYcKH5P14QKk9py470Cxnt/oZ31bFRGG
	4ySyWLWJZuG/Xt7POC42wgpWqpIyFVI8E8DaBiIzMX1OoxtrYRq6K30c3QkCgQMZEveVU6ld/7v
	8qTAWVVAsqIRNt3C+tIwE2bfVz7LlF98rWc46jDxfibXMrFiHYejSImM=
X-Received: by 2002:a05:6102:4498:b0:7db:320c:8f3a with SMTP id ada2fe7eead31-7dd908e79cbmr276753137.27.1797663493204;
        Fri, 18 Dec 2026 22:58:13 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359247423sm204094241.6.2026.12.18.22.58.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:58:12 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 22:58:08 -0800
Message-Id: <DNOIITRQFBA6.1AV868B6O4IVR@gmail.com>
To: "Pragyansh Chaturvedi" <r41k0u@ubuntu.com>, <bpf@vger.kernel.org>
Cc: <varunrmallya@gmail.com>, <kc@kcsrk.info>, <ngs@cse.iitm.ac.in>,
 <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <yonghong.song@linux.dev>, <memxor@gmail.com>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf v2 1/2] bpf: Back the full raw_tp context in
 test_run
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261208070905.128385-2-r41k0u@ubuntu.com>
References: <axPUDKyHAFXUXdp_@x1c> <20261208070905.128385-2-r41k0u@ubuntu.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 11:09 PM Pragyansh Chaturvedi <r41k0u@ubuntu.com> wrote:
> BPF_PROG_RUN for RAW_TRACEPOINT compares ctx_size_in with the
> max_ctx_offset of the program that it runs. The target of a tail call
> gets the same context:

bpf_trace_run*() has the same problem. Your own report has the splat.
On sched_switch args[] is 32 bytes, and the target can read 96 bytes.
Pls fix both in one patch for bpf-next.

The oops on syscall tracepoints in that report needs a separate patch.

> +	ctx = kzalloc_objs(*ctx, MAX_BPF_FUNC_ARGS, GFP_KERNEL_ACCOUNT);
> +	if (!ctx)
> +		return -ENOMEM;

No need to allocate 96 bytes. Keep them on the stack.

Don't zero args[] in bpf_trace_run*(). It's a fast path, and
raw_tp progs can read uninitialized stack already.

The diff below builds, but I didn't boot it:

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index dbe68a0..6163db1 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -2192,7 +2192,8 @@ out:
 	void bpf_trace_run##x(struct bpf_raw_tp_link *link,		\
 			      REPEAT(x, SARG, __DL_COM, __SEQ_0_11))	\
 	{								\
-		u64 args[x];						\
+		/* the target of a tail call can use that much */	\
+		u64 args[MAX_BPF_FUNC_ARGS] __uninitialized;		\
 		REPEAT(x, COPY, __DL_SEM, __SEQ_0_11);			\
 		__bpf_trace_run(link, args);				\
 	}								\
diff --git a/net/bpf/test_run.c b/net/bpf/test_run.c
index d6c9dc6..1631089 100644
--- a/net/bpf/test_run.c
+++ b/net/bpf/test_run.c
@@ -787,6 +787,8 @@ int bpf_prog_test_run_raw_tp(struct bpf_prog *prog,
 	__u32 ctx_size_in = kattr->test.ctx_size_in;
 	struct bpf_raw_tp_test_run_info info;
 	int cpu = kattr->test.cpu, err = 0;
+	/* the target of a tail call can use that much */
+	u64 ctx[MAX_BPF_FUNC_ARGS] = {};
 	int current_cpu;
 
 	/* doesn't support data_in/out, ctx_out, duration, or repeat */
@@ -809,14 +811,10 @@ int bpf_prog_test_run_raw_tp(struct bpf_prog *prog,
 	if (prog->sleepable && (kattr->test.flags & BPF_F_TEST_RUN_ON_CPU))
 		return -EINVAL;
 
-	if (ctx_size_in) {
-		info.ctx = memdup_user(ctx_in, ctx_size_in);
-		if (IS_ERR(info.ctx))
-			return PTR_ERR(info.ctx);
-	} else {
-		info.ctx = NULL;
-	}
+	if (copy_from_user(ctx, ctx_in, ctx_size_in))
+		return -EFAULT;
 
+	info.ctx = ctx;
 	info.retval = 0;
 	info.prog = prog;
 
@@ -847,7 +845,6 @@ int bpf_prog_test_run_raw_tp(struct bpf_prog *prog,
 	    copy_to_user(&uattr->test.retval, &info.retval, sizeof(u32)))
 		err = -EFAULT;
 
-	kfree(info.ctx);
 	return err;
 }
 

pw-bot: cr
