Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195019;
	b=ZIgzZuuV8htDFDXIWeqTOkeighu9fl4nss+6dIOUHd4/trJVVntAK466Wl9uFfsIXc6G
	 jgkxQFbUOh9tT98FJNUGT+ygT+6Y833Ff8TydPJIQ0bNhBIBdN5t9Li1Z/+3Ay9yQWDAG
	 dozWMI5DDercxoZkkwz+x7VBKesmBM+HZNcVIpAgzrOkJ9Xwb7dmVhijzcuWEc8CsqXZp
	 2QNhh7Z/y/AYSKt2ELerzgki00KY/3Stk4YcLGL6M206TdNCmw84j0CsFyrPV1MOGjYo6
	 9yjC73uAtVqg4YzOcBv/J48Bm6yuTnrqpO2XqLY9MGluTtrj0m2Ji5xV+SzHx3E8TTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AYLDQ+yf8AHdWNChzIaxivscwK5yCyOEEBVUQLHdUIE=;
	b=36sJRBqgookrSP8Ut8a7lM9itXYOSZ3AZ/BL2DNuruMru6DceyJL6/lr4MJHybDpz4OE
	 RWD7iq0U5ZN1InmHjKxBtgr/bOUhsKNl6CK/EN9JV3C06s96LjDtD18K5qbirRC4SPde2
	 Jg4ILf+nonz0Q8EK9RuCey3DVuxMAn3RaMaFJ5K2KvnxCCHEfTK3luDRoj6DKZrRHSyrq
	 51jXShjvFVi4rJ/mfPjbwTOycaosHLK18VT6INao4WZhwqqp81deqj9i37SxikaGAi5eH
	 nmEcYsxzkOLQDahcoL7wlD+h0ms/AWXKOeGR/8mUPG4DhfjF/vnreBcQE+Ye7gtqopQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DkmXwj1L;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F79B606A322
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 07:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F79B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DkmXwj1L
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385d8a00598so21923716eec.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 23:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796195018; x=1796799818; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AYLDQ+yf8AHdWNChzIaxivscwK5yCyOEEBVUQLHdUIE=;
        b=DkmXwj1Lqh4DyqpidOTcuXdqiZhDDeinHtrq1Xyc/mnCHXbKztS503sN3M1Xh4jGhG
         wWNyJL20qhhDyEScjBAwBhX5KzWqr8KqHDEo2GeEJAtXc6TcoODErn/AtAVLzbJfEIMv
         Z2Upbbdmc1ToaEmigXnyZ/DSsxGFV+BZ/FW+otWoxvLW1pZDGNZakPVI9ApAukIrIXgo
         /tpjvJkZ3XilP8yD+gx7cXYCP1PvddVz6HH0yFqBuPwgXceLJBpgzEP0EXtBS6QQzs5l
         nXNKIbq3ZtBGQv1TAvyUJe7v7klqPTX3ilfVmNGCtdourd+lMYi9pHRSm4dFOoTYK36Y
         Po4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195018; x=1796799818;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AYLDQ+yf8AHdWNChzIaxivscwK5yCyOEEBVUQLHdUIE=;
        b=xGVMvOO8qCxN7RNVkzfuQs8MuDC/hvOcqKra0JLD2TIFy4HixkQ2BYzr2PJi1EwP8P
         IEKU5Kt2Ajhza4SzKEPBhOkXI9St0qMLGeoY16yA8l9iyD3BWbp07G2EwOF4gdYJjqjl
         WdrbfN5ZBM1DBowBKp6TtkxMNtTJnz0htBtBERfqaA/w/4tjfxOBx6OvYaM6jCDFoBvD
         0N4U1o6QAUTqxxN8NXTOYs0skMpWOsvNtMgUzgTSgkalvHnjJg346v0ZTJ1wyMaK5AiG
         VKMeXPXwrnxGFD2ma2wKq4MNV4m0dKmU/SMtaGDvZqfL/8Meru0MhKmjxfJCPoiYB7S1
         SwFQ==
X-Forwarded-Encrypted: i=1; AL+hErHxbUQ2mP+P4y8mQkZIUvz6KptBvTQyCFlveNlPhM99OFQpvutJMku7AktRmgZL6Q11HZKSqjRnN/2sQAIo3G4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LUMSlVgX5BItt9WOJVyoOjvDAeMwvXezSGBfS7tNJNyMPZIb4
	+99o+Oq8a2nOTUdShbwowpnQPOiMHzJss6wq8VfACyh82Xy96Lo1NnzbICqnv+S2tC0=
X-Gm-Gg: AZFdTZfz3ymr0yN3O8y+RXUf/5Jywp5LlQMm3l/WMr8yQ7QZry5XXMJGIlzmBUJgr0n
	IBiXIfS8QRwaUYNgmuEMuggr1+GBESRD1TQiYciUlHbOtG+WI1j/EZdMNMSTfODJtK31grJO3pO
	Yle16ApRy8ZtqCwE8PixvPZ3xjddFTBeOmwHaKwH7fBVX7Ko/7SadBlo7lU1GQ4fJv2HLrgndJw
	uaJeYOxjm2Bs2SpxPMFsMO2nwG+NW0d2PlfKG8tHywh3vII+uNcdcGlou/BtLig6MoMlEjXOet2
	MthWR+kEV0lIUGMquj9S7yxg195b7XV7Zox2jnSfTv5seMXaVkxxOXZBUx/TmjrYbLJi5rtGZm9
	LHxZupco+vJoUpa28grfOIHFqRQiInlLuB9Uuo2Y/o+7esvm5usJYQBtaNhuonKnheLcUe3oz+t
	UnDe/hym1/1t3lqdImV12cGHiezLEU00hV9YfFvrkTket/TkftBbCsYsRWKgNJhKgNMK8/TBjwr
	Fg3nbuFGo/D5sNQqbaZ5x7Na43P26jjfJaa7a860TZELy6GkriqDbqdOgT80gIlJT2rWv5lYDbF
	IWgdOFVXGWpDi/ryfA1MPm0E/LXNgEDrw2N9EHFqrGIQuUy0CHC4NFSdwx4cjSu84T3OQ8yg1aa
	heRNTtIBs1L3QN51Mt6paRAsUvtc=
X-Received: by 2002:a05:7301:6405:b0:36e:aa5c:7851 with SMTP id 5a478bee46e88-38570355b25mr41258847eec.27.1796195017938;
        Tue, 01 Dec 2026 23:03:37 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([122.224.103.72])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm122961153eec.14.2026.12.01.23.03.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:03:37 -0800 (PST)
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
Subject: [PATCH v14 08/10] MAINTAINERS: add RISC-V SSE maintainers and file coverage
Date: Wed,  2 Dec 2026 15:00:12 +0800
Message-ID: <20261202070003.42491-20-zhangzhanpeng.jasper@bytedance.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

List Zhanpeng Zhang, Himanshu Chauhan and Clément Léger as co-maintainers
for RISC-V Supervisor Software Events, with Yunhui Cui as reviewer.
Cover the architecture entry, firmware driver, PMU documentation and
selftests in a separate patch, as requested by Himanshu. Also add
coverage for RISC-V firmware drivers and the architecture selftests.

Link: https://lore.kernel.org/r/as79MHtNYd-VbUug@hu-himchau-blr.qualcomm.com/
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 MAINTAINERS | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..c2d283895ef4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24060,6 +24060,7 @@ C:	irc://irc.libera.chat/riscv
 P:	Documentation/arch/riscv/patch-acceptance.rst
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/riscv/linux.git
 F:	arch/riscv/
+F:	tools/testing/selftests/riscv/
 N:	riscv
 K:	riscv
 
@@ -24072,6 +24073,13 @@ T:	git git://git.kernel.org/pub/scm/linux/kernel/git/iommu/linux.git
 F:	Documentation/devicetree/bindings/iommu/riscv,iommu.yaml
 F:	drivers/iommu/riscv/
 
+RISC-V FIRMWARE DRIVERS
+M:	Conor Dooley <conor@kernel.org>
+L:	linux-riscv@lists.infradead.org
+S:	Maintained
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/conor/linux.git
+F:	drivers/firmware/riscv/
+
 RISC-V MICROCHIP SUPPORT
 M:	Conor Dooley <conor.dooley@microchip.com>
 R:	Valentina Fernandez <valentina.fernandezalanis@microchip.com>
@@ -24128,6 +24136,7 @@ M:	Atish Patra <atish.patra@linux.dev>
 R:	Anup Patel <anup@brainfault.org>
 L:	linux-riscv@lists.infradead.org
 S:	Supported
+F:	Documentation/arch/riscv/pmu-sse.rst
 F:	drivers/perf/riscv_pmu.c
 F:	drivers/perf/riscv_pmu_legacy.c
 F:	drivers/perf/riscv_pmu_sbi.c
@@ -24176,6 +24185,20 @@ F:	arch/riscv/boot/dts/spacemit/
 N:	spacemit
 K:	spacemit
 
+RISC-V SUPERVISOR SOFTWARE EVENTS
+M:	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
+M:	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
+M:	Clément Léger <clement.leger@linux.dev>
+R:	Yunhui Cui <cuiyunhui@bytedance.com>
+L:	linux-riscv@lists.infradead.org
+S:	Maintained
+F:	arch/riscv/include/asm/sse.h
+F:	arch/riscv/kernel/sbi_sse.c
+F:	arch/riscv/kernel/sbi_sse_entry.S
+F:	drivers/firmware/riscv/riscv_sbi_sse.c
+F:	include/linux/riscv_sbi_sse.h
+F:	tools/testing/selftests/riscv/sse/
+
 RISC-V TENSTORRENT SoC SUPPORT
 M:	Drew Fustini <fustini@kernel.org>
 M:	Joel Stanley <jms@oss.tenstorrent.com>
-- 
2.50.1 (Apple Git-155)

