Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399178;
	b=MPB0omW46ZV88sRvjGUSDspe6EwYOwyAwx4jvqZjGjtfueY28uA+zq9y0ZY+j8ssXjgg
	 IjBr0BktTlRk7Hrx3Rl2qP4LYN2FXlQC7vUPEA60w6ILf1Zs/suCAhVFovbpTiVMsRNNe
	 rahgjLHZGyB9hnepPnae6dbCa1a0QpIgv6/wZUV8sLH44ozwKyF4bnmvw0uKxEbgbZW0J
	 YdDawRjaC0yUsuB53ANLlwGMyNVGnR8xatCVEjMSASF6ud/tysmhC8XC9cus9UQt4nO1n
	 MqPeeuaFBboSGxWsc86LZY4n17sKrg0ysHqtaKH/1t0ts5Aeb1UezN7sIDulOax9Xmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=m2WAGlguMENC1SC/bVEGK54h618zmQ2REJ2ueUgV2AQ=;
	b=x6exnhczLppYAZZK/Xug87a6MUXpXJQ5BCP0VW/ygGg/no0Z5JPYQQMfYPYZln2Oy+tB
	 7Cwzzk05cqQtvIDyUL+Ic1QORSr2KHJUVH2SgX076jhRdetNOIzu6//daGNDafKhRFWij
	 v7uEqJ+litlK0R7NEFPuksN+bCWoLXPQCip7hJQnFFTekwr+g0AX9M9R+s6f4YH9qEfNF
	 gzoaZ/puoLe0WfUNTMHbmwov/dxulTOVwqTCmR5Dtal+nxFhXmiVop6wbtJ2UUe6b4i51
	 SfFOWJfAbU6G4RcPdw1FACqxSw0b3GiG83207omXCl83JOFW123lTah+m7YaIJNKkCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jszXWvD3;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FCE606A33D
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 05:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10FCE606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jszXWvD3
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso2178465eec.1
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 21:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399177; x=1798003977; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m2WAGlguMENC1SC/bVEGK54h618zmQ2REJ2ueUgV2AQ=;
        b=jszXWvD3Zb+BSsZWrn3L7wZCGF+ULiQx6E/werm5XvLUx4uB/kXQO7AGJ1mlJjm3dh
         s4M/ypSu3Dy2Gji5jCoxzdBEbCAQ8Zc3PC/5hDJ3Gd8puU6ZlNccMPvH2UshtmjQiiIy
         k7SSs7z+JiTPbTM3F22k8p5EsOJGiNRTRVuAwVV9zToEbxhiBjoSs8hK5dSn9IEW6esd
         5DDC1r4iilRVoK0k3P8pugoXPzJDiOKOKOKaQQkylrTouGcSloMbA3ga2eiymyhj0XQq
         XiSAXiFEvvbstENZlRUIWRkuFMtERqJBaFYbpP3MpNvpV8p7zE/mLLoVluY2Tce5hl0W
         Mpow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399177; x=1798003977;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m2WAGlguMENC1SC/bVEGK54h618zmQ2REJ2ueUgV2AQ=;
        b=s7TU4gaMpRHiwdbt9Udt0vMI1/OyEVAFfIgk6SiPkwyQYraVxB7vQuG6qFWKQvScY/
         OdlM2naFPuxO0KG6io+usLyAt+u0nxP7FoQiUFWuQf6OiR9u06Aolreh9bD8cH9im8B6
         a8It0HhYmSHUXv2sdqe6fw7ZPAGjUMucHW8Az8LV58De/qIXFZIKlX7Z0lCIJyNzH71q
         W8cMCXNlSG0CQ8ViBcg8FMnqhQ/hWhanuVs+l1yBECkk2neyqMygJ+C3TsgmHY3Md3IW
         kb9YRKWtrgsa0xbfpJ+zbEe2JJF7siT7uhrYxoWGkenz9EarYR1tOe8rqYEGzfXEhJt7
         nCjQ==
X-Forwarded-Encrypted: i=1; AL+hErH9ckV+tOqazm5FBxUsjN8YdHgta6FgWhoU14Tv4QQF86uhWgt/BGYXYMaSJ/hSKQU93LooB7vKLe3n5kDMiT0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk8spMKodG6xK4HvGFYwlWE8YLTzaXHOfmwbEUFF6sgh/J6Jxz
	uvrDdyts5QQgrBNV/ccBxfiVjogTrcGu3cgnJjcZeX94BzOCWNx1NlnfkOXk11ZezUT3blRTyYY
	NEcrCZ2Qnlg==
X-Received: from dybdr15.prod.google.com ([2002:a05:7300:b28f:b0:386:9d73:d06d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:220b:b0:386:959c:11ac
 with SMTP id 5a478bee46e88-38a54377462mr2504471eec.6.1797399176926; Tue, 15
 Dec 2026 21:32:56 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:22 -0800
In-Reply-To: <20261216053228.145757-1-irogers@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216053228.145757-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216053228.145757-11-irogers@google.com>
Subject: [RFC PATCH v5 10/16] s390/vdso: Keep function symbols in vDSO
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, luis.augenstein@tngtech.com, 
	maximilian.huber@tngtech.com, gregkh@linuxfoundation.org, arnd@arndb.de, 
	linux-arch@vger.kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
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
2.98.0.rc1.278.g4ba0cf19fe-goog

