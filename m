Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194950;
	b=PKoIPkUPr32CkKV63ruwioavAVFEXb0S0qTqKsswfhGQa4J5vDfVz+KAsx6zbVFoqPbj
	 MWd6LTUtIkeurFlQGCSNy7SmMN5KV01ghVq/GdU0GeZ1T/93K/ak5G7oZXDgO9yo7fDej
	 TpG0U6rkYwJIJ9/OWpBl5znSjfw29Ps1aSzi2M6DlMeMPlOHTfC48Mf0+39Zx4a9UW10z
	 dPujWj0V72Jr8k7+N1R2KHlFWwBKnamYyji7wTgvFfBq0xxE0X3Y3ZScMm7l9sTCFeTkz
	 eDz+lPH7XNTTo0kF9PBEbEzD0t2K53yTicCXLfAC2u1eIEefROgOqDcwMdmoZc9CcRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IMQKgMzK5koXpzwpAGfuvI2X9uFekTM0Brh0o9wzQHI=;
	b=cGP3l0yv4YQyoHgLvdYBYKyjC6XB7qGJvZNymFNlkNtOqvJE8nVnf7PGSHlLIe9njSmY
	 1wCeIhnXsweiXT4viWr1SsKJ9aYZWZOJGk/cJaaVwKrJeMck2kE2e0ZXQhp6e3s4PUJEw
	 ch7iOfBSuQXi4Jp3+NI2z+rPPKLWJHuw8lxtZGril1yj8TKC2fxhjwqcQbMO19TdnrjI+
	 LHTPdu0GoGeRSOpo2FCclwjPZYTCIBK8EYPCT0znRG0Lc+YYLDjZ7IOnXQE9RIm8R3cmw
	 GVpbxVwxBv04hzHObTbC4s54Y/0y8TTy4qCOFSsRDVs+0h9NFN490iUpZqt+LVNtLgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=foOeUa+g;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA3F606A323
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 07:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CA3F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=foOeUa+g
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38699cf08dfso17735849eec.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 23:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796194949; x=1796799749; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IMQKgMzK5koXpzwpAGfuvI2X9uFekTM0Brh0o9wzQHI=;
        b=foOeUa+g5vQwGBr7tnA3qsWsh/jQpuA2kyta/b2cZ3fyzVTECeYLa2boxMAPQWQzkt
         du5vQ5zk5mz7hxXTaUho+5au4XMCErXq71j3Jd4dE+nA8wE4uQYGxo/4WBpVSfigzWKC
         38fKZF+jwbXJWM3v3QCD+DMsQqkXeM53bKI5ZhI9oPlzPMJxeTjonXLf+Yqzv2PWGPrO
         JvyE/APpIy+JGABbvN0E51HQVeyuWzzP/ZtAeXh5B72drJS846bhAVpQu12SDcDdVTaY
         s2KFtmpednTBxyEUgn+mzCtCVgr3R/IwLlQ5SgbyC9z10sVs7DuxNnRBmL0qd0nuWum9
         ID0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194949; x=1796799749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IMQKgMzK5koXpzwpAGfuvI2X9uFekTM0Brh0o9wzQHI=;
        b=b50OatV56xxdfymJI1yZGb58usyItDT4WIVLda8jV5hVGh5P1xDpOkQ33oB91rYOXG
         w20KEE8LQdYN/NPYktdWEmFe9lqN3hCzCJXo9xEUEkDn8VEEsOLeE8tPXmbQk9XZCRh0
         sFW4zX99lEk80Ss3KERm0VomupkUQE70q0qiajG1IRKAbqm3JV85hbEBYoXNe0LeVcI3
         0dppdVshvvDaYovbFRZ+HKCzFU0CCauCNXqmH66EQ7jVBmAt+QmCqF1GSRTh9D74QGeR
         aOfoljn6lf8OgdZdw5TMCIqDeqK+lcWEiTJ4BR9+YhMsaKpIwsY30pOv6E2CJuuKeudR
         m8ng==
X-Forwarded-Encrypted: i=1; AL+hErEQL56nvTPNOeAnkvj2fJnSHTrkBzmwcNAc7dXUBnnDkXeR2bz+2PYnXItqIEbsy6/25gGZMkejlGafJgLEcvQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AGbVu+D+Dz/ujOnBZekUa0Fx/yeQDjqSZu7HCMx03BVfuuccQ
	nz06zL3pcPsxpTj4f6sW7t/RWBAndbL6/jmapbDGc/ngGIJntTrDWbjtFUpWIS7WqDI=
X-Gm-Gg: AZFdTZfVDhWCXBIxBlDOBcBoXyQZAiYmjnZO64adLv0mtnycKG9sERD2o24a4zW9+al
	aOf3iTx733yvcWKmklW1yjX41nNnbrvq2svDMpjFEmNw8KlZ1T1/eJVsNojOfDKM5UyUIQXpwdj
	+QELZQGV3bE+f0qN5zl9TLmXsQLNX6OQyEkfX+2eHt5wwjLeYgb5e+uqLYRrZKb0R/OzfxOSlnS
	tjsjAH1a0UMc3T4uJjPUIzmt8hSUWVf9GXgh9Oh8rhy3sEmXwK1BTpXJa7PUvuRrEwEw2as3wLA
	Hqbx+nveWKbzRqaFbA+nBhGbLngs74SerVUmxfDWztWSWCMT4OFmszsGqFDQAN6km7YDv3VZA1k
	hxNHO5TAROa9cB0Ql0+xPE9p4Al94ACavED25u8j+yn3XNHJuPSSxZ7QEr6D4IrW5iVqsMem+o7
	kku3q90B1DwRyAdqNL8xLn326yDVi35ZDn/w5sBrfKqV4ueFtnWlM8siOso7CUOb/J9O+UFDf4H
	3fkgA9VzNFv8KKr4sb5of6qbe+72DNDth26k6hKkOE2N+oMq+2TRYwn+VzR9/BVbxKlgqaD+c1g
	iklXTPPrDfHapAfW/gs5fj5rwMKdh0uBhqO4RI9YyL8+zqPchKA9vK71BzCAJ4CdAJykG3eRMh4
	7vNYzIQ==
X-Received: by 2002:a05:7300:7c08:b0:384:3123:a0cb with SMTP id 5a478bee46e88-3856ff5b880mr59838862eec.27.1796194949042;
        Tue, 01 Dec 2026 23:02:29 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([122.224.103.72])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm122961153eec.14.2026.12.01.23.02.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:02:28 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	himanshu.chauhan@oss.qualcomm.com,
	conor@kernel.org,
	anup.patel@oss.qualcomm.com
Cc: clement.leger@linux.dev,
	cuiyunhui@bytedance.com,
	atish.patra@linux.dev,
	peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	will@kernel.org,
	tglx@kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	shuah@kernel.org,
	yuanzhu@bytedance.com,
	yang.susheng@zte.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangzhanpeng.jasper@bytedance.com
Subject: [PATCH v14 05/10] riscv: mm: avoid enabling interrupts for nofault page faults
Date: Wed,  2 Dec 2026 15:00:09 +0800
Message-ID: <20261202070003.42491-17-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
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

RISC-V enables interrupts in handle_page_fault() before checking whether
the fault occurred with fault handling disabled. A nofault access from an
atomic context can therefore run tracepoints and open an interrupt window
before reaching the exception-table fixup.

Handle an exception-table entry before entering the generic fault path when
fault handling is disabled. Also keep interrupts disabled until such a
fault has been resolved.

On 32-bit RISC-V the vmalloc mapping must still be synchronised into the
current page table before that fixup runs: otherwise a nofault access to a
not-yet-synced vmalloc address would take the exception-table fixup and
fail spuriously instead of being resolved. Order the vmalloc
synchronisation ahead of the nofault fixup. That synchronisation only
copies an already-established kernel mapping, takes no locks and waits for
no I/O, so it is safe in the nofault path; if the mapping does not exist it
falls through to the existing no_context() error handling. This early
return skips the page-fault tracepoints, as before.

This makes RISC-V consistent with the expectation that an in-atomic
nofault access does not enter the normal fault-handling path. It also
removes one source of re-entry when perf sampling is delivered through an
SBI Supervisor Software Event (SSE).

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 arch/riscv/mm/fault.c | 32 ++++++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/arch/riscv/mm/fault.c b/arch/riscv/mm/fault.c
index 04ed6f8acae4..3934248f7a27 100644
--- a/arch/riscv/mm/fault.c
+++ b/arch/riscv/mm/fault.c
@@ -294,19 +294,23 @@ void handle_page_fault(struct pt_regs *regs)
 	if (kprobe_page_fault(regs, cause))
 		return;
 
-	if (user_mode(regs))
-		trace_page_fault_user(addr, regs, cause);
-	else
-		trace_page_fault_kernel(addr, regs, cause);
-
 	/*
 	 * Fault-in kernel-space virtual memory on-demand.
 	 * The 'reference' page table is init_mm.pgd.
 	 *
+	 * This only synchronises an already-established kernel vmalloc mapping
+	 * into the current page table; it neither allocates memory nor waits for
+	 * I/O, so it is safe in the nofault path. It must run before the
+	 * exception-table fixup below: otherwise a nofault access to a
+	 * not-yet-synced vmalloc address would take the fixup and fail
+	 * spuriously instead of being resolved. If the mapping does not exist,
+	 * vmalloc_fault() falls through to no_context() error handling.
+	 *
 	 * NOTE! We MUST NOT take any locks for this case. We may
 	 * be in an interrupt or a critical region, and should
 	 * only copy the information from the master page table,
-	 * nothing more.
+	 * nothing more. This path returns early and therefore skips the
+	 * trace_page_fault_*() tracepoints below.
 	 */
 	if ((!IS_ENABLED(CONFIG_MMU) || !IS_ENABLED(CONFIG_64BIT)) &&
 	    unlikely(addr >= VMALLOC_START && addr < VMALLOC_END)) {
@@ -314,8 +318,20 @@ void handle_page_fault(struct pt_regs *regs)
 		return;
 	}
 
-	/* Enable interrupts if they were enabled in the parent context. */
-	if (!regs_irqs_disabled(regs))
+	/*
+	 * Nofault accesses must be resolved through the exception table before
+	 * entering the generic fault path or enabling interrupts.
+	 */
+	if (unlikely(faulthandler_disabled()) && fixup_exception(regs))
+		return;
+
+	if (user_mode(regs))
+		trace_page_fault_user(addr, regs, cause);
+	else
+		trace_page_fault_kernel(addr, regs, cause);
+
+	/* Do not open an interrupt window before a nofault fixup completes. */
+	if (!regs_irqs_disabled(regs) && !faulthandler_disabled())
 		local_irq_enable();
 
 	/*
-- 
2.50.1 (Apple Git-155)

