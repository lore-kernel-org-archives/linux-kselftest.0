Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798276455;
	b=V1Ir5mHh3AakqrSQaWMtI2yMZ4TLESYZhwkkx7rbln8rb83sxY2qztgUIKq0C8m45xtW
	 EDWCxoMbFTHzIH+tKMHlbsNZDYLZjE6lCHvKKHzELd2LzvSxignvHWsSPmdkUAM8KsUcp
	 5AU+nl8aSliB2DJmkFIQUpwtBVgO6eI6SGSOoUp69TNNjAHepCBepAqmGdCVSl6s5bHRK
	 N8vAJyhpBQhOrsaFjXAMVQmQ+LR8zv8f89YgjZREoyJdIXC/+LlTKjsplrj53CwFdtGMp
	 l+y7YptwBIFNnO9LM5i0MD2ysUY1pduDJ5fbhD3wXr0vW2/0PI95gcatF4wOOMcLB+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JktoxZrtqJTuSBh0FnPAkoXmWONYyfvaeRgIXl5EphQ=;
	b=vuLYX17xk4AafgHIYdaVkXZZAVX/sRPq6DXGlhWSACnHr1GBZVeiSAL8y8esWu/HLAEV
	 og3+8wxc1ENSBdowAhCp0UkHm/tT+XU10/K8IjSIKfe+rVVYNFUbAr+jPHwtzHrgM+sUk
	 WfI+96f6fmTBZsxkqLkL2OnRbtF4Pqpq4xinem54C/NrnVqE3WtcA6dZFypagd6+GyR8H
	 7KnC6wT9Xk4CpfL3wxilQDBob8erkUFLoYaOMixL1N/WhsHnl4uGflfiFOgB7MDOsdkgP
	 XxycepgXWUF5/Hzvuimq2GoHSXjI//gt8xbZjws2Zy12f4C6LESKGHV29tvGG6AL4zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuR2MHS4;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6073606A320
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 09:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6073606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuR2MHS4
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f72cbf9d45so28003415ad.0
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 01:14:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798276454; x=1798881254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JktoxZrtqJTuSBh0FnPAkoXmWONYyfvaeRgIXl5EphQ=;
        b=cuR2MHS4ZOtcB6og44OCJvCETiZoun+udm8TZNCsjmhn+vN7FBBHRW4MonToJBh7DS
         9y4+tjWGxyC4fiiO11pp05djRvYtRBVUfC2P9LMGXvyHaPfvSL2ErqhfgjQBCWXd68dH
         ZLLazBCgGF4la/kN03bvaWbjwZOSy0Ta6UNZd1teEsIAX+9cZl6W2XRnKSu+R0JVQUTR
         0M/xIsQ8IoDNVKemYn2XNOuBsSaNnMoD3JviXh6ChhNvcERAoSdOnKDfZwsfddk+ceLk
         NovxJBf+83maOWWkuwJ+2T1p4/eEzitkx6KFXKATnKqsdyAvalqR8lkYH4QYq4gPXAJT
         OCVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798276454; x=1798881254;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JktoxZrtqJTuSBh0FnPAkoXmWONYyfvaeRgIXl5EphQ=;
        b=O331mM4NZde6Nv8IPBd/XC9kG/T+kZNLdSZVP+etBhlIfzy23bBW+mngJumezduT4R
         YOUts0SGGaOA7JmjrXqQFLBgB6tg3uASGWKqYSxTBkc7VSZRkzI/JfBmeiGSrfvnSn7o
         EakD7POJuXGatL2i98rGIJWCsRjsp8Iw41m4VtmHiyEJiCEH7PphzaV+rWFt/BIzNcFh
         sJ13AkgLrv0yP+Qwqbi8UmkUIo7x544eo3UKD7JsiV6ukSJv+kHdGicgLa5ZO7i8AjTj
         R48lsUP3nVs7NQs3lis/UBDfrIsTO5wMqjVYvhcNfXyhJCAZ6j+ph2lkXx4ZQ6MWZ8uO
         4n+g==
X-Forwarded-Encrypted: i=1; AL+hErHxVAHqvZ2tKTXOVQLapVn+hb+TgfGzezC1+KNDIJ3TXPkF/iDf5A33Hh2kh5EyCrXaz815KoKPydhppcIj9Ik=@vger.kernel.org
X-Gm-Message-State: AB4q+uESmWty/15TzqR6kyg2ueqclSQc3bykfcFVgXwHBxaRdu4H4qqA
	LSz0LojTB6Ehz6oc1uyQu8BVFIzxXhsOe3MuQ13f8G8rz35rc4dFudT1
X-Gm-Gg: AZFdTZfp56DesuET3CC5oQS3qJB9FIEuklUvf8WEgkyUT8tjEU75DgrwjpHcM/N/nAH
	IY0o+6M0BnptXfhKZTKe9LG2CWUVx+iyPqywKm4s+vaqVUTe8MN/SNuYudlzkQs84uGAW8ZbLjg
	7i5EJQp6HvAawBllRTnzNczjmS4Hg7M2nk4czQGybm3UJ8Afkqjd4dRhWad1X1ZV7nDe9/LGsZN
	auQYS2SdEN4pMSiidw16/gtmybXpRJb2K3/cnqIurXe9jGyPqBWvVIBKbcIQ/RsGx0/DmrCegHx
	48glvN1YvaiSmUp80d8K/7xFbLTNBxc2oRtRpLmhW2MIMh4tJ1F/mLwCUrxAk1Y2v/IjEqrsy3C
	fpehrRNawMSw+TjwPM16v080yAREgbly810Fqj9yJGKPN721TWnjkgrlM8CyjrzzChD+tVMMZQ3
	76BNSOvQYwZJ44GVfJ6NN/TZc3V3KaLothQ81W9rWPN85G4D1LzjiTbAY6B51JYLvh8R/wwvxRu
	fKU2Rn3+SK99BjHG4Jfq/XGF9FDZPZGp4lKpIuuPsOst86HaBrJcWEY41DeRX58nUHey9bJRSUl
	gd6dmRcScNWWq1UHuTysIJhSwXnGtA4IgBSZUChCv8wX4JbixOrujHtJhV8gHNiPgvcIg8fyjXY
	mvqmLOzzVmoQ9j88igwTAzML8bwoFU+CXQMVTouGSONqFRmPYJDRWmkECNw/wcTNhDA==
X-Received: by 2002:a17:902:ce01:b0:2f5:626b:6fa3 with SMTP id d9443c01a7336-2f77214a94amr110097245ad.49.1798276454077;
        Sat, 26 Dec 2026 01:14:14 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm115557315ad.35.2026.12.26.01.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:14:13 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: "Paul E . McKenney" <paulmck@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Josh Triplett <josh@joshtriplett.org>,
	Joel Fernandes <jfern@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v3 00/17] srcu: Try idle expedited GPs in the caller
Date: Sat, 26 Dec 2026 17:13:38 +0800
Message-ID: <20261226091355.1070781-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Allow an eligible synchronize_srcu_expedited() caller to complete an
idle Tree SRCU grace period without waiting for a completion callback.
A cookie taken before the call still polls complete on return.

v1: https://lore.kernel.org/all/20261201161815.1637481-1-kunwu.chan@gmail.com/
v2: https://lore.kernel.org/r/20261211135630.1294602-1-kunwu.chan@gmail.com/

Changes since v2:

- In 03/17, recheck the original cookie before falling back to a
  callback on early exit (Zqiang).
- In 05/17, honor the selected parser and fix temporary directory
  handling in the writer-progress selftest.
- In 06/17, report a truncated final version as BAD SEQ. Only the
  patch context changes in 07/17.
- In 08/17, add the Fixes tag for the split statistics line.
- In 11/17, report Tasks RCU quiescent states between waits. On Tiny
  RCU with gp_exp_burst > 1, count completed waits as progress.
- In 13/17, handle an empty TMPDIR or one starting with a dash in the
  NMI selftest.

In v2, a scan miss hands the original GP to the worker and waits for
that GP. A caller completing a SMALL GP skips callback work when it
can lock the boot CPU's callback list and find it empty. That revision
also randomizes writer bursts, fixes startup progress checks, and
hardens the NMI checker and its selftests.

With the v1 SRCU code in nested x86 KVM, stopped-vCPU memslot move p50
fell from 8.95 to 5.15 us and from 12.58 to 4.77 us in two pairs
without bus registration. With immediate MMIO eventfd registration,
p50 stayed near 19.6 ms. On the v3 code in an arm64 KVM guest, the
reader-free synchronize_srcu_expedited() p50 with one millisecond
between calls fell from 5.3 to 0.48 us on 4 vCPUs and from 11.8 to
7.9 us on 192 vCPUs.

The writer-progress and NMI selftests passed 37 and 35 cases with
mawk, GNU awk and BusyBox awk. On x86 KVM, Tiny RCU passed with the
default burst limit, 64 and INT_MAX. Tree SRCU passed SMALL and BIG
runs with a burst limit of 64 on both x86 KVM and arm64 QEMU TCG.

Earlier directed tests covered mutex trylock and GP eligibility failures
with the original GP both completed and pending. Four instrumented
scan-miss tests returned on the original cookie without a fallback
callback. Rechecking seven saved x86 KVM logs gave six passes and one
PMU-off SKIP.

Kunwu Chan (17):
  srcu: Move callback mutex acquisition to the GP end wrapper
  srcu: Let GP completion take a size-state snapshot
  srcu: Try idle expedited GPs in the caller
  srcu: Check only the boot CPU callback queue in SMALL domains
  rcutorture: Add selftests for console writer progress
  rcutorture: Compare console version counters exactly
  rcutorture: Recognize completed writer waits in console logs
  rcutorture: Emit the version with the statistics prefix
  rcutorture: Report completed synchronous writer waits
  rcutorture: Use writer wait counts in kernel stall diagnostics
  rcutorture: Add randomized bursts of expedited waits
  rcutorture: Check NMI coverage
  rcutorture: Test NMI coverage result classification
  rcutorture: Test NMI summary field validation
  rcutorture: Test NMI console-log boundaries
  rcutorture: Document how to check SRCU NMI coverage
  rcutorture: Document directed SRCU NMI tests

 Documentation/RCU/torture.rst                 | 109 ++++++++++
 .../admin-guide/kernel-parameters.txt         |   7 +
 include/linux/srcutree.h                      |   1 +
 kernel/rcu/rcutorture.c                       |  84 ++++++--
 kernel/rcu/srcutree.c                         | 187 ++++++++++++++++-
 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 192 ++++++++++++++++++
 .../rcutorture/bin/kvm-recheck-nmi.sh         |  88 ++++++++
 .../bin/parse-console-progress-test.sh        | 147 ++++++++++++++
 .../selftests/rcutorture/bin/parse-console.sh |  49 ++++-
 9 files changed, 834 insertions(+), 30 deletions(-)
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh
 create mode 100755 tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh


base-commit: 68dcfb0e34ee3a9628f6b5ce7e06931b5248bb9e
-- 
2.43.0
