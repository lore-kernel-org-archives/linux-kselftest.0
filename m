Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912021;
	b=cciXhY/+deCu8TWhiAQSgAe/9yrTI2aqQQ09wNkxtSRlzzNbBOks2T3tgND+hPbK+ApE
	 iaZrqspJnRWPf1j37LAhWTnJWTQFsK9WIcWh+AcBRYIRO3eg4srswgqm9cTGrvhl2w6Ea
	 kvVf0x4mSLO31/TlasQNwIPjzuzyIR2tA/6YZM9OpgO8f0F1yr+Rwjf2RO5GwDZnDarOa
	 HcqaeypgIAXWxD8Kf+9OftkANCbyCf2HUhiNiCRfoDjmrxMhKscN6TvGEfSyKn3vwEdKx
	 +nz3OweT+4D6rG57eNY0VoMRz8Ic9Wo9YcMKlYY6JbyslvBI9fZ7ZjKTwghQiYY5oZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gP7+LxNN3qsYOOcXTRXihwKaclhAGSLEYaR9p8MTeXc=;
	b=CDpM3JKKivx1rEwKgJ85ImnPTHOqmQadiEUEo4ZW0ewSX+l1EnNe4bEvYnb1tIldUHXF
	 +/A/FbRk2WQsxUhTHp1C1Ls6OMRUeFXeDUx4PD9uk8Y2XlyDmXVixaW91FeTEkBTAk5yL
	 CDc7wlt1opL3QCfsje4/4oV5QG4UGrtaX7JuHvF2Ld+GYZXfVJnebHRugSB8AzFytHr4m
	 ASfaX16I/nhgNKFS8qSWLu8UED10YYo2TZMFoXjVijfjaLHf2xOkkIfns3MOnF6rf8hT5
	 4y01rvWaI0Dv4SEwZRdP5yslXMHlPF/dv2RfkstwTMZO6uTmK70fLc5GSj3+SEYfFJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Edr7R4Dl;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF66E606A32E
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 14:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF66E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Edr7R4Dl
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so11439275e9.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 06:13:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912019; x=1797516819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gP7+LxNN3qsYOOcXTRXihwKaclhAGSLEYaR9p8MTeXc=;
        b=Edr7R4DlD1JWujiA77dsOWU3AerU0bBA9ls0cON1iAFuhjC0NeRcQAukAzpTHP0P91
         o23DE1K/YZf1AGcU5oCGW2nPurIHlqdkUB4LhSa6n9jxX/n8yGc68pwWnoWbt7xizvp7
         KquCrYt6696Z+uiMGLeN9UGykkeuFFdXauERgglkAczSEwbZbk+/eQlUHGvbnZ1zqoOE
         kcGXEFid/o2Abfw1/JHYKB3BjaF8hwjG/3VKKF+KIXbC+8WxmSEMc3mhWr9bf9OJKFKh
         yojDfTsd47Bod30vML24pK4h8ygy3rc4YrkHDo18HZ/sXSRBWXA7XirjUeBlb+BSdBPu
         jTeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912019; x=1797516819;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gP7+LxNN3qsYOOcXTRXihwKaclhAGSLEYaR9p8MTeXc=;
        b=JLWIdknwTJ+PCrjkFu3UI5iI/e+haz0l1vmHafRBIIwUGVuPQ7Emu13/694+LRulpu
         +BoIOVTyyA/m4zeDLRhw7WeI8TKcyCJ8sw9hfw9SwQRDxkpmdAa7UdxwbW5mePLb+rEI
         Gtvx841ic6ApZSu4Pgx41hojrikqFwrJLczb81IT2MF3sEODrUCZTLS0YOiNVXRjVsoZ
         HQV4DQqXm8rx+7m5NMYaHjzSV4mOU//qZCWjM0u9cbjkcXb6vdh/mA2P1i/j3Jbmt940
         RO4YbP+f1VE6ffDnKpE0Aj8xnzflOfrJcluSUE3lTcA1QFzlcCWfrnI0/kZsfEZiSUWI
         tm1Q==
X-Forwarded-Encrypted: i=1; AL+hErEIH8//SfClsKhOZ7bcIju9DtfrvCfNc8pYz/dozLBw3jep58Eez/18uNOqX4CuThqieJRBqtC208lOSa0jcA4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qcaJXpyeWTt+DoGmsWOj8We8KoyuZx0XUmq6K6RlMEXgkO40z
	JSNN/YICsq/m/FqT3Vc5tpPnCR/9esW0uSdk37KuaJPCVv4GC8p5WhkU
X-Gm-Gg: AZFdTZdIQXUT3t96JdtJOu383dErSXAYrAH3/hb1vZAlSwrxPRHOdGYdNRkfJjt6oat
	FLjk7OnbYtsLEvNLXI+6lI2vfv1yc4Z5SO8qIAbnhe7yaKIXszA1uNa3CXtpAlr7QXHybspVu0G
	VoCDAB7D3FIX/RhAVVROrLRSrwFUI/w1qBl1nf1+2EtdZtynXt8SuF3jQ7tI2blIGlgFUF1DABS
	e6pa5y/oOrq72ml1gNqqCAeg2F/W3h2EE6PrlYgJmD/kZnkQlZ28gs73AszpB8UmUYqu7zu/x+c
	1C0oOpqUBXrXCtHwhOQFgMGk5U5bkI8QuBs864KAhREbkVB+TfzM3DP82iC0oRIMGKC9FX1RnR8
	VIjX5wp0iGWSdek7kWf+gCb4c3YVXRLdZbJDNTqFFBsPx3PHmGVBqdj4GMgaDMN2hzp1toAjDIZ
	dAZZHn4TDhGDME50FTC8mZG7R/+7GYLxBce5PUrYeriFrpSkbZBvka2BvYRkvuqOX55fdDsCEBw
	KRecRWyonaDHrETV6sM+jkIWO2VbG8hMGCx4seDnRGj7Ym9G5Ddwh+L2Q4bx8s2BIYPLztj4oZJ
	H9TEmIoL6yWGmDeE7ZEnlwrlyxDelob0K2DCcpN2UtiLx7EFaxxt+CJZ6oGnQ6ld7C2PQHMOqSr
	f/JvLJcBCa7Phxob0xwS6KOdRNqB0
X-Received: by 2002:a05:600c:17d5:b0:4bb:665c:a078 with SMTP id 5b1f17b1804b1-4bc0ed373ffmr81204545e9.28.1796912018769;
        Thu, 10 Dec 2026 06:13:38 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.15.109])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0f803sm26137395e9.3.2026.12.10.06.13.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:13:38 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 0/5] KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
Date: Thu, 10 Dec 2026 19:13:23 +0500
Message-ID: <cover.1796901286.git.haseeb.ashraf@siemens.com>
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

AmpereOne AC04 and AC04_1 r0p0 (Ampere erratum AC04_CPU_14) can invert
the timer condition when the compare value is 2^63 or more counts away
from the counter. A guest that enables its virtual timer with CVAL set
to all ones, which some guests (QNX) do to leave a timer unused, then
gets an interrupt that never goes away. The guest writes the hardware
registers directly, so KVM cannot correct this when it restores the
timer state. Ampere's workaround is for software to keep the programmed
CVAL within 2^63 counts of the counter.

On affected CPUs that have FEAT_ECV, patch 2 makes KVM the only writer
of the hardware timer registers:

 - CNT{P,V}_{CTL,CVAL,TVAL}_EL0 are trapped in all contexts, and the
   guest's CVAL is kept in the vcpu. Guests read back what they wrote;
   ISTATUS is worked out from the guest's CVAL and counter.
 - The hardware is programmed with timer_hw_cval(): the guest's CVAL if
   it is at most 2^63 - 1 counts ahead of the counter, else the counter
   plus 2^63 - 1, and the counter itself for an expired timer.
 - The value is derived again on every vcpu load and trapped access.
   It stays valid for 2^63 - 1 counts, but not across a counter wrap.
   The hardware cannot evaluate such a timer.
 - CNTPOFF_EL2 is not used on affected CPUs.

Without FEAT_ECV the virtual timer registers cannot be trapped. KVM
then prints a warning and the guest timers remain affected.

Patch 1 is needed by a vcpu that blocks with such a deadline: the
cycles to nanoseconds conversion of its background timer overflows for
a deadline like UINT64_MAX. It is a fix on its own. Patch 3 adds KUnit
tests for it and for timer_hw_cval(). Patches 4 and 5 add KVM selftests
for far away deadlines, and for the virtual timer offset and an L2
timer in a guest hypervisor. These test patches (3-5) are optional;
patches 1 and 2 provide the fix and workaround.

Testing

The series is posted against v7.4-rc6. None of the runtime testing
below was done on that base: it used 6.18.29 with commit 49930b1b557c ("KVM: arm64: timers: Compute an offset-applied CVAL from the current count") backported,
which this series relies on. That commit is already in the base.

Build, on the posted base:

 - An arm64 kernel with KVM and the timer KUnit tests was cross-built.
   Both KUnit cases passed under QEMU.

Runtime, on AmpereOne with 6.18.29 and the backport above:

QNX was chosen for correctness testing because it programs CVAL to
all ones, triggering the erratum.

 - A bare-metal L2 test that enables the virtual timer with an all-ones
   CVAL stalled without the workaround. With the 2^63 - 1 limit it
   passed 10/10 runs, using the QNX hypervisor as L1. In the same setup
   an L2 QNX guest passed 20 rounds of sleep, periodic timer and
   timeout tests on each vCPU. The originally reported QNX failures at
   L1 and L2 were also reported resolved. Timer checks passed again on
   an existing two-vCPU L2 QNX guest. A further L2 probe checked all-ones
   and deadlines around 2^63, including reads bracketing the crossing:
   CVAL read back and ISTATUS remained clear.
 - hello_el2 and arch_timer_edge_cases, built from the running
   6.18.29+5 kernel's source package, passed.

Performance

Xen as L1 with Linux Dom0 and DomU as L2 guests was chosen to measure
the workaround's impact on normal Linux workloads, which do not
normally program CVAL to all ones.

The A/B runs below used an earlier revision, believed to limit the
distance to 2^62 counts on both sides; the compiled limit was not
checked. Host: AmpereOne with KVM nested virtualization (VHE+NV2), Xen
as L1, and Linux Dom0 and DomU, both L2 from KVM's point of view. The
workload was a synthetic 1 kHz clock_nanosleep loop, plus idle and
CPU-bound controls. There were three runs per kernel.

 - Median wakeup latency: +8.2 us (+5.7%) in Dom0 and +8.9 us (+7.2%)
   in DomU. The 99th percentile: +5.2% and +6.2%. No wakeup took longer
   than 1 ms.
 - CPU-bound throughput: -0.14% and -0.12%. Idle CPU use was low.
 - VM-wide exits per second, counted in separate instrumented runs,
   rose by 20% to 38% (33,060 to 44,099 per second in the Dom0 1 kHz
   run). The counter covers all vCPUs of the L0 VM, so it is not
   specific to timer accesses or to one guest. An increase is expected
   from the added trapping.

Haseeb Ashraf (5):
  KVM: arm64: timer: Make the cycles to ns conversion overflow safe
  KVM: arm64: timer: Work around AmpereOne AC04_CPU_14
  KVM: arm64: timer: Add KUnit tests for timer helpers
  KVM: selftests: arm64: Test far away timer deadlines
  KVM: selftests: arm64: Test the nested vtimer offset and an L2 timer

 Documentation/arch/arm64/silicon-errata.rst   |   2 +
 arch/arm64/Kconfig                            |  21 +++
 arch/arm64/include/asm/sysreg.h               |   3 +
 arch/arm64/kernel/cpu_errata.c                |  15 ++
 arch/arm64/kvm/Kconfig                        |  12 ++
 arch/arm64/kvm/arch_timer.c                   | 157 +++++++++++++++--
 arch/arm64/kvm/hyp/nvhe/sys_regs.c            |   3 +
 arch/arm64/kvm/hyp/nvhe/timer-sr.c            |   4 +
 arch/arm64/kvm/hyp/vhe/switch.c               |  11 ++
 arch/arm64/kvm/sys_regs.c                     |   6 +
 arch/arm64/tools/cpucaps                      |   1 +
 include/kvm/arm_arch_timer.h                  |  37 +++-
 .../kvm/arm64/arch_timer_edge_cases.c         |  99 +++++++++++
 tools/testing/selftests/kvm/arm64/hello_el2.c | 160 +++++++++++++++++-
 14 files changed, 513 insertions(+), 18 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.43.0

