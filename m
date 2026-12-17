Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486450;
	b=lxAwyMYykSAteu/Wo+INhW1o6pw6Q70fDXgZQwo0EfvTGwjXPFRySKuiWy2OQNBWCJvu
	 y/eUYSGMqoFk1xnp7WNAZdBkl+O7iuboaJ+P+TNs/X6sk48YkRGcEIwgfKLr3EKLKZnSr
	 LW6jrA2qhzBSlVPYNz3KyBZdMDQBhvwGJ22hv+FvWf3AActxW5u0ErrSlJPCSZU9xEkb6
	 SE1tcYcz0XTmDh2CHyYag6WwHRlQwWuTmN1hik/KGvEe0VGyrZxHZ5CIz2C/hZ388wLmP
	 z3TD/zz3pn0Bm+oIRhHciuCPB9qBTrOiDOZM90JCu3YpbfshsxwBMt+RxW8bSpUwUlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=CWcKMBkYy5jQ+tQO9/tmSwQuASZJW7HrL0gndVdcH8I=;
	b=D6IyyM/Eli5x474v82OFHctSWo4FSAKOAf4QgXeNtS7BvLGLgIugyNTkrtu2xtgVEw9w
	 LkjQZbP67/xcS3iP4KQCiKcMKac4Kfi/F1JRqM0ElAuCjsFjthI9FcCr/DbR4tCwBYASC
	 4KtVJ5gG11FLI2Wf287YJ4KjxGpYY5cVMMfdYrmgN0c0p7XAQZblyKyBLzG1bbaOAG5X7
	 YJEPefpR7uzXnUoyRd6b/U/lgE4yaUllFlon/cHNS7iAmK9RHBdqoqrx/wS55rIvO6BN+
	 CeKrOqSrQJAhH4u3iUHb+s1o9bmZJ0pCZkx/mfeu2lk/JJ1z4jHSydP2rWt6/2rSfHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EwDprXPf;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4585E606A33B
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 05:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4585E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EwDprXPf
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d6036854so1038951c88.1
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 21:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486447; x=1798091247; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CWcKMBkYy5jQ+tQO9/tmSwQuASZJW7HrL0gndVdcH8I=;
        b=EwDprXPfEkQtkELOooTVXSQ9fwJD+xGFykjqBveU5q1N3A77XnJqoV/XwcPRcFa4UF
         eIdxCqykFRxF1hzkyAv8XBxF9NHf2oihwIcJcEq7VgBLh8Y6FIRupvT8SQClAbJbbEXY
         95t1tXq81G4V6WimFskhhlKB6VjjBllqyb74Ki4oAlzC9o8Lgdalqnpc3l0vnC/DcQ4d
         87IeVRWvTexUP8h6opAj3xzSXu/pRv6EJ4O/diLnuQ4RGgf1WABeCOHJUYdVmiAAUTUn
         aTCszfotYVbmvWshE9bfw/NGppZUpqLhPuKg6J87Xz6v6du0YmhFahWJ64+vDoSYuDds
         mPHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486448; x=1798091248;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CWcKMBkYy5jQ+tQO9/tmSwQuASZJW7HrL0gndVdcH8I=;
        b=a5dQ7NygGTXFdRHMBpFK+3QyYU/IUq3BmG8PivRRQ2Ybwu0q2YAuup+mZaBl7IgK32
         SItKxLg1etT5+DQgZptnUqC3iT44BTB+sCN8ZvVaqdTcj4oiKPtM9J/BbnCmwar1Jx69
         3FOOrhdBEiDBrNZlTYzZgor8+mjcIAxVN6Faen98Vd45/JVKQj9UiWY46VBUr5IPBRht
         I4vlTPkryBOx+soMq0qdF+uQfbgr2VtIKDL0btA1RNEW1KC3wUI+2DT2WMscywB8vKLm
         1ZkgxBDleNlAfRMBBr+EF13cPNIoJkRnUJ6jIcoiArdRiQdHLJtY7ssBsyRaKjKgsxWK
         xs6w==
X-Forwarded-Encrypted: i=1; AL+hErE+/IuOjQJ4Dhj1g9ys1jyUgYy1EqZSWQKNoQYgZ0VexS4SBMNgDEEl/MKBKXkv0FmLQQVfB5R4RYZ6KF2o+RI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4YwBhcKZORBQjQVCFQP6b4N1vVY0FL8Oiw0VwrYwz6J6A6Cmm
	zRnD9OgZmDniQLr79vLRZ6bsamG1secQeERM2FkDt1SG5y5BJjyFsGtsq3TaWkt4jdmjKl2hsVe
	KnelMGuh1/g==
X-Received: from dlgx7-n2.prod.google.com ([2002:a05:701a:ccc7:20b0:1b6:2474:edbf])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:695f:20b0:1b7:8522:1de9
 with SMTP id a92af1059eb24-1bc0a40d5efmr702912c88.7.1797486447189; Wed, 16
 Dec 2026 21:47:27 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:25 -0800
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
Message-ID: <20261217054630.1711222-11-irogers@google.com>
Subject: [RFC PATCH v6 10/15] s390/vdso: Keep function symbols in vDSO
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

From: Jens Remus <jremus@linux.ibm.com>

Keep all function symbols in the vDSO .symtab for stack trace purposes.
This enables a stack tracer, such as perf, to lookup these function
symbols in addition to those already exported in vDSO .dynsym.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/s390/kernel/vdso/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kernel/vdso/Makefile b/arch/s390/kernel/vdso/Makefile
index 54bcf2984ca1..c8a1760d662a 100644
--- a/arch/s390/kernel/vdso/Makefile
+++ b/arch/s390/kernel/vdso/Makefile
@@ -52,7 +52,7 @@ $(obj)/vdso.so.dbg: $(obj)/vdso.lds $(obj-vdso) $(obj-cvdso) FORCE
 	$(call if_changed,vdso_and_check)
 
 # strip rule for the .so file
-$(obj)/%.so: OBJCOPYFLAGS := -S
+$(obj)/%.so: OBJCOPYFLAGS := -g
 $(obj)/%.so: $(obj)/%.so.dbg FORCE
 	$(call if_changed,objcopy)
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog

