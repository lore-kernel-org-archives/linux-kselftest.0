Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102731;
	b=PHrAaUqQl98O+CVICZ4UBZ8SOCMoClNtebYsWIf9Rn0b88NAfjO1BVIkfHqMSepI0Kgi
	 XTan68X8jEA6c0fcVNPNM02aeI74ZzB6fW5sCNhWQMkgnwMojUVmfVNW/2QYGcMxgCt0A
	 9FGr9wBpszHDzC1C2Kekim8GOqUf4o7Wq13cG/HXZku/woDGrwjE9wGexy4D7Dd2UkvrD
	 NprJY4zjBr1fZ3eFLotNY1ExCHK4KegLTVu0aZDbgIwkjTXR4bWEGukHiQxFJk/avsZyt
	 Fc63Lw1SLDYIvOWWRZc0WgZuvnhL4W2ODKwKebiylYNH1Wz2Be6l1cmmhELzQVkRMoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=hIyTetOK/3Hjz2CiMDenH9zDnFNcGBQD/nR5NNwqtf0=;
	b=0yLSd6wlZHPBHqqXkqOMS2fGqn/qNffSqM+xUqClSmqeQyDHgkIPMrMkYwfLUhKAzgKv
	 hvUlak+sc2fEfjYOQJASWwQsSzYgIYYPk/0doCQOupsYBMoo/R2CyNEdbIWOyn+vyomva
	 sQxtvguJjAeOwfTInU4gMgpPaeyhc/5doNO27SdyugEilakmwGwhcRV1lC3CImf9ORhKe
	 FK3nxpkklifLkAVJrElWO7autQCoeRJBhnhd7gTtBDJ0irb/IlCxit6G07PV/CLHbQPf1
	 lxK6Gf82ilG478/9vOqSvIHrVW1etGUsyQ8Mo/dPKjoYAPEHwhAv4w9ugYreKJssvzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=lsEX68xX;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1FCF606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 08:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1FCF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=lsEX68xX
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38adbe81e8dso3359585eec.1
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 00:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798102730; x=1798707530; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hIyTetOK/3Hjz2CiMDenH9zDnFNcGBQD/nR5NNwqtf0=;
        b=lsEX68xX8iZFjxEbDbWaNxF/2P06c3zSo/JgIBRa4bbgSYzMI63E8ToZWS25qc0ARq
         EfEGHL1+2zDaehlJcN9JJ6LDYIV1pfD6XRN2oF+jEiLRE4/T16yxDgLldn7YXhfhhA03
         q3A2KC7z3rTJmfkjOzPZ3wYAcSCRouzcBpFRZQlSb++FYesc7/9159oRyYVeMT0urQK3
         MfrMwApRTGRJM7p22I1fCGQpovmrg9GFiJpKZJ4ysZB549pvZwaGK/kv+I0BttNql5Sm
         /r3Ixztkk51/9P6pPo/iGEMemngb0Dq8+y4/BcMJx8PcaLSqU9qJ8COKTqaXpV5+2hkA
         p79w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102730; x=1798707530;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hIyTetOK/3Hjz2CiMDenH9zDnFNcGBQD/nR5NNwqtf0=;
        b=qg7+6BprtBsvh+Hi3W83fTb9+eRdw4jHBmG2EzefnXw78+qh2/FaJsOUxgnaLZtLcp
         BkqdzQg9wEQyEO8S9EZrFxJ+SMaSm66gJ9/fsr30D/+4q5lOpqZ14cQqQIZyoX+OcvFr
         OPRs2dQeJ4WA5RppbDkbzNjAgS+DBNYXXEAdtbhtwDp2lsycZgdsvC/bD4zEIw0nn7XE
         LTEbJpAImtiADNrU3XSFQs9PP/cef7XmBf1oTEimga3JyfBpeQIX74JyJ/+qtguE26kz
         psJKQsAAxXUG5IhU+56lTre1cAAYo6kF52U7AkOVsheqMZo3B56okvUG9AFTrLpjUZOv
         q67Q==
X-Forwarded-Encrypted: i=1; AL+hErEJGlbf7Sn6GeBHSxTQFR4CdCpYajET3flaamc8/SslNYjOEWymLzj1PuQYPxZMzdscoDjVypPReb6wzG41OUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWdWtUdJPGUXOJWoMD0Sf1phVaASgThARwUqSStjCMSyDZyEk0
	kkmqltwjEnlVTlwbwB+FIVQWZxbMSmz32usSYVDR1XCTONciBA/+5/2todVLQYZyxBI=
X-Gm-Gg: AZFdTZfE4f4BwULOWqDUCIe1J9FObob2DJMXWOQ11+U7M5fm/c77TBFpuE+z9QQThX2
	r+9c3/UANqISlE4CWlkM1VlSHyYu2rLFEmAUuCFqxyjXy5YLqHxK+EHNAnD1WllNlyhxIOjKIVG
	OXIMjqg6Ael1GSShqKjZieAXnq/paxW+PbN+cubxuYPe5xcsThAAf25Mj72/dpF3cXadwYfc4+r
	cA+cHZ2TeOgexMPB2N+aBYoRuI/jFLb7QLNUULSvYhct/sMF2g6Q5FJDy4GuND8qz00B0L9UHHb
	T/lkjLmwmrj2Lj9GY7h43oQpC/r1iQyX9HrcHRWT4mvIvcNdOW3f8QrkLCbVy8ZzN8flMoYjUyi
	dgbD6cp/JKvfax9VFod4b7CxHTzAX2cJhn20b57Z+4kgbIbhKL2BKk2znQqsVtM0Ph3QbpBpFc1
	1yuoSOdSO1Zt3axk/V00iDIDT5TehVTxuFb2swbKPb/GfgbWoYvNI/8Ttk/j5pdN2JOSiIIwOtq
	5Gu0MD7CFyRW1QfVWYrXv7OLXuCtFdIisTH+BtkC6RsW8RIj53sfHHyVA9eWX0aCuMKbeH/tRk5
	5wXxSxGshwnezQAwfp8yf37VDaByUFrsJ+PP3NoSiIhMolCWn1CfsAQwj2/8E+yJJ3iKN8JDglZ
	laeyXh8L0RVAG
X-Received: by 2002:a05:7300:5b83:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-38b2787add3mr11142547eec.26.1798102729752;
        Thu, 24 Dec 2026 00:58:49 -0800 (PST)
Received: from sw07.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm49602768eec.18.2026.12.24.00.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:58:49 -0800 (PST)
From: Nylon Chen <nylon.chen@sifive.com>
Subject: [PATCH v3 0/3] riscv: Add support for vector misaligned load/store
Date: Thu, 24 Dec 2026 00:58:44 -0800
Message-Id: <20261224-riscv-vector-misaligned-v3-0-ccfa4e10bff0@sifive.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMTeLGsC/3XNTQ6CMBCG4auQrq3pDxRx5T2MC2gHGKNgOtpoC
 He3RRe6YPklM887MQKPQGyfTcxDQMJxiENvMmb7euiAo4ubKaGMlKLiHskGHsDeR8+vSPUFuwE
 cL/Ky1O1O2No0LH7fPLT4XOTj6bPp0ZzjX+LSRY8UjdeSDjLdfSvSrFaC5IIbm7vYqUTRlAfCF
 gNs7XhlKRPUL1SuQypCQhrtqlxHTP5B8zy/AWj83CQaAQAA
X-Change-ID: 20261109-riscv-vector-misaligned-54773f80ca6b
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
 David Laight <david.laight.linux@gmail.com>, 
 Nylon Chen <nylon.chen@sifive.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798102729; l=4254;
 i=nylon.chen@sifive.com; s=20260310; h=from:subject:message-id;
 bh=BSuv1yHNY0kT6oEQr07I0gQSCpRqKm8nfo5fA4PJ/Rc=;
 b=IZgzm/WW9qfhBTPXUCb71J82shCIEoeLnGNAmbNStaEtITBRRfvoC4rfaGshWE6ir7Tj47ywV
 Bcr4CVDXyAqBOs0X3j8S0cAKwozSdBDAcQPYTPZFPI1mhtkE7fnhnw4
X-Developer-Key: i=nylon.chen@sifive.com; a=ed25519;
 pk=+xtFLLbXfGd50d5UhR9oBzLTh+JLft7T60t3u7YMZPI=

If the hardware does not support misaligned vector accesses and the
firmware delegates the exception to S-mode instead of emulating the
access, Linux has no fallback and the task receives SIGBUS. This series
adds an opt-in emulation of misaligned vector loads and stores issued by
userspace.

Patch 1 adds the emulation behind a new Kconfig option, which is disabled
by default and separate from the speed probing. Misaligned vector accesses
issued by the kernel itself are not emulated.

Patch 2 lets hwprobe report that the accesses are emulated, so that
userspace can find out why they are slow and avoid them. It adds a new
UAPI value and can be dropped without affecting the emulation, but then
patch 3 skips its tests on systems relying on the emulation.

Patch 3 adds a kselftest.

Known limitations:
- PR_SET_UNALIGN is available only if scalar misaligned accesses are
  emulated on all CPUs. PR_UNALIGN_SIGBUS is honored for vector accesses
  in that case. Should its availability be generalized?
- Documentation/arch/riscv/uabi.rst still states that misaligned vector
  accesses are only supported with Zicclsm.
- M-mode/no-MMU kernels have only been build tested.

Tested on QEMU only, not on real hardware: with Zicclsm disabled, so that
misaligned vector accesses trap, and enabled; with VLEN 128, 256 and 1024;
with and without RISCV_ISA_V_PREEMPTIVE; and with KASAN.

Signed-off-by: Nylon Chen <nylon.chen@sifive.com>
---
Changes in v3:
- Only emulate accesses from userspace, drop the kernel mode emulation
  (David).
- Add RISCV_EMULATED_VECTOR_UNALIGNED_ACCESS, disabled by default and
  separate from the speed probing.
- Honor PR_UNALIGN_SIGBUS and the unaligned-trap sysctl, and count
  alignment faults for perf.
- Report the emulation through hwprobe (new patch).
- Decode the instruction fields instead of matching every encoding. This
  fixes indexed accesses with 8-bit indexes.
- Fix strided accesses using x0 as stride.
- Reset vstart after emulating an instruction, and update vl when a
  fault-only-first load is trimmed.
- Fix out-of-bounds accesses to the saved vector registers if the
  instruction is modified after the trap.
- Do not access user memory in atomic context, which caused spurious
  SIGBUS without RISCV_ISA_V_PREEMPTIVE.
- selftests: Skip if misaligned accesses do not work, survive unexpected
  signals, and cover the issues above.
- Link to v2: https://patch.msgid.link/20261117-riscv-vector-misaligned-v2-0-0163d9430ca1@sifive.com

Changes in v2:
- Fix riscv-allnoconfig build failure reported by the kernel test
  robot: build traps_v_misaligned.o under CONFIG_RISCV_VECTOR_MISALIGNED
  instead of CONFIG_RISCV_MISALIGNED, since the former already depends
  on CONFIG_RISCV_ISA_V, which declares the kernel_vector_begin()/
  kernel_vector_end()/riscv_v_enable()/riscv_v_disable() helpers the
  file uses.
- Link to v1: https://patch.msgid.link/20261116-riscv-vector-misaligned-v1-0-6c4d0ca905b7@sifive.com

---
Nylon Chen (3):
      riscv: traps: Add support for vector misalignment handler
      riscv: hwprobe: Report emulated misaligned vector accesses
      selftests/riscv: Add vector misaligned load/store tests

 Documentation/arch/riscv/hwprobe.rst               |   4 +
 arch/riscv/Kconfig                                 |  29 +-
 arch/riscv/include/asm/vector.h                    |   2 +
 arch/riscv/include/uapi/asm/hwprobe.h              |   1 +
 arch/riscv/kernel/Makefile                         |   1 +
 arch/riscv/kernel/sys_hwprobe.c                    |  30 +-
 arch/riscv/kernel/traps_misaligned.c               |  75 ++-
 arch/riscv/kernel/traps_v_misaligned.c             | 318 ++++++++++++
 tools/testing/selftests/riscv/vector/.gitignore    |   1 +
 tools/testing/selftests/riscv/vector/Makefile      |   5 +-
 .../testing/selftests/riscv/vector/v_misaligned.c  | 424 ++++++++++++++++
 .../testing/selftests/riscv/vector/v_misaligned.h  | 550 +++++++++++++++++++++
 12 files changed, 1411 insertions(+), 29 deletions(-)
---
base-commit: 05441d697f7f9a927264f4058cbbc6a03dfcac9d
change-id: 20261109-riscv-vector-misaligned-54773f80ca6b

Best regards,
-- 
Nylon Chen <nylon.chen@sifive.com>

