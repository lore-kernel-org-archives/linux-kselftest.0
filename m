Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622038;
	b=38vZnTdN3bIuaBNJj2JfAy50pDV4JayAWHa34T2wHGuDMJ0x+sptU7kFru0PzWaU96O+
	 u4OIkFoADCizaC/n/4go2QNhDNz+rUoPcjtA0zf+1XPjHpazRBrqoB5JeW5j5xoWR2oMo
	 N9wjUIRCEUF4aX1OQUglyKLYPkubBcYqSnoUpAIm/9++YcHyqicypwJtMn8n8qcuWIHjy
	 mXRorJt9qotE19vKeMI3NygccV1Pcraovnb1Bb5LieP3LsBAentGhsKk2Dd9VnEhsPuml
	 SFQxFHY554qEoYXkrRMYPgk6rz6K8IB4XOHAPWNYRb4EMK3ZKRy3dR8hcu0as2QLtiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GAKD/7vPn70n84CVgCJd8SKbzcB2MVTc2baWDoseZLM=;
	b=dE81Oap/Z9fyjkjIa7ZQGvxwH5PsecNP7chscloNbZMXTSEle8ZkWgSxdwkpxKP//AfY
	 lJWYYkPSeB/gS9JkD3CSFsPbDQkMYiR+v/GOGCm2B2/8EnxpI5FiJmjUVJAC1001uBLDv
	 L4O2eiGIwjq+Xj+Tnaai3Jx9nzVccjFU+qZbQwcQxuJZqPCL4jlUBO4AcHCtSqHIJwbaj
	 OvnSl/AxK8RD4jhlKngbl6Nt1AXgfBWsxY1HabdcYDXdQK3crozpHjjN2AUQJxJnzvLGS
	 5DY8MpMWOwDFhSZ6NsZYq4sYJAUJDzT87ZF5Ist6Rpdy02QMno23EnbVQkBy2zuqg2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iaFi0Z80;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B17B2606A688
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 09:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B17B2606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iaFi0Z80
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso65549855e9.0
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 01:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622036; x=1799226836; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GAKD/7vPn70n84CVgCJd8SKbzcB2MVTc2baWDoseZLM=;
        b=iaFi0Z80y0bLPk9OFwMgIKS+2Xg/Kcg/p8yL6auBUgaMdmJCAlEXoA3ujTppBeBwOb
         HZYBaEu40m8VhIpBux6QmSLEV3QPqLrKmWTxXKheeOz7X7BhWxJtki0hgHzzSH9AAmIF
         FS82hLLKb2rAsCxTAY6LtMEn+rQkpQ0bjBRWrllPMEyQBm6v62wtaITb0nMui7CiVub+
         D71lo+xk/CbrZcHJ1VRYegm0R29zql6MH2kCypcMbGYToueWAYHJJpRi4CEqfwbMg/hy
         9Nixk9d2oh5UaH/9d8H9GBgI6HeJeMV28Q29a4q4Bdg7JqJn+OyPr2JFuLWuvY3QcyzX
         m11w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622036; x=1799226836;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GAKD/7vPn70n84CVgCJd8SKbzcB2MVTc2baWDoseZLM=;
        b=pzV+dr8cMLRpNTMNidCVvihtQV7wWj8A4cV7bqacwI5XDx7qQzeIOPPXEOwmng7i0E
         KXsVlgcbLqZCO6L9Lzw9eA6vKK1j1yZ9dEM2HVyQ26oL9Q4pe2E3zGPEdi/Xv4cMc0H8
         mV5BCgT6NA2hRiH9tf39J1zFo/SJtNIdHuy+3n1PxxOpn5KjuZnMq5kHQ2i9zrRjyn8z
         Uri7xVouNGvbnMTAGax7kjClUIiJ0oWlix22jy7JxJC0A2npMuerjKvSirSGEtR70rvQ
         1tsu49mtNTxzq9FaAbOwJ7hK5utYbiUt8ZQoGrZ7acTCkf4Rd5ZtXQFPK94ys9C7ibrj
         AOEQ==
X-Forwarded-Encrypted: i=1; AL+hErEHhGfNB6vdtIRpDjzvTgM0LPLpVE/+yR6Z5E0VrdlFOqCvamE6ALkW4WCqWLSUZhC1pJfw0MQjuNNfo7AMTJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAl31gOibZcIORL2gn4hXleQg80QQ2JIzRe+DVOWs3OlOra0Q2
	nUZU/fiFQLPBHpLCP3FxPWva6HVl2cq6PpjKfKNjEyAu/tMJ16lmZ9Js
X-Gm-Gg: AZFdTZcOsDrEWvfZr13GCxjRncxdxjxzH99+BcGA3j+PY8Bn1b2lyDoBitjOvJ/2OPM
	2Ee9Uisk6eapwUwUBQHX3b/cCFXHHOQetQGahHsqGRAEz3noxKNx1p3Gv4ep8LZk897e2W8jcQk
	4ZggCXk9A5gSnC5ovyecnD8MNKRxHFxkG+RGjHivHHa5n0yEEa1hAcHEW99sJie2VbyVvPKRMpw
	GIBPWky6JZHC7Y/nlQ6PTxHM1pohkSJYI4PxmnycnPDq60SrG9S85zCuY2QcCCmT/JW07OLs0aE
	4mekjER+xGOYdZj+tDYWGXtJwXU2wRyriG9J/tz9yhnuK07KkNbAtZOULbqhqZCIZL9fk7OTKkC
	egDMm622Nl+pHozUqUf5KfMScuHQf15EQ1TKEnVjBlXK3Mar/66fS+wUXVdfYAZNA+J5c+9WbN2
	3a1PM7tXoEBz9WxnqF8K0ucnTRLQvLYr2F2GmGK6zni1JC8o0ch1sj6gQwcMIEHqTrzR9ztxStH
	bj6j6NCsdUxYX/gm0JwD8M9Vr/hClZczMu2QXBSoxB5a/c2eB57346j2Kd9yZiboLzthspe0OIF
	iHpU7ttwEIXl8F6oC83y5G1uxLs1knX1MV6lZKGO2pNApXwEpSrUbCOo8gV13ez6wS8T5rTRIiI
	S6wR/KljPvzrkdw==
X-Received: by 2002:a05:600c:3509:b0:4bf:3937:a99 with SMTP id 5b1f17b1804b1-4bf39370d84mr121370125e9.11.1798622035897;
        Wed, 30 Dec 2026 01:13:55 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.39.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm346351305e9.0.2026.12.30.01.13.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:13:55 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v3 0/4] KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
Date: Wed, 30 Dec 2026 14:13:43 +0500
Message-ID: <20261230091347.346701-1-haseebashraf091@gmail.com>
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

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

AmpereOne AC04 and AC04_1 r0p0 are affected by erratum AC04_CPU_14:
when a timer compare value is at least 2^63 counts away from the
counter, the timer condition can be inverted. An enabled virtual timer
with CVAL set to all ones can therefore assert ISTATUS and deliver an
interrupt that does not clear, which can leave the guest stalled. Such
a CVAL is a valid deadline that any guest may program, and the
architecture requires that the timer does not fire before it.

KVM already emulates the timers for a broken CNTVOFF_EL2 and for a
missing CNTPOFF_EL2: the registers trap, the vCPU holds the guest's
CVAL, and the hardware gets a value derived from it. Patch 2 forces
that emulation on the affected CPUs, with a zero offset too and for any
host mode, and adds the only new logic: a limit on the distance between
the CVAL given to the hardware and the counter, in timer_apply_offset().
As for the broken CNTVOFF_EL2, a guest hypervisor leaves the erratum to
L0.

Patch 1 is a separate fix: kvm_counter_compute_delta() can return 0,
which means expired, for a timer that is far from its deadline, and the
workaround relies on it for every trapped CTL read. Patch 3 lets the
host emulate the virtual timer registers of protected guests, as it
does for the physical timer. Patch 4 adds a selftest for deadlines 2^63
counts ahead.

Testing
=======

The problem was first seen on AmpereOne with QNX as an L1 guest
hypervisor and as an L2 guest: both stalled on a timer interrupt that
never cleared. Both stalls reproduce without this series and are
resolved with it.

Under QEMU TCG, with a test-only CPU property that makes the generic
timers compare signed, as the erratum does, and the AmpereOne MIDR (TCG
checks the behaviour, not the timing or the performance):

 - Without the series, the existing arch_timer_edge_cases test fails in
   VHE and protected nVHE mode, and the plain and protected WFI tests
   reproduce the all-ones deadline failure.
 - With the series, arch_timer, arch_timer_edge_cases (including the new
   far-deadline check) and the WFI tests pass in VHE, nested (VHE+NV2),
   nVHE, protected nVHE and protected hVHE. hello_el2 passes in nested
   mode, and both protected modes pass the protected WFI test.
 - With correct timers, the same tests pass in VHE and protected nVHE,
   with the AmpereOne MIDR (workaround active) and with a stock CPU
   (workaround inactive).

The QEMU change and the protected-guest WFI test are available on
request.

The series applies on top of 87b69755cfd3.

Changes since v2:

 - Reuse the broken CNTVOFF_EL2 and missing CNTPOFF_EL2 emulation as it
   is, forced on the affected CPUs and also with a zero offset, instead
   of a separate code path. This is one patch, and has no host mode
   restriction (nVHE is covered too). The counter is trapped with an
   offset only, as before.
 - Drop the handling of missing FEAT_ECV: these CPUs always have it.
 - Do not apply the workaround in a guest hypervisor: only match CPUs
   that implement both FEAT_VHE and FEAT_E2H0, so that L0 alone handles
   the erratum.
 - pKVM: do not emulate the registers in EL2, let the host do it as for
   the physical timer. With the erratum, EL2 no longer writes its own
   copy of the vtimer state back to the hardware.
 - Drop the KUnit test and use counter values valid for any counter
   width in the selftest.
 - Replace the patch that made the cycles to ns conversion overflow safe
   with a smaller one: do not return 0 when the conversion wraps for a
   far away deadline.

Changes since v1:

 - Add a Fixes tag to the cycle-to-nanosecond conversion fix.
 - Remove the AArch32 virtual timer register additions and correct the
   hardware CVAL translation when the CNTVOFF workaround is active.
 - Handle the virtual timer accesses of protected guests in EL2 rather
   than forwarding them to the host, in a separate patch.
 - Require KUNIT=y and make the KUnit tests table-driven boundary
   checks.
 - Replace the far-deadline and nested selftests with one short check
   in arch_timer_edge_cases that does not wait.
 - Update the testing results.

v2: https://lore.kernel.org/kvmarm/cover.1798440271.git.haseeb.ashraf@siemens.com/
v1: https://lore.kernel.org/kvmarm/cover.1796901286.git.haseeb.ashraf@siemens.com/

Haseeb Ashraf (4):
  KVM: arm64: timer: Don't report an unexpired timer as expired
  KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
  KVM: arm64: pkvm: Let the host emulate the vtimer registers
  KVM: selftests: arm64: Test timer deadlines 2^63 counts ahead

 Documentation/arch/arm64/silicon-errata.rst   |  2 +
 arch/arm64/Kconfig                            | 20 +++++++
 arch/arm64/kernel/cpu_errata.c                | 34 +++++++++++
 arch/arm64/kvm/arch_timer.c                   | 51 +++++++++++++---
 arch/arm64/kvm/hyp/nvhe/hyp-main.c            |  9 +++
 arch/arm64/kvm/hyp/nvhe/sys_regs.c            |  3 +
 arch/arm64/kvm/hyp/nvhe/timer-sr.c            |  7 ++-
 arch/arm64/kvm/hyp/vhe/switch.c               |  8 ++-
 arch/arm64/tools/cpucaps                      |  1 +
 include/kvm/arm_arch_timer.h                  | 58 ++++++++++++++++++-
 .../kvm/arm64/arch_timer_edge_cases.c         | 58 +++++++++++++++++++
 11 files changed, 235 insertions(+), 16 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.43.0

