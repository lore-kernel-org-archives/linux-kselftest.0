Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063261;
	b=vYtVWpnJdea7Tn4jp2jkLDqpCb+GZ/sDf4PP6pc6tHmm5lJuJnLqhNOenJpv8xsBxF2a
	 damODMYm/tnx6dkBGTcwkCJENFsi4iUIzY3jMpghkOeSMfMqEx+hcgSh91C7vR4ujn5Aq
	 t3Lamsbhd3GIDeOGscMdKDKGA2IA1LwdqRdY6g3JnCempLQU5wu593rFu7VkZeSEsL1rt
	 29XDsWVctjsAZPXQRwYiMNPYJLw0YqdfE4pK1D0zLGbIwZwyJyRwXu2qSr4gZdI21O9EV
	 iZq0kBvqzcHgLUipKBe995JwPZN6Uc6kgHxnpj+fCbXrkV0ZI3M2SCmLd7c5vLcpy3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ng8VOe9PD7mqcWBLE95I8TWw+PwRrkgiIcVlxk1Xa0I=;
	b=Xa1fwtxTQDkvSAWj0MnPWdEg/+7DNijHzWJvC5X9n0t0czn/Nv41uEqrnZja6M8Pv71g
	 zesij1K4ogN0OZjdX7Rncpkg/3y0iw7JtKwDRM8s4d+eP/LdGxNmWoZNfNYE91OZ8Z7O6
	 8Ppybvv9koON/OYkDE93bdZmPGknng57TO3h75v7QU1DH1oEkutK3NZpfqTkx0zLRCUIG
	 47wsujIkZOksMYiPEA3SzT3yfepo1DmC7mlzMVxLZEoL8/zhJGqf5btZhxP2NkORrbifs
	 U+jEP5zVtym9T6Bs7uyhfZo8IxglK8ehLY4wnvCvScHYhaqLrZl6xbq6jX8KRh+d0tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0vA/aMzV";
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BFE606A333
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 22:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73BFE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0vA/aMzV
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9243e459b1aso32799726d6.1
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 14:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063259; x=1798668059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ng8VOe9PD7mqcWBLE95I8TWw+PwRrkgiIcVlxk1Xa0I=;
        b=0vA/aMzVHFVLbv665lQPDL0XbaflEyE72pxnK33VmS3KR7J0gQ6EY2OKS4yx8OczRr
         lmfNEJ3BX74oSpR46F4ZS6L73hL71qN6583ZD1aPQJIqTLulhH0oEbOOSkElJyeLxii/
         1zPOUqzaw1wWsP/x4qhUCD+B2NPY5OhQgO+41faLGDAU2lnN2YCLD3AX24sTLt99tVYU
         ZyI+ZO/VxOcg35h8GtBNDd53qjzWyBZD/nsBaR4KB8CvQ9d+G9WP0GkMoZSrC+YKh7qA
         yDvZ3o60w6aipweFDcOrEiuyDtE+q9Ss9ixJeaHNdlPYcfrC4jT5J94cFdRt8W4e5Lf/
         eAwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063259; x=1798668059;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ng8VOe9PD7mqcWBLE95I8TWw+PwRrkgiIcVlxk1Xa0I=;
        b=Bo40BWfOYTxvSP3IilPNbGIUUSQzyaOXXjSTjcGP6vANsB4BbagCS1iMLwlJj6sGsd
         2+qVCwg90ugDYtZ/QnQ9z0R+zKjumq+ulIYEDmQvsx5WLkB4I2lrXVWD51KxFWOqPUiX
         PPIux+KRrHlEUQmqsR5vbg8rXpF1+tV6t6TIQArF1h8820iZ1Q/O73zOFpHvWwpgjIUm
         C9nZsVl2N9mlzL07rV6Lt3So+v+X90hQmTsJ20ROrafEPG+DyWhLEirvMmGBBRa0AwHM
         /Ic1wy8F01pBvWhuzd2aEF8TNNIuPr46+kGQndOp3Dt9S0hHOPsggI0fzrG2CwEgDvQ/
         ciXw==
X-Forwarded-Encrypted: i=1; AL+hErFDHal9VqptfNN9xXIwHVFDBt/0TB5p5/44hVxEQaGds2pyIS4bItowhAnxCJ6ApbxMAqtnAyJMGQGZD2NPMPM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqy3OH8rp54ClCD4VaB4Gd1cJbn3/R8KgLlWmdqpvAax638nn/
	6xq5gdAbBxshYSi8KZ+ni3gM96KtdPpfnEwCBcFa+YWpcIDoxS6tZXkg
X-Gm-Gg: AZFdTZfGctQVPHFXUQRWtSsHfheGpfmsOhfTIIZFuQKTzxNx4vbTfO9zkRGxViepFdS
	M14+5sqSzg/rj8yCG3TRvQMX+lHW4lcRGLyooayQwVv3xoIdZJKZ+qJO86wuLR3WlnRE+aJD+XU
	JnAE/OexESqBB4s5AqffW7apgYkNAu3cKOH5M8tw5b1KirT7kVVordfcPe9TIBY7MQCaYNyeo2Y
	qbI+Zo/yclzG4JVIZEJKpRYy/ELtC5MLUIp+Law15Il1T2ooiY9WW+uiZdoHLRrEn/av2yugn95
	UJqgwzLPFSYhAV9f4e/4Y5A6RoVLPerTR+HAFotRPJGUa/e4BgHUheY7wImG4FuP8dahzQ1qkKo
	nJlvGCfTkONLJ4slUx+QWSZYUNCmUEWzhfxKmHpsI3opRY7xwIMjIulRgZNYk+SpzjoIMHHEMaP
	pOQ0nfn+DEQZ/J3ZcxyIjvAwdg25I5AzhruXW/tvOSn2RxTBaxIGu8CNBG+Ur94ioacB01d+CCA
	PgOzdm+w9LD/1TpRzJJICR7R9n1+LejtR2a8+Q1O0K85mw6ZqdHDhjNGGRphK/3//ojuAHByzlv
	af4+wzmwJNTpgq/3C3UX1B8BLdK9ydnQ4fJmqNLGRUjICNP+zJMo7/zl5t46DTrTAb+gXgLGUEZ
	Drnr4xktTwwJ/AcNpnTqahC+v8Q==
X-Received: by 2002:a05:620a:172a:b0:951:54a0:1915 with SMTP id af79cd13be357-9562b842e88mr1217531485a.19.1798063259142;
        Wed, 23 Dec 2026 14:00:59 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95262f128dasm1105382785a.31.2026.12.23.14.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:00:58 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: pbonzini@redhat.com,
	seanjc@google.com,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	deepakrajko14@gmail.com,
	regressions@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v4 0/4] KVM: Report event vectoring errors on EPT misconfig/NPF
Date: Thu, 24 Dec 2026 01:00:52 +0300
Message-ID: <20261223220056.58-1-ndokutovich@gmail.com>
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

The report at
https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
shows that a guest can make KVM_RUN loop forever when an EPT misconfig
occurs while the CPU is delivering an event (e.g., the IDT lives in an
MMIO page).  handle_ept_misconfig() treats any non-zero return from
vmx_check_emulate_instruction() as handled and returns 1, including
X86EMUL_UNHANDLEABLE_VECTORING added by 47ef3ef843c0, so KVM re-enters the
guest with the same event pending and takes the same exit again.

Handle X86EMUL_UNHANDLEABLE_VECTORING directly in handle_ept_misconfig()
and npf_interception(): prepare KVM_INTERNAL_ERROR_DELIVERY_EV with
kvm_prepare_event_vectoring_exit() using the fault GPA and return 0,
matching what x86_emulate_instruction() does when it reaches that check.
Other non-zero results keep returning 1.

Scope and validation:
- Patch 1 (VMX): runtime-reproduced and fixed on an Intel i7-8700K host
  under QEMU/KVM, running the selftest in L1 against its /dev/kvm.
- Patch 2 (SVM NPF): the same misuse in npf_interception() after
  commit 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to
  the fast MMIO bus") wired up its fast-MMIO path.  Runtime-tested on AMD
  Ryzen 5 7600 bare-metal host with the patched kernel (b1ac9a6291fd
  #26): the #UD subcase exits with KVM_INTERNAL_ERROR_DELIVERY_EV,
  suberror=3, data[0..3]=0x700000060/0x400/0x10000000d/0x700000060
  (SVM_EXIT_NPF) and passes.
- Patch 3 (SVM): fix the vectoring predicate to test
  SVM_EXITINTINFO_VALID instead of SVM_EXITINTINFO_TYPE_MASK (type-zero
  external interrupts).  The selftest's external-interrupt subcase
  (guest xAPIC self-IPI) exercises this path and passes on the same AMD
  host: data[0..3]=0x700000200/0x400/0x10000000d/0x700000200.
- Patch 4 (selftest): exercises the guest on both vendors where
  supported, using a five-second timeout per KVM_RUN.  The existing
  test_mmio_during_vectoring() covers an unprimed MMIO IDT access; this
  test primes an MMIO SPTE first and checks DELIVERY_EV, ndata >= 4 and
  data[3] (other fields are diagnostics).  It covers both a hardware
  exception (#UD) and an external interrupt.
- SEV/SEV-ES/SEV-SNP paths are compile-tested only; no SEV-SNP host
  was available.

Changes in v4:
- Patches 1 and 2: on X86EMUL_UNHANDLEABLE_VECTORING, call
  kvm_prepare_event_vectoring_exit(vcpu, gpa) and return 0 directly
  instead of falling through to kvm_mmu_page_fault().  This restores the
  pre-commit 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in
  check_emulate_instruction()") VMX behavior and keeps vectoring faults
  away from the MMIO/stale-SPTE paths; patch 2 no longer falls through to
  kvm_mmu_page_fault() and drops the v3 SEV-SNP PFERR_PRIVATE_ACCESS
  guard.
- Patches 1-3: drop Cc: stable per review feedback (not stable
  material).  Drop the patch 3 backport note.
- Patch 4: add an external-interrupt subcase using guest xAPIC self-IPI
  and drop vendor-specific data[0..2] assertions (Sashiko low review).

Changes in v3:
- Patch 2: do not set PFERR_PRIVATE_ACCESS for reserved-bit #NPFs on
  SEV-SNP.  An encrypted access (PFERR_GUEST_ENC_MASK) to a GPA with an
  MMIO SPTE installed via a shared access would otherwise reach
  KVM_BUG_ON(error_code & PFERR_PRIVATE_ACCESS) in kvm_mmu_page_fault()
  through the fallthrough (Sashiko High review of v2).

Changes in v2:
- Do not report KVM_INTERNAL_ERROR_DELIVERY_EV early from
  handle_ept_misconfig() / npf_interception().  On
  X86EMUL_UNHANDLEABLE_VECTORING, skip only the KVM_FAST_MMIO_BUS shortcut
  and fall through to kvm_mmu_page_fault(); active MMIO SPTEs reach the
  emulator, which prepares the delivery-vectoring exit (Sashiko review).
- Selftest: reuse struct desc_ptr/set_idt(), sizeof(struct idt_entry),
  shared UD_VECTOR and TEST_ASSERT_KVM_EXIT_REASON(), accept ndata >= 4,
  report diagnostics through ksft_print_msg(), and use kselftest TAP
  wrappers (Sashiko low-severity review).  The test remains standalone
  because it needs hang detection and primed-MMIO-SPTE coverage.

Link: https://lore.kernel.org/all/20261220144818.1169-1-ndokutovich@gmail.com/
Link: https://lore.kernel.org/all/20261220171229.35156-1-ndokutovich@gmail.com/
Link: https://lore.kernel.org/all/20261220194038.58967-1-ndokutovich@gmail.com/
Link: https://sashiko.dev/#/patchset/20261220194038.58967-1-ndokutovich@gmail.com

Fixes and dependencies:
- Patch 1: Fixes: 47ef3ef843c0 ("KVM: VMX: Handle event vectoring
  error in check_emulate_instruction()")
  (added X86EMUL_UNHANDLEABLE_VECTORING to the pre-existing
  handle_ept_misconfig() pre-check).
- Patch 2: Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited
  writes to the fast MMIO bus")
  (v7.0 fast-MMIO caller; before it npf_interception() did not call
  svm_check_emulate_instruction()).
- Patch 3: Fixes: 7bd7ff99110a ("KVM: SVM: Handle event vectoring
  error in check_emulate_instruction()")
  (v6.14 TYPE_MASK predicate).
Patch 3 fixes the SVM predicate used by patch 2's vectoring check; take
patch 2 before patch 3.

Tested on base d36794e01533.  The Intel VMX logs below are from the
earlier commit 8bf5614ff01b ("KVM: selftests: Test EPT misconfig/NPF
during event vectoring") #15 build with the original 1-case selftest:
- unpatched kernel: not ok 1 KVM_RUN timed out during EPT misconfig/NPF run
  (EPT misconfig/NPF vectoring loop), PROBE_RC=1
- patched kernel: # KVM_EXIT_INTERNAL_ERROR suberror=3 ndata=5
  data[1]=0x31 data[3]=0x700000060,
  ok 1 EPT_MISCONFIG_VECTORING_RESULT=PASS, PROBE_RC=0

Runtime-tested on an AMD Ryzen 5 7600 bare-metal host with the patched
commit b1ac9a6291fd ("KVM: selftests: Test EPT misconfig/NPF during
event vectoring") #26 and the 2-case selftest (KVM_AMD built-in):
- #UD: suberror=3 ndata=5 data[0..3]=0x700000060/0x400/0x10000000d/
  0x700000060, ok 1 EPT_MISCONFIG_VECTORING_RESULT=PASS
- external interrupt: suberror=3 ndata=5 data[0..3]=0x700000200/0x400/
  0x10000000d/0x700000200, ok 2
  EPT_MISCONFIG_VECTORING_EXT_IRQ_RESULT=PASS, EXIT=0
- SEV/SEV-ES/SEV-SNP remain compile-tested only (no SEV-SNP host).

Nikolai Dokutovich (4):
  KVM: VMX: Report event vectoring error on EPT misconfig
  KVM: SVM: Report event vectoring error on NPF
  KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
  KVM: selftests: Test EPT misconfig/NPF during event vectoring

 arch/x86/kvm/svm/svm.c                        |  10 +-
 arch/x86/kvm/vmx/vmx.c                        |  11 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/ept_misconfig_vectoring_test.c    | 191 ++++++++++++++++++
 4 files changed, 208 insertions(+), 5 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c


base-commit: d36794e015336c3d3a3778e05a34d58dc3a0ebf6
-- 
2.43.0

