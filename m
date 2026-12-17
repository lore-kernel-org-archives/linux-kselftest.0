Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533790;
	b=o24ZH+oXvVZFz27UI/o6pgeYBdhQQVCsmL39SrDWB+f24v3R2G8igCxtzQrJUMWdf4n2
	 HVHkuFSCYVwXC9S6DdxIftZ9sftmHJqt4dilwqw+M5p2XKqrAWP3HeXrrRcV6OAHEP24+
	 3Hq5vJy5xYpvUBnMDc8byyKWh/85h3StX9bJOWSOjsvxnjLqranNtvfi66XPpTSos8G9f
	 eHBFEbTdNUzd7mYl9oF8fcgQdYOXTZyvEV5L1qE7PtrKGR18J6t+/nupkZlM6RYiREfBr
	 wEe4I/zIQHrhC4Yn9ciIpo+Vo95ynlkoujRLq5/PqBf9ujyZVwF8lpWJrBfpWKYPK+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VsuzPmSGrjlphD2vohKvTh+7KuU2sc9hmnwRDyNrFGM=;
	b=P7r55Ocoes2nNYBBFF/NAHOy5LNKK4NQ5+yoAIU8lXDoUZwG/cYZT6JKXdFKQDq6Hnu4
	 q4vhod9kVIx7q12ZKBd7wAcldcXMnGPstH5wbtThF0R1EUNrA9JRNKSbsMnaB4+CXMPpK
	 itjGz1PiwJzN+9H/UDsu/R8GltBlat1rP95ZFKzYfd5bAWuIOYZHBwLVrn4/iOKnRqyYP
	 XsSNJhTPkIntQsRw/lj7DwsLwLAur1l+jKchC2uS42Z87I5QatU9DwL+IlRVUpOK+X8/m
	 Gj8Ro1k+x3QRRJimJ5gSfin/DmNl/wt010SEgETG7KFEQZc2S/Rf+L7T3C5MVfVjK7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y75OZ+wk;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BA7606A33E
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 18:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4BA7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y75OZ+wk
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c51a145899so1082241e87.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 10:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533788; x=1798138588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VsuzPmSGrjlphD2vohKvTh+7KuU2sc9hmnwRDyNrFGM=;
        b=Y75OZ+wkc/eItbIFlX2clpLLzSimgs8jYfQxNHuk7JVTxThqdQMTJt1haJCAJaTShj
         1I2iTIqUnAVQqHMPXs0Eh9yOggkJd5ceIAw0ngCEo0CqLy1b5wXspUzzM7+HDBYoAJKq
         rWasSnzUmGPL7BpX9tyYWT/QerQ8k7c8LN2EuWuKv2CqvDubQjTrtq3gDyWJ3iO1PfGK
         1R4sCpSsScoXuYJxLlWpidBarKJ/NaGUju1VvZkrfQQOu2OUAxbdOe9y11S33oNoLSZc
         Il463bKvX7adqFm8kM1htSybF9pzo/Z8PZWVh3tGTqNmerFtanFJHDgmboPtwX+TXqSZ
         4RTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533788; x=1798138588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VsuzPmSGrjlphD2vohKvTh+7KuU2sc9hmnwRDyNrFGM=;
        b=O9RopznuuVdbyTN4I1EOQhl5qBU3L8YEr+pg+OfD5jL5xMPXG1hAE9ILMOMipFuqfp
         25p0jnoT7xPB2tDVqKBO+j0SkEis3EeU8bT6D5Rp/NEbZGtSdnnNuMrrDQ8yW9MS544C
         aIaVTK4Ru235CLYEAxkPSn8mq8N8Si3JsXS7AXozMWIzmlx4CMJkVtI12U2y7bXyEYPP
         r5pSVAagFzjsy1u1AV3BtCdgBRUisD/Ko+3DDV8+n3I7wuAvhoW1YfuN7AbYmLC3H2Fa
         EGU39zVNtN9rJ+4JaWRgLo8Ul2QSIhmytaB1a6bAezTrgCiw4WDufBSx/K1Fx9IKq4ax
         67Kg==
X-Forwarded-Encrypted: i=1; AL+hErHr3Lo8LSRaDGYLFDqISUC9FwDTfdaVIGMatlvI986LzcXQ99Y7iTVOPhE1yY55uaZRxQBWLN+ro9u2jmR5xwk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbgWFfVmSbQI7FScOdWqtRs4gUWt/97SAxArYrwIVVFOA2CjoU
	ACU+SBwNWeeUHcnKj0c+lw8ecQfLiOxZXlqZrPx5Czlhlnzz+AaLMUGH
X-Gm-Gg: AZFdTZel3CFsnsahrVPScbASHa+lP3UgvNSuIS1oQojiEF0igukKBk/pSBFH5rEQhx0
	D9ke1AMTVFsgS9fg+8Jow++tphu76qg9sbYPCGSo6TZ+WGciad/Fm9+YH4U1tSxU/N/lMIzb6kX
	G2JZHQElHWnSwbaBTLSKQ7ao8xsV6/92BQdIiKRsBVrInuzzN5YFrf8i1/iazSocgisRR6hK+JA
	CLucq2NUJ4qqyOpTgmKGEcesmcKXAljw0z/r+SCgwfabX23NXapBass7bJn8LXGSl4ASAI0DgQM
	1ZzIBoXNKQzaeJIBQaVbnQTmtW8Vl2Y1vMgU1ziulgFX95Cy/yZTREc+fBMK45xLOb5WjcfVYa+
	Un0fXxdo6RRIW71YvAm5tVX8vAThh+f7NiqK+vDuzYqCMFnPAxUpfkTHAPSu4SdDvkeOZHIw6TX
	fm6elA9Ru1Ugx94sGzKpZzt1V8nCqvwdz81qiVPmge4q95yDZBlI2bbbgsVrHn54ef6BULvDGju
	HZxZc0zEfEMHhRbO1ojtmF925acRmIVzafsfoKnJhBxgviYKDossErAuqDbH+BI79nakBRxUGqj
	zpDowiX7fiNvsIrKeTVjhEnWJ4Y11MkqrM/FsDlL64uZoAkXGcnhVMvsRCTxoY93n95TtJSNwqe
	K6V9cVM1cAPiiNwrB6u/cAJqnou3f87ghQLfArOkpARU=
X-Received: by 2002:a05:6512:686:b0:5c3:a802:4064 with SMTP id 2adb3069b0e04-5c555500034mr1052826e87.2.1797533787574;
        Thu, 17 Dec 2026 10:56:27 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c6a3sm1910378e87.54.2026.12.17.10.56.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 10:56:26 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiri Olsa <jolsa@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Shuah Khan <shuah@kernel.org>,
	KaFai Wan <kafai.wan@linux.dev>
Subject: Re: [PATCH bpf-next v2 1/4] bpf: Fix uprobe_multi pid filter once the thread group leader exits
Date: Thu, 17 Dec 2026 19:56:22 +0100
Message-ID: <20261217185623.68554-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-274351@kernel.org>
References: <20261217015555.30191-1-od.bjerke@gmail.com> <20261217015555.30191-2-od.bjerke@gmail.com> <sashiko-outbox-274351@kernel.org>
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

On Thu, 17 Dec 2026 02:09:19 +0000, sashiko-bot@kernel.org wrote:
[ ... ]
>> +	rcu_read_lock();
>> +	for_each_thread(uprobe->link->task, t) {
>> +		struct mm_struct *t_mm = READ_ONCE(t->mm);
>> +
>> +		if (t_mm) {
>> +			ret = t_mm == mm;
>> +			break;
>> +		}
>> +	}
>> +	rcu_read_unlock();
>
> [Severity: Medium]
> Can this for_each_thread() scan turn uprobe_multi_link_filter() into an O(N)
> walk under global uprobe locks?
>
> Ptraced sub-threads do not autoreap in exit_notify(), so they stay on
> signal->thread_head as zombies with a NULL mm ahead of newer live threads
> appended by copy_process().  Once the leader exits, every call to
> uprobe_multi_link_filter() traverses all of those leading zombie threads.
>
> If a privileged tracer attaches a large pid-filtered uprobe_multi link to an
> unprivileged process on a shared library, that user can ptrace their own
> process, accumulate unreaped zombie threads up to RLIMIT_NPROC, and
> repeatedly mmap() the library.
>
> uprobe_mmap() calls filter_chain() for every uprobe on the inode under the
> global uprobes_mmap_hash(inode) mutex without calling cond_resched().  This
> turns each mmap() into an O(K * N) pointer chase that stalls mmap() and
> execve() on that library or hash-colliding inodes system-wide.

Without this patch, any user who can read a probed file can already
make a waiter wait for K * N steps, with N processes mapping it in a
loop, each holding the mutex for K. That takes no pid filter, ptrace
or exited leader, and without a filter each step is a breakpoint install,
which costs more than a filter call.

This patch makes that worse. The N zombies slow every mapping of the
library, by any process, not only the user's own: each holds the mutex
for K * N steps rather than K. M processes mapping it in a loop then
make each waiter wait for about M * K * N steps. Zombies count against
RLIMIT_NPROC until they're reaped, so a user limited to R tasks can make
others wait on the order of K * R^2 steps, rather than K * R. Not good.

I don't think v2 can go in as is; fixing this will take a v3.

Thanks,
Odin
