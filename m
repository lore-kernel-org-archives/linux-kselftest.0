Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472592;
	b=cw07RbKUOi4np3A34IpZ9TJD84uyMbm+qIc5gKpvSfWtMt064/R2/iYcll+IwF8MmB20
	 Rx3oQ71L1lvm3rIFZ9cl7oJAIFmYZpfitJavOtsW3Cr6uBWi/QvxYbeJMRwWnjfOa3cmU
	 xElvhbrjOWsWzhIuIOMObGYi+twF6jEiC2HIlyAlgr3cGFa/1Pt8hFDhNltMcT+W+W95k
	 EEZEAQxh43KN7tOslwLo1hR2lWQLsLvzdANwsoWW44b8bVnE0vIG0ObQcwF0OenXCEqZB
	 ASIBBEYL/a9b4E3y3/rtdGJejTqSNYKmcreXQJ/a+91D4sp8NrUg+q3dJDA+3AHNSPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dNuZ6m7opzx5PnRZA9MWq7XyqIA18KgMZROLer8GrB0=;
	b=iKbJx/NOmX6ZHGed10ctfoGxF0KuCuMH4NdHyc3wrUTvx+DiozMF2GJAxBOyy6BJE+sz
	 Ryjqrfbd7mX3jMc93DtSNvahMxuDUdk1R041peut7x5GzSWOnuSDX8V7sjuaiIhiUzZ03
	 bD0ertB+n+tCb8mn9QG/5f0SSEzPP9FAXWnF4KnGg7LbCDNstvSfgp/ccW4kOp3xi/Eh4
	 +1tdoChytZVO68AM9fI+xm2mhUYutnRlA+3O2OYizhatQfZWLzZnMARYPGiSIAqQ1tJcK
	 BlXCTrz0zaFqlV94wNfPUWr3M7sOQRLIbEMAF0/0viBqaKNGMXwrgGjDIcjgRQxz4CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kjc7TpoN;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A01B606A322
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 01:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A01B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kjc7TpoN
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a0d969c4so128816e87.0
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 17:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797472590; x=1798077390; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNuZ6m7opzx5PnRZA9MWq7XyqIA18KgMZROLer8GrB0=;
        b=Kjc7TpoNCMmAryx4Rbls31oxiQwf27+liPX62eLO/io6frWzEJrZ9RqSz2rp4MyK/D
         7yx6u8y55b4HoJAsggnZXocqwqRWdxeqQcr5It4JekAO1C+EwbI7a6ASgypPwi3YGCyj
         On2qKSRn8uywbP9cLTMgj4+/532yUxauV+/StvpLp+MwvBcWqmUehR0bBG+yFqDgrRGj
         RUuP3Kn6mkHfdRwRNpmbZM8luNAcnAwmd8bC+Pqnuxbva5IVMNLyV02cA3jBHUmh8qnZ
         fNiH3Kug28au649cNSHq12NQfqP3IvyJkjeWbKlVZU47MdX+yhzNzMYx+i2wsXpzcLVM
         SD8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472590; x=1798077390;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dNuZ6m7opzx5PnRZA9MWq7XyqIA18KgMZROLer8GrB0=;
        b=pBRSBjG3VsLzdorlJnGCMF6fxThUkt46MO35mkLGjvslO3phBZyF+YhjQ90UmZwMFE
         J/xEu2s8gOXnu39B7tIUIU3uq8gY4lOjdYw3mnQSlHrR+joUTd2bbD648pq4tnxPfJda
         fE4ZTsYx3bZ+8LYZb1MPar7Yqy0SbcT+tdZZhWUBGYEzFJ9Hvx6LWzyfJSrHv06C2dt6
         RYsxxFwRjFCqUyLNOfxMYOUT2PaEVnZIljQsFkf7uhlxb8L6Plc/9xofirrgDVi5xnPv
         4JlnPZ0cs8X/3yFV+yP89yoG/Zn9r2GrfAUnbpKWPfUW+3fnkMB5ZSRquj/xhzalkCit
         Yfsg==
X-Forwarded-Encrypted: i=1; AL+hErGIVM9+XeljZ501t2eILqxkMofMq4wbRv2F+8+hxq4PCQlBFVdkUoTa2ZK8rC84OBf9UKuoZfMeZ01WIR+OY7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHC5I6BSe9XMDDeYqMHjm2zdC8qvup+8rS1o6DGp1nFmne9lqhr
	sU6VEr/pUd50SLqAb8GMoZ8Z0dSh2CqRkfncGF8yj3lHMeC29AOgLt8b
X-Gm-Gg: AZFdTZexdOUiEaqTgC3CT3dqQU2ZB6VYsk6EAfUks/aXg3cSZpX9JcG8wHu7+830hIr
	YHDdTUg3VsMUVJICnCgxpPnipBf4z8yuaPLxLdgZEqJghwpDdN4I1PxKSH13c28gFRoh9+/k2fX
	VF5es772MXg+E6+mmpIx0oOwaxxxgjVhwca3UHb1N2t9IP2O6G8vWenlTaE/IEj1ugW7ko1zQ/2
	h7bt8Am9PmGOH9m0lMsAuYpwTZxZKDcE8S/69BOtkHVt/vosqa1dwyt0OJsqxZ9mBhZmLA72sgh
	FshHEAiX+i+Qo0jcz+41uEjL+b32opcYLyOq4YZqaSvZ6gJ/x5yaCiX2evEh8qT0vwCjq3BXMH5
	BDKHG9o9doMc7dckGMQRPkRQjtc1kolufURKPGogOsRIWfrZffswiFqICsgtzIb1uTkdCt5K6bv
	IyhXHQll8Jbe6qPhMbD/Wgmd6hPbwFlO6svpUq1TXPFxAJpsDFcQqEwctiz6uWt/TjXE8rhdv0z
	ZRX7XGtfwUkmUGLDQM3NnI6+SQOZFVlQlsKH4c9W387VnCc8UVIFP054ESjjzfVvgV72LO6oC8/
	nXUqR86IW7VysRNIPHA3GfuyCRmguu+hJTSvx00yAOFtA5A7ib71wEFqOwUQwBo60tffppo+A1t
	PP/rHalZBvP1xPGfXms/2rA==
X-Received: by 2002:ac2:4f16:0:b0:5c3:a326:5e80 with SMTP id 2adb3069b0e04-5c55ac759b6mr105871e87.4.1797472590063;
        Wed, 16 Dec 2026 17:56:30 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040d1f4sm1468166e87.55.2026.12.16.17.56.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 17:56:28 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Odin Bjerke <od.bjerke@gmail.com>,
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
Subject: [PATCH bpf-next v2 3/4] bpf: Remove inherited uprobe_multi breakpoints outside the target
Date: Thu, 17 Dec 2026 02:55:43 +0100
Message-ID: <20261217015555.30191-4-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217015555.30191-1-od.bjerke@gmail.com>
References: <20261217015555.30191-1-od.bjerke@gmail.com>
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

A uprobe_multi link with a pid installs its breakpoints in the target
only, but a child forked from the target inherits them. The program
never runs there, as uprobe_prog_run() checks the thread group, yet the
child traps at each hit for as long as it runs.

Return UPROBE_HANDLER_REMOVE when the filter rejects current->mm,
as Jiri suggested [1] and as perf has done since
commit f42d24a1d20d ("uprobes/perf: Teach trace_uprobe/perf code to
use UPROBE_HANDLER_REMOVE"), so the child removes the breakpoint at its
first hit. Check same_thread_group() first, as uprobe_prog_run() does,
so that hits in the target don't reach the filter.

A vfork() child isn't in the group, but shares the target's mm. The filter
must accept that mm, also once the leader has exited, or the child removes
the target's breakpoint. That relies on the filter fix earlier in this
series.

This leaves return-only links unchanged, as they register no entry
handler.

Suggested-by: Jiri Olsa <jolsa@kernel.org>
Link: https://lore.kernel.org/all/ahNzlAfUnymDDGOR@krava/ # [1]
Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>
---
Sashiko pointed out return-only links on v1 [2]. An entry handler for
them, as suggested, makes them sessions to the uprobes core, so they'd
no longer run on returns whose entry they didn't see. That changes
their semantics, and would belong in a separate patch, as I see it.

[2] https://lore.kernel.org/all/sashiko-outbox-271505@kernel.org/
---
 kernel/trace/bpf_trace.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index f20f5f7c30ba..ff2694a58a85 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -3228,9 +3228,21 @@ uprobe_multi_link_handler(struct uprobe_consumer *con, struct pt_regs *regs,
 			  __u64 *data)
 {
 	struct bpf_uprobe *uprobe;
+	struct task_struct *task;
 	int ret;
 
 	uprobe = container_of(con, struct bpf_uprobe, consumer);
+	task = uprobe->link->task;
+
+	/*
+	 * A child forked from the target inherits the breakpoint, but the
+	 * program never runs there, so have it removed. The target's own
+	 * threads always pass the filter; skip it for them.
+	 */
+	if (task && !same_thread_group(current, task) &&
+	    !uprobe_multi_link_filter(con, current->mm))
+		return UPROBE_HANDLER_REMOVE;
+
 	ret = uprobe_prog_run(uprobe, instruction_pointer(regs), regs, false, data);
 	if (uprobe->session)
 		return ret ? UPROBE_HANDLER_IGNORE : 0;
-- 
2.50.1 (Apple Git-155)

