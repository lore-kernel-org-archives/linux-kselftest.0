Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798873929;
	b=d167KkyIO6QwxxrFXB3/nF2vgcoFv4Wilky6DUcdOpisE2PwXNPbKJLMBwE/kwU7Ytks
	 NgZvjLKYzZEXVlXoNxELmFEM0buj3hccIdWJoF4bFxARVwMP5rEC21l7PdfAuNGw9lLdR
	 fXT2a/TReF5JTP2GS03fT1Ouh6A9j4TUky2G6/Pts2ZRvSuOgKWcPWw0RZMuRdfnBaMcr
	 aG7uC7eUAvB5cSk8k0Cv52uJA3FKhyKyO22Reyauhvd7rsJ9563BNJtI9Y91fOEWJE/ve
	 72al2MIr7wri/WQIVNeFFij+Ir/WgvYh4no6Wj3uKcwkvqMmh0uRq+gR+vlb73TSU2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aRn10yknUGFwt1eySlMJ2w/N6MwMKWgJZmWTOgcfLGg=;
	b=JHfgFFHZ/LJHwXHAwHz74D9bv60AFNWVpPcoh6MOHL/w+WpBgT9sTwTn8zCpF4CeZ8F4
	 OsLGcAtl2XWoQMr20z7qG6PLboLwje2fsgZKdUVeBk/VZunHE8nhknKDPr6EokHw2N50A
	 9BDw0HX/1c2id78RFccUVksvbMi1UQDKqSo/a9WKpfaW4Ntvipi3/awmsz5SOl9AROon2
	 hRPAg39TRy9rmDgiipteR4p/J3KpkZZeDkYC+JWCXsPYGnpwx4xaAy+15dBhxPr7fMJF3
	 ViqNqDUkUraefbroOkFRA0ys/0LHuuAxO7foeddH0r0mwehtn/5HZriAF42K+eh/Ggg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gF6gNzqZ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC51606A685
	for <linux-kselftest@vger.kernel.org>; Sat,  2 Jan 2027 07:12:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DC51606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gF6gNzqZ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so18654975e9.0
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 23:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798873928; x=1799478728; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aRn10yknUGFwt1eySlMJ2w/N6MwMKWgJZmWTOgcfLGg=;
        b=gF6gNzqZ7wsPWIik5iMNZpYLrSGF4P0FcEwFG6QOzOi0YIn0HlsY6fjDK8zpXexzqj
         7499YzG1oxDPV522fEfQE2YmYpF6nUxcyw48ZJY4b0imsl4y/3eMIoIogfq1cOI/RK/f
         6/f6SvDxJj5QsItAHjrJUjKRF5N9zqZYjY43Tj3k2f/1XYob+sj6kz3KzOE2O6ciL7L2
         G4eQk/2mkrZWuvMn3hAzFwftlQCHU/oNuF/Mob+N9Au2VqTdXih9ANOuzwxn6ea/c0kB
         SKnBVXebVJa0AF4m/a+8oe6uGoUnseBHmFxUf2cjbV/YfHN+NBpCyea977O/F0/cCj4L
         DDvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798873928; x=1799478728;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aRn10yknUGFwt1eySlMJ2w/N6MwMKWgJZmWTOgcfLGg=;
        b=w/xzf/me0sOg1Dx7VJ8fuCYCjuDN+KiE2FauFTB2r0s+6MscRZWXJtuXMGnLBEmj2y
         ibdJxS87ob49gZeesiaaZJQbxoPyLvtG3hhucPkzhDYIe333rn2mqA20jlJ78dfmR/1w
         hT1leXxazBB5BGwZjbrF5XX32d17ShjoShmXlfxBBJ0xj0OYxoIdD8s3l0BSQX1t85Oh
         +xHGJaKe5N0bRlFJbYhtYseNokX7T3LTk54k5RYrcNmOJyKDjcEBcYbVBIASK9pI2w3e
         xoiY1HL7gH7CuqtBtPAAxmuFzJzbYmI/EjK4rjZi3tCH3mvwP+S70HBy7BilEJREF0f6
         jhWQ==
X-Forwarded-Encrypted: i=1; AL+hErGBFk915Enxt9fPiajtv3DZU4hPclDUqx/GAwTtcGMO+rl1nTxVli1s6gveLatQgtOnUIuPRxYOja5O1ToBffc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHopFiPu+HlCHGjIBovfdsN667AcfnrCQi9dlsHYmuuXfV5aVDF
	jiUwVpDTX7TK0Oufq9H/e2MwYBItYtwKdmnYIh1TUn8Yghw1dHv1ZV5y
X-Gm-Gg: AZFdTZfAPEVheQR/pe+kONwZxa0A49xCTbk68zq/AplofI6Qf2eD+zTw6/oDjBdvCZ3
	xM2JfUq5Nl5TkIw54bIPLikrJYkrtBMly4qKaY3urw2Qjjq4ZmpG2/sAKsemcBvPk9c7nMI4oGd
	F0gv5mz0nn+skceo0lQTD6HHDunRpiTTwfaa8WL/8ok5EQkSIZOiaSgpjzU/ZxOx20cqFfAkRM6
	Nnvppgk+LQmTjLCRuLi5xgfym4kFR14mlXCShldNzS1khXNK/cHbPbUjonUdffqKXgF9tmNgj/Q
	N2u2okFMofyyxW66utrForhgzA34Z+j/htK/+JL+mC8hpWTaCMHmN88ibSTE+Gou7LFz4eiUnzT
	6OWVysneYeGa+87eOcBzWLzzfBByReY85Ttl5e/Vf15szfee1A0vdMsvFX4NqJ+n02jKDMTwy88
	TJ+at+h5zqrWObT7gqEfolct4Gege3qxclszfL0oYB5gdXS8pRYVA+vzakWsRXYJ6GDSWbsTqlB
	5KG1YoDq3SrYe/zvJPZsYspoQ78KIDJNiKKVqPuy+xur2FGx/R3goZFtrNWv+zEa10LAYOLNMxF
	SK/FnFCtXNNTeoYIa8jt7g5CHpoRB8ZjDAlKoel+d6mW5Y3IOsSAs7jQZgzpxW75z1n1zsANSly
	l4cVjZOqYKxNQOg==
X-Received: by 2002:a05:600c:34c6:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bdcf8e36d6mr484609845e9.31.1798873927263;
        Fri, 01 Jan 2027 23:12:07 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.16.242])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm728456775e9.0.2027.01.01.23.12.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:12:06 -0800 (PST)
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
Subject: [PATCH v4 0/4] KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
Date: Sat,  2 Jan 2027 12:11:54 +0500
Message-ID: <20270102071158.347246-1-haseebashraf091@gmail.com>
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

Architecture details (trap priorities, register fields and encodings)
were first confirmed with Arm's "The Architecture Speaks" chatbot
(https://support.arm.com/architectures/tools/the-architecture-speaks)
and then reviewed by me against the Arm ARM (DDI 0487 N.a).

The series applies on top of 87b69755cfd3.

Changes since v3:

 - Patch 1: do the conversion in 128 bits so that it cannot wrap, as
   suggested by Marc, instead of special-casing a zero result.
 - Read each timer offset once in timer_set_traps() and
   __timer_enable_traps(), so that the timer and counter trap bits come
   from the same value.
 - Fix the comments and the Kconfig help about what AC04_CPU_14 traps:
   the counter is also trapped with a non-zero offset, as for a broken
   CNTVOFF_EL2.
 - Saturate the value given to the hardware to all ones when adding the
   distance to the counter would wrap, as in the other path.
 - Selftest: also run the far-deadline check in a VM whose counter
   offsets are set to zero with KVM_ARM_SET_COUNTER_OFFSET. The virtual
   offset is not zero by default.
 - Selftest: skip the far-deadline check if CVAL is narrower than 64
   bits, which the architecture permits for a narrower counter.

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

v3: https://lore.kernel.org/kvmarm/20261230091347.346701-1-haseebashraf091@gmail.com/
v2: https://lore.kernel.org/kvmarm/cover.1798440271.git.haseeb.ashraf@siemens.com/
v1: https://lore.kernel.org/kvmarm/cover.1796901286.git.haseeb.ashraf@siemens.com/

Haseeb Ashraf (4):
  KVM: arm64: timer: Don't report an unexpired timer as expired
  KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
  KVM: arm64: pkvm: Let the host emulate the vtimer registers
  KVM: selftests: arm64: Test timer deadlines 2^63 counts ahead

 Documentation/arch/arm64/silicon-errata.rst   |   2 +
 arch/arm64/Kconfig                            |  21 ++++
 arch/arm64/kernel/cpu_errata.c                |  34 ++++++
 arch/arm64/kvm/arch_timer.c                   |  70 ++++++++---
 arch/arm64/kvm/hyp/nvhe/hyp-main.c            |   9 ++
 arch/arm64/kvm/hyp/nvhe/sys_regs.c            |   3 +
 arch/arm64/kvm/hyp/nvhe/timer-sr.c            |  12 +-
 arch/arm64/kvm/hyp/vhe/switch.c               |   8 +-
 arch/arm64/tools/cpucaps                      |   1 +
 include/kvm/arm_arch_timer.h                  |  62 +++++++++-
 .../kvm/arm64/arch_timer_edge_cases.c         | 114 ++++++++++++++++--
 11 files changed, 302 insertions(+), 34 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.43.0

