Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486461;
	b=t4dqkIeMyGIOsjMgZnXSWonw11HOF82Vpce1fr8tHfjheOKcJaxgDHwool3dM8gz/1T5
	 bLS4d5s9nb0lQASFMFXXzd8ye+1BlZNNSk9/TmvWryI0DArNPMModCAAPlG0b0027dwV/
	 nHFCQLkX/DYWrReQVxPIsaT3AE0sX8fmd8AFwlch9Ww5z9oWBwtM2m9iDCLjgitm4vQaH
	 6n66C4ga87AdrDk6OGQTU4Eiin6eSLsINmI11MRfsKrT61tTiIPPMInKIBxixC7JLNmgg
	 5ccwO1jgsF9EfAzPusdabN8anx4e9Lti6YUp8j0tyBb/F8hkRm3dt90d0VsCMW45Rng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gBttM/fW1SC/E1UM6WGadSQPq9rh6JBQHXUvJL80hUA=;
	b=T+JNL2o3Ll/HU5H4ZM/uDsiTWtd9ylYsc5G6vZA/A2q41Xa7HglU0XSvbUTNyXWmr1Cu
	 9g7Me/e5BJ0F7zvW/wknrHugHt8xGiXLXcF7RJmC5blIWLkXGWmS2oG5wk7GfC6J7Y0RL
	 JJZgjyM0YbayY9bFB5RLFLu+MBCFc5HkNzc24lKQaRk1JKWGWgGI88PMiM0gQnL8e25fX
	 FZu8ZVdhjekbKujgiC72j9D6Wxxm6PQuvSj1VnbWPMwh+r5i+6r1OYHN/o7BL24M7UQ/R
	 5o49A7oDELUshBYmzScCPBTMzcO4EybGSS+HW8bJ1Gqp1t/LlOGF06Ttz32aZCeF13A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TL0kfXHB;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4311D606A691
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 05:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4311D606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TL0kfXHB
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-375bac6bd21so340350eec.0
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 21:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486460; x=1798091260; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gBttM/fW1SC/E1UM6WGadSQPq9rh6JBQHXUvJL80hUA=;
        b=TL0kfXHBl+2Vbg+EXGhVAg3Su/DPwPjm1Llda6DfTpULCRxGfpqcWYjMF6TwmYTj2q
         IOmmP+33j1xltbj/b9kSfh+sloUrWvaRQb4WFC7wafOVWeotBphNT39bAmOL+fuZJjuf
         qhy9j/vSaXGma+63VegWceIqK+VSpRwcqqQIoh7xt0B1nGWFa5fDyYAl8SWM4yFly4fy
         K/adlZupS2ntNDCq2IWBsPwTzeleonIEk+AtVv58gxjAJmA6Ds6QIJb3Sz+GNQ/4ME69
         N8KsSLQQ8go2fZ3qbMhAwv3MqbAmxenSZOPjhh1TDH1uz4Btecv5Nj4dIxQARgnN04Is
         Esdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486460; x=1798091260;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gBttM/fW1SC/E1UM6WGadSQPq9rh6JBQHXUvJL80hUA=;
        b=AVbzI0p3YFJ6FqKZblY0ziZIbmnZWPBtCe+66L7oo22B5NiGEOqHWGj2TDvWxzwBg4
         L/azZ7d/+7e+2lLkAIKe2wSA7aq2x5vXwEMcnFVbmk/+Vjor84Pj4gTq34XzKpEWJY0S
         MmCEyikdeGh5bxrV3z4bgcNmT8RETYyETu9prx7kRDBimvzksjxF4jDz0jI67AWolIT3
         NBqe3MrTBNPbcyvQ3WWNvjbTOi+3rkLE1PmawP0tumlZ2rnwmg76aC0QTYmwXMMACg+1
         wuRqFqMoQpT3mW3UlTkOV7d2IYgaPLiNd7HDk98twX/YgmbFhvKxsqk8vN4RuyYXJGHa
         rauQ==
X-Forwarded-Encrypted: i=1; AL+hErGqSRtxNZs10gymZfshO3kxvr+oO1eaJDTiYjS7Vz6Hl24AnSsHMNY2bla8NaJ/wlJ7KRK3g4B6yOnks+v9UUg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkDli6BAgl3/hUBHyIyBDLLf+uppPJpATRoWZFT+2NZYQfFU5l
	mHBt2onStLieuBY5v/8oQDRb1ZAl1tBrsnAXTztTZHs6FlqQkSwcLC40bUCqLCmjAfy5tSwArzj
	WDWzkDlqgFw==
X-Received: from dyckg3.prod.google.com ([2002:a05:7301:d183:b0:386:c6ca:4211])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:188b:b0:385:5ea7:73f
 with SMTP id 5a478bee46e88-38a725d1fffmr991223eec.7.1797486459989; Wed, 16
 Dec 2026 21:47:39 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:30 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-16-irogers@google.com>
Subject: [RFC PATCH v6 15/15] MAINTAINERS: Add Minimal DWARF CFI stack
 unwinding entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a MAINTAINERS entry for Minimal DWARF CFI stack unwinding covering
the core .eh_frame / .eh_frame_hdr bytecode interpreter and KUnit tests,
the user-space PT_GNU_EH_FRAME VMA unwinder, and the deferred user-space
CFI kselftest.

Also add arch/*/include/asm/unwind_user*.h to USERSPACE STACK UNWINDING
so architectural unwind_user headers on x86, arm64, riscv, s390, and
future ports are routed to the user-space unwinding maintainers.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index aa5ea0090cb6..efab106fe510 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9487,6 +9487,16 @@ Q:	http://patchwork.linuxtv.org/project/linux-media/list/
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
@@ -29280,6 +29290,7 @@ USERSPACE STACK UNWINDING
 M:	Josh Poimboeuf <jpoimboe@kernel.org>
 M:	Steven Rostedt <rostedt@goodmis.org>
 S:	Maintained
+F:	arch/*/include/asm/unwind_user*.h
 F:	include/asm-generic/unwind_user*.h
 F:	include/linux/unwind*.h
 F:	kernel/unwind/
-- 
2.98.0.rc1.299.g237ac43ce3-goog

