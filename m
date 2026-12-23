Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798002717;
	b=v2NXXsRV5mhuRbQIeA1CuNPeSju9GOfQeAHlxQmx+e4JMwSlE/VyTKSLMnXqINOrECB6
	 9v1blSMv2NGkTcbEFPtrwtPYCD121M3GYxPQixTD4+e4q9upsRSwlupfnn6Lvakankiek
	 f0pTgv1XsUWmU+YYLAR3pjnN3+bnRErtoelCCxbJozA/X/DgtngoXM/eoyDOQHZq1dakz
	 J3wyJ0Ud70cLNsIOJb3ZIGWI5141EIgdol39uZitpKQMP6uYI3IlCzB9XuBxjJulUx+0b
	 5LI3KJeufPI35jNs+LIztxGsNwiPM3tC+NQR0Yslxfx3vuuP10XsQ/iWFQnEp/Vx72g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798002717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eEFQD9L3eqsbMZSnIkAe/dc9E5adkskevYMejVVt7k0=;
	b=vGMCoSxIS75O291qQHE9siBQtDQMN+RmXpTrjFvDZsLjfANbyQ0XT4WzD7PN5EhYdHwN
	 BhpwmEkjeU+vZfYJr16zxMplFFTyeRqg66an2/mNErJtjWltlCc8xCOB4EFh11Po9ZZQF
	 ZtAEr0RwHM4nuiBNenfz9jH+/M3UCZ8u9zqhs2N3SbiKb+6dejAfLP7ZZOfthoQAcPI4u
	 61aZ7imvw9HosdhMS+v8zovvzahqdpqQqdjZ5Odw6b18siJIY7oom//NVMz7cWIfnMj6c
	 iJlBPeN5PiUjctyTshFsnvTzWdUc+iVxyIff3OwKghDa1XCxxQmP8WccD82AptBasIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uc05zV7c;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8226B606A334
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 05:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8226B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uc05zV7c
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso1181055f8f.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 21:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798002715; x=1798607515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eEFQD9L3eqsbMZSnIkAe/dc9E5adkskevYMejVVt7k0=;
        b=Uc05zV7cq6fby4hziGEH4HcllRibP200dH5Wa4hNjNCRpVIYtoNTZdDVT2llSbrvSy
         tVJgCqNFeRUEqaYt+Y/sI8Y7LHnKiyr/h3lQP3Clc04HWRiSRZcs6G9/dNq9gXTczcNs
         URrcVrLeGoE8JD3NvpZmX73riz0w4J5P6oragcimIcimjIy1yAQWpiQB1s5bPN+gYQbL
         H6D/QIPqAC45O9/g8MQLH2N5lRw6rbE2u9q1e6sTxaWp67fRkrpv4Kr3SZaNpCO2u90S
         OHDaGE6x4iVgPdrD/C8UI4pbA0sW0AZ7CjN0HGK2UkjsWMnNEUerskXLnT9YO8GX9MzC
         VRBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798002715; x=1798607515;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eEFQD9L3eqsbMZSnIkAe/dc9E5adkskevYMejVVt7k0=;
        b=Vtkl8IvFJpyH1YMuVIaeSOcv6IPM+feDOoatmZ6wwqSHS+zNJHSGWoSW1w+COADOSP
         ryBialyp8+RJPvhxEKsWuVjnJ8LW1U9vj2KnFPvMRPmKfrINB1aIu1ASk4XYUPScHKAi
         x/SBi5XEthQ3LtgNMoDS07sqsyZ1OG2v2be2bvygM7rUQJnHVCFRqeZUfJfR/uRTCQKM
         qGEODPPZ71wPVwoz+cxnje7/knLLSUJUuuphg8R5xRWQDwGaXWMYrPII/W89Md3CYYGV
         ItubsDeZR3nxzoaLSUo4zIkpBQrBNsVK1dQJ990mGMxjgK7W8s39kM1q0sQ7qw6Kcjwm
         zb3w==
X-Forwarded-Encrypted: i=1; AL+hErFQE+AhdJDWfbzaRhhBKABq52wPM+AiGjUgJJI8rkcRqMhwXEnYUenqZYMevJjn+IrnvZM4t/NQQTK4sOx9wvQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0Qn4cxiYtkMLqVLXCSXTuRCYrbF4evDw1HjN2GfKzua26kzm/
	NXD0tdME7vwpIjZJWadLXq8CUdjj4mXZwrPt0AVr1nkhcaLrDyADwivU
X-Gm-Gg: AZFdTZde+mCnys/a6bskE+Gy+9r0m+U7XnOzw4gDG/JB6maMqbaZCl5lQtxY2d/ojb7
	eytci29oZko97Ww2iHZHzsAxKme79DZdAjOXI8Vpr2mZUwSDN3Ey8DJVs3wPO2s0GsaOV9vgjGf
	XUWTpgFOuFZESgRw28gmoU56bTgMstiRr0KZgXbyjsk8/PKXxS+Ef480Xc+SmE4t2sgHsr7hTL0
	uoRrPpoYS+2TNFOoGHSLzwkM1qNJiAKotf/ar8E9H+kjfzwcqfZgPPJnisgRpXIt6evNvRK26EM
	IyX/jtySrbShHkfOt9OhzRh50ketFLHrKqZzlF4ojXN/IF9/p6rcIB8fMQxBMVgA9B8lxhhEllz
	kRIeWSjWBVNHaUg3z5CKutm1gE2bsb2aYQcNo/RYr5kAcdbqEybXbpHMgdz7/DbAR8DFvq06KlQ
	JH6zhrfnGyG+a6mwRDs/Rmq2+pwIRFFfnXlLQ2Jmt62+cd+bKkcinLBhUmX7i/IRMa4r08bck90
	EQaWil/9OZdjrixNTRYhxVcTQOzhn0DSOPm4prycQ7K6whQFMcfHd1FNOAttAGg6kmO5Q6XvaoI
	kj5KKNQWVIormP66Q7FhMplDL8pPZ1TpZo9ZfMqvEUZf3giGxcdeJdwQyH2IzwBx3QJJHd3HK4O
	gexcBUIN7MMvFywJz053ycbHl9f8t+8KMMtIA0B6csw/apk4vOIE6F7GAQ/gmQe7xcNbKh3UeB6
	w/PA7iho2moEXwy+MFje5/WoFMPkdB+p7Pd3R+l923XrphGuDJJKvxu+2xztfyX3UrqsNhXhVh+
	EwT9C1c+gb84yPF/vmqKfEh6bSVzSeFmFxrJB5N608pZnUKZKd5uYwvHxfT1Fud6TmZ7MexgKtY
	5Z+NrySAfg==
X-Received: by 2002:a05:6000:2904:b0:4e7:6093:3f33 with SMTP id ffacd0b85a97d-4effb7ab4cdmr7851047f8f.8.1798002714651;
        Tue, 22 Dec 2026 21:11:54 -0800 (PST)
Received: from DESKTOP-CFF38A7 (ppp-94-67-74-170.home.otenet.gr. [94.67.74.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm10587120f8f.33.2026.12.22.21.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:11:53 -0800 (PST)
From: nullKratos <jorgeekratos@gmail.com>
To: bpf@vger.kernel.org
Cc: linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	bjorn@kernel.org,
	pulehui@huawei.com,
	shuah@kernel.org
Subject: [RFC PATCH bpf-next v2 0/6] bpf: Protect instruction pages during verification and JIT compilation
Date: Wed, 23 Dec 2026 07:10:25 +0200
Message-ID: <cover.1798001241.git.jorgeekratos@gmail.com>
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

The verifier changes BPF instructions as it resolves map references,
rewrites context accesses and fixes up helper calls. Today the loader
leaves the instruction pages writable while those passes run.

This series gives the program header and the instructions separate
page permissions. With CONFIG_BPF_PROG_INSN_RO enabled, the loader
makes the instruction mapping read-only after import. The verifier
queues edits in writable scratch space and applies them through a
checked copy. JIT subprograms get private copies with one permission
change for their instruction range.

The option defaults to off on x86-64, arm64 and riscv64. Small
programs can cost an extra page. In x86-64 QEMU, memlock for 64
two-instruction programs rose from 256 KiB to 512 KiB. DirectMap4k
stayed 6 to 10 MiB above its starting value 30 seconds after close
in three runs with boot tests disabled. I'd appreciate feedback on
whether that cost is acceptable for an opt-in setting.

Changes since the first RFC [1]

* Resolve timer and per-CPU calls on a local copy before queuing the
  prefix and call. Return const pointers from the patch list helpers.
* Preserve zext_dst and non_stack_access on mode changes. Handle a
  zero-length reservation at BPF_PROG_MAX_LEN.
* Batch edits up to 16 KiB, reuse a spare image of the same size and
  group the instruction pages for JIT subprograms.
* Use the RISC-V data write path for BPF instructions. Keep instruction
  cache synchronization for the native code.
* Add KUnit tests and a selftest for edits across page boundaries.

With bpf_jit_harden=0, ftrace in x86-64 QEMU counted one instruction
copy for 512 consecutive helper calls, down from 512 in the RFC.
For a main function with 32 callees, set_memory_ro() calls for the
subprograms fell from 33 to one. Load latency and TLB effects on
physical machines still need measurement.

All 13 KUnit cases passed on x86-64, arm64 and riscv64. The timer and
per-CPU selftests passed with KASAN and lockdep at all three hardening
levels on x86-64.

At level 2, 16 ctx_rewrite subtests and share_subprogs/value failed
on the unmodified base and on v2 with the option both on and off.
The tests expect specific instructions that constant blinding rewrites.
The same 21 focused subtests passed at levels 0 and 1 on all three
kernels.

[1] https://lore.kernel.org/r/CABFT46b9QZ28K+sUxbgPEUQv=nkH5xVN-LppZGT_zxvtL5E3gg@mail.gmail.com

nullKratos (6):
  bpf: Prepare page-aligned verifier instruction storage
  bpf: Reuse sealed images across verifier rewrites
  bpf: Finish instruction fixups before queuing edits
  bpf: Protect loaded instruction pages before verification
  bpf: Test helper fixups and instruction permissions
  selftests/bpf: Exercise rewrites at instruction page boundaries

 arch/riscv/net/bpf_jit_core.c                 |  13 +
 include/linux/bpf.h                           |   9 +-
 include/linux/bpf_verifier.h                  |  61 +-
 include/linux/filter.h                        |  30 +-
 kernel/bpf/Kconfig                            |  28 +
 kernel/bpf/Makefile                           |   1 +
 kernel/bpf/check_btf.c                        |  23 +-
 kernel/bpf/const_fold.c                       |  12 +-
 kernel/bpf/core.c                             | 806 ++++++++++++++----
 kernel/bpf/fixups.c                           | 557 ++++++------
 kernel/bpf/insn_ro_test.c                     | 572 +++++++++++++
 kernel/bpf/syscall.c                          |  17 +-
 kernel/bpf/verifier.c                         |  76 +-
 .../selftests/bpf/prog_tests/insn_pages.c     |  82 ++
 14 files changed, 1812 insertions(+), 475 deletions(-)
 create mode 100644 kernel/bpf/insn_ro_test.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/insn_pages.c


base-commit: 6eb627effe3d01088c29ad34b9d9434141efd8a3
