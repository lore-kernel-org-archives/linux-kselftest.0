Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678819;
	b=I4uCQfalIK8tHem8xcpR6uRgl6czkmVN7041C3kom/L54vNyJrXLCuUccixsDct4GTBT
	 EOeLpliBgt7DsAn0zn+mPrTRzJXrme9YOYpSL4AmBHbxv7HXx49JZ9GvA9oRcA47/7lrO
	 WwisC+psjhmwaQTveTVAi8NoVgceRoX7zXuhAIaJt7LVpKPCIHUpEE+0Up4TunWsHEz4N
	 iXsnuiD1i9STHFxdsxkYvcj2ORfU2DygjoENBgE/FIpjv8+Muqu2zguEjENM1KQNzKc6F
	 vfPXMBExIumP2yK4i763PR74aiLT5rThcQvjFxumEjhZVHyczw5hCR6QJs6SlUGDeGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=VWazz0tGGXjarvba8sqkC02qPkhvWBQU7f8zXzcNn+g=;
	b=Yw83MrKC7J/pzXPE8nQSZW0rdngitreJyaUQITzeOAdBdRS5VvcnZn1HTyJy0+YjIG3q
	 88mr8yHKgeV+p1CZCkYdElFUFmPf2EK548ifwQqRj65j6Fv01sJPtMDUSt4d/ChqB4+rK
	 GPbDE4ujffCxyyOlmo5lOVxjjOfmHCMkcRsFtFFgB2Xku2xd8Sqc5mMx2vYomEd7vNz8g
	 yI5LLrECu8fTI3Vv+VigDwnPjzVjGOb2Ot2sKV3VEO4jTypwshuuHGFQ3kI8kSOwLST4D
	 q6U+zE9bF8hB0PcrdhV0+pBpZuz9HGCJ2H9PFl9w+3yPlQwSRm8rvGDqaXg8CJ4YRFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q8aqhiJM;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F7A606A6B6
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 21:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2F7A606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q8aqhiJM
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso233121eec.1
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 13:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678818; x=1797283618; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VWazz0tGGXjarvba8sqkC02qPkhvWBQU7f8zXzcNn+g=;
        b=Q8aqhiJMmhDvsU9OGDtq+SxW9oY85ZxfshKqz7ESshUIjndW2a+Njkv+kmBfgAaMGL
         3rSrRQ5YqIGmqazMB6sL2fnwxgRhPbOCz2zkUqFc/dvSkUxSIt+jSpJVHn7g5xPCQ5GE
         7O6UrPO9kyO9SjGLMfVnt7r74MufMi+p9XaRUYFgqjR4Hs2jDvSYWtSt5DFY1iHUvs7e
         CXWfn0RQtkn+PaDU1cFWaNIjiTx1zIbijQ3t3v9KmQw85nSYgk9n8yibBZCDdhivLNjV
         8dbO9y2fCNXH1yR1XxjxVfIZMgtcAJOsP0GJVBR556JOLl4JORlx6TwK1AVOUm+3nBSU
         3TSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678818; x=1797283618;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VWazz0tGGXjarvba8sqkC02qPkhvWBQU7f8zXzcNn+g=;
        b=umfANPboEbdSkeyzmiMMvfLb7HBoWOOb1XmMKb1ME4/A8jQYhOA+NQWqFybcCh1lqM
         8UlLuRtcUEBGB1bVzVSRKVRXVf8dwpNPjqK7l3gAx3doauccS0hMD/DYMrGzbg0MzzbV
         TZhfzuw87jEqE+3mPxfuTjIx4/SXbXnZ0RVHdINLL47fpiLsMhe3fOWe/EuxiJpEBOuh
         M/VreU3d1B8qxal9RhdpxhU5fITxhGuwQTYS2b+X62HPsB8EcdttZPzqmI4FeZCW9O+f
         Qa0xHJQpeIGS0izMsIB5xiNdCakFyXyJFZCC6qbgsw27QlxEs5VYCYmefs1KdQ0/LKDB
         mRVg==
X-Forwarded-Encrypted: i=1; AL+hErHtQvB7AeQEzEvFk1ABR3Q8czQkwfmD/QuqEak2/5IDJfmgjbRFdUN+n+TGrYQjPg6wGPT07QJ4pD62EcaFrfQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PCzyrGYxvuvSVkfSUzaUoaszpzHo8X+spaAYONAwUL7FxyPa5
	mhQcO9k9EHyqtqmrYmLASTtCu+1pYqrYsEVn8qdEqArw3AkZPgU3X23Py3Zpp+u2U3yPN5HQIt7
	XiXBDoyYJqw==
X-Received: from dlgj7-n2.prod.google.com ([2002:a05:7023:e47:20b0:1b5:b49b:ce13])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:438d:b0:1b5:c1c7:6a48
 with SMTP id a92af1059eb24-1b5d72399b2mr18509327c88.26.1796678817601; Mon, 07
 Dec 2026 13:26:57 -0800 (PST)
Date: Mon,  7 Dec 2026 13:26:25 -0800
In-Reply-To: <20261207212625.1532012-1-irogers@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207212625.1532012-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212625.1532012-9-irogers@google.com>
Subject: [RFC PATCH v3 8/8] MAINTAINERS: Add Minimal DWARF CFI stack unwinding entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, jremus@linux.ibm.com, 
	indu.bhagat@oracle.com, wnliu@google.com, dylanbhatch@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a MAINTAINERS entry for Minimal DWARF CFI stack unwinding covering
the core .eh_frame / .eh_frame_hdr bytecode interpreter and KUnit tests,
the user-space PT_GNU_EH_FRAME VMA unwinder, and the deferred user-space
CFI kselftest.

Also add arch/*/include/asm/unwind_user*.h to USERSPACE STACK UNWINDING
so architectural unwind_user headers on x86, arm64, riscv, and future
ports are routed to the user-space unwinding maintainers.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..d127c53343fc 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9497,6 +9497,16 @@ Q:	http://patchwork.linuxtv.org/project/linux-media/list/
 F:	drivers/media/usb/dvb-usb-v2/dvb_usb*
 F:	drivers/media/usb/dvb-usb-v2/usb_urb.c
 
+DWARF CFI STACK UNWINDING
+M:	Ian Rogers <irogers@google.com>
+L:	linux-trace-kernel@vger.kernel.org
+L:	linux-kernel@vger.kernel.org
+S:	Maintained
+F:	include/linux/unwind_dwarf_cfi.h
+F:	kernel/unwind/dwarf_cfi*.c
+F:	kernel/unwind/user_cfi.c
+F:	tools/testing/selftests/perf_events/unwind_user_cfi.c
+
 DYNAMIC DEBUG
 M:	Jason Baron <jbaron@akamai.com>
 M:	Jim Cromie <jim.cromie@gmail.com>
@@ -29285,6 +29295,7 @@ USERSPACE STACK UNWINDING
 M:	Josh Poimboeuf <jpoimboe@kernel.org>
 M:	Steven Rostedt <rostedt@goodmis.org>
 S:	Maintained
+F:	arch/*/include/asm/unwind_user*.h
 F:	include/linux/unwind*.h
 F:	kernel/unwind/
 
-- 
2.56.1.987.g2ec0ab4260-goog

