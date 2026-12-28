Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441471;
	b=KHMJrQRqGc6B78MjkxRKd+12iJ3lf3GxW5B3ppL+GGjB4m5xDxaYjOAD2iqTf5PHfKGQ
	 a7hmTmDTfY2t4EQWq9bz+CdwsRFSpxPIJ4ShymdRmKSyyLi2Lxtf78ctPLS8Mchn+T9EU
	 RQ6WAzy5nVy0kFjUYhXo4uiRG9mzObw0FxCbFycwDHKiMq6ouVxMx4T4QT3NIA2NnfD59
	 loHws4jHRYkL8q+GmDrSJaghpYgt25WDXRVrK077A8nBOSLMGGRWw0QccXhsKr0Jej58J
	 +TpQvWGeTGPXTGJ3j+/7tsh+t//nYpfE8uYdVwsFRQk4KuW79gh5PNagXKj09yBbEEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lirNeBgiCikOitB5KEcA26/5eXTS2Eq9HkrUFHmqk4s=;
	b=4futEwjsPBR1CauBtCZ6eKQuEfhy4XJkhnHuzQpMknaZ+lRDpb9IpthlDQbhA9cIOUFv
	 l2h0jVfE19nf6PaGDse8oq0G3Rqq8smkinjD3nKMFXKdJljqkGvsH0BmuxNxoEXS9ROiX
	 7g4KnQiL15eZE6EbcXSwPeB3Skm1z5gLR07lIbMAykGwF6Raekv0UMHe1rIqTaKncHCEV
	 DCi9885m13fdgU7ma66kD3pUZroWweIATJzUHkSQIB8+xYALlLMd2CweCc2Dr83BR5ONC
	 +QpE4aq20IDf2/9qRyKls3TvLyM5upJHsHitSXoaLzKSjWxmAcB7ruCBE2Ks1OWChHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=02VswS6x;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7486606A685
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 07:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7486606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=02VswS6x
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f16f23042fso53606f8f.0
        for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 23:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441469; x=1799046269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lirNeBgiCikOitB5KEcA26/5eXTS2Eq9HkrUFHmqk4s=;
        b=02VswS6xrnUJoTu8CGpXEhicz2YAMIbXBxCfJ6Iq3HOnFPAIOENMJcUYMd+b8PCpbQ
         4g/PjD/mtuK+RtXnucXEllipFlOqJ6TgZBlqLC6uYVTDkq0mt4l66mqqWYaxqrogu8Es
         FHG0xl19r4KD5vN+j2voD45MiSrwUh/VPilPvdhn9HJEmFs3XdkU9NHTVqMG7Zx8z0T+
         cSi1BZzgR7TA71M6UscZjK/HyyUgnp65jCdqma6eGCj1MbBTSlTApuR6IFY1U7gG8DP7
         BKN8sY4+a+8ljS9/cja2ZN+KD6B86stSjfW8gO2akgkev4bMUtQcX48HCNVD8ouCIvg7
         dFRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441469; x=1799046269;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lirNeBgiCikOitB5KEcA26/5eXTS2Eq9HkrUFHmqk4s=;
        b=14S7SiqsRAvtG2kL6I16lHo8DKB9E0gC88B2XHAGcuWNUCdIPITL1uOUZpwID4Q3tM
         d/TRbN3AvYLITqlatnHijXIEtOFs5d66fM7AAKudMhbRjhbdxc83oXIAGdcUw44ZfnEk
         zGtzs+Ih2cSLGTCUOVz/LxKQTcV3dh/xptkLArj/rwWXQakMwU+htzBSrIma1KtiNEAQ
         G2fUa+fswHf/ad7GsyfOLvNNuVuk6JzHE4YyVFTrTk5y4ZzXcUhTZgqJ5n3TeWkqc3eQ
         zUlI0lLxTVS3o9miY8ngq+yqOo8Nh/tstSuN5fiu7u/+ZPDh38BGXixxjz5/dzd1Sa7B
         piyQ==
X-Forwarded-Encrypted: i=1; AL+hErG6PKr9amxA9Hnh9Ubdv092jSuicwlV6JfKiPTojlqd6H4XWg+WrMQKuAVd2gnEw0viSV/KTPC8QEhHrYkkAgM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDzxz4AvAB4x5bVh0GlS1YO/oIVigiDRWunp4dhcNmVr+0rtn0
	cgrNLoCS4hN/5Rm3xXJQWP2gQiqlB+08ADtM3FL0cX5d8mGB+t0f5d0B
X-Gm-Gg: AZFdTZew30AylkX4MingEdAfcipBRp7Ps3LWGhqa4VxPRShSAGQ1b0ZX8s1zDBorRGV
	jBSFx3LxktnkwJtvR778Dc6yIxtnKNE8uW127NXYnXX2A8akH4JSd0sJkpdlhKsU9J6R3Oa/Ee/
	WJqbb93l7Euql8QrQw8MMQDnDvMK3/T28Kw0nZ7PawPIGbRHD04GYDLn9T6BBTE2gasR5pKR7IR
	uvGXlTDJpAmb3TgKS5Pi2sR1/S6flRhTl+6nIVHRMXihnfKU6D9Nu8Bek5BNwINYc7PMxiM4fEs
	X1NSWvdksFXQ68oAQqO1awvbZ/WGEcTQkERHcBzs0I56kaBGQdJuVbGf0gkb75793ALiCgQmreR
	0tNK/gK5qQ9ZaEwYxQctAJDQsMUQd2RiL+/zc+hHMxqMtdd4iVjMgVcPxBigSV/+uoCIvqJv4SD
	FLAr13Rv16VeluMotqJOWC6zNfpklVyZ2V1MwdsjOgJhPwJpuXp45A7Wk+fm3w0emHyFcvM1GPO
	aTBDFjmgzIIFhibT2byFjbCVy8tUQE8u+d0/u8uTPAYnLsOfPNgVuI1HfZMapjqMm3idgHFSuUo
	PBMUoxSde8k6CuF3DYsX//j0ekADb1Z7xb0iI+d+tDhCyV/D3pabazq/CJod2WS/CH/AD4yCu4P
	+aVuLlu0ut2y3dLbIZouCmU1am8YB6DCykdE=
X-Received: by 2002:a05:600c:4747:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdcf8c089emr305372915e9.34.1798441469141;
        Sun, 27 Dec 2026 23:04:29 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.54.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm354616215e9.3.2026.12.27.23.04.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:04:28 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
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
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2 0/5] KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
Date: Mon, 28 Dec 2026 12:04:11 +0500
Message-ID: <cover.1798440271.git.haseeb.ashraf@siemens.com>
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

On affected CPUs with FEAT_ECV, KVM traps the timer-register accesses
and retains the guest's architectural CVAL in vCPU state. It derives
ISTATUS from the guest CVAL and counter, and programs hardware with a
CVAL no more than 2^63 - 1 counts ahead (or the current counter for an
expired timer). The hardware value is recalculated on vCPU load and
timer-register access. If FEAT_ECV is missing, KVM warns and leaves
guest timers affected.

Patch 1 makes the conversion of far-away cycle deadlines to nanoseconds
overflow-safe, including for the background timer used when a vCPU
blocks. Patch 2 adds erratum detection and the workaround for VHE and
nVHE. Patch 3 handles protected guests, whose timer state stays in EL2.
Patches 4 and 5 add KUnit tests for the two helpers and a selftest for
deadlines 2^63 counts ahead.

Testing
=======

The problem was first seen on AmpereOne with QNX as an L1 guest
hypervisor and as an L2 guest: both stalled on a timer interrupt that
never cleared. Both stalls reproduce without this series and are
resolved with it.

Under QEMU TCG, with a test-only CPU property that makes the generic
timers compare signed, as the erratum does, and the AmpereOne MIDR:

 - Without the series, the existing arch_timer_edge_cases test fails in
   VHE and protected mode.
 - With the series, the KUnit tests and the timer selftests pass in the
   default VHE mode and with kvm-arm.mode=nested, nvhe and protected
   (nVHE and hVHE). An out-of-tree test of a protected guest waiting in
   WFI for its virtual timer passes as well.
 - With correct timers (AmpereOne MIDR only, or a stock CPU) the same
   tests pass, and the workaround is enabled only for the AmpereOne
   MIDR.

The QEMU change and the protected-guest test are available on request.

The series is based on Linux 7.4.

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

Haseeb Ashraf (5):
  KVM: arm64: timer: Make the cycles to ns conversion overflow safe
  KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
  KVM: arm64: pkvm: Handle the protected vtimer in EL2
  KVM: arm64: timer: Add KUnit tests for timer helpers
  KVM: selftests: arm64: Test timer deadlines 2^63 counts ahead

 Documentation/arch/arm64/silicon-errata.rst   |   2 +
 arch/arm64/Kconfig                            |  21 +++
 arch/arm64/kernel/cpu_errata.c                |  15 ++
 arch/arm64/kvm/Kconfig                        |  12 ++
 arch/arm64/kvm/arch_timer.c                   | 167 ++++++++++++++++--
 arch/arm64/kvm/hyp/nvhe/hyp-main.c            |  10 +-
 arch/arm64/kvm/hyp/nvhe/sys_regs.c            |  62 +++++++
 arch/arm64/kvm/hyp/nvhe/timer-sr.c            |   4 +
 arch/arm64/kvm/hyp/vhe/switch.c               |  11 ++
 arch/arm64/tools/cpucaps                      |   1 +
 include/kvm/arm_arch_timer.h                  |  33 +++-
 .../kvm/arm64/arch_timer_edge_cases.c         |  48 +++++
 12 files changed, 368 insertions(+), 18 deletions(-)

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.43.0

