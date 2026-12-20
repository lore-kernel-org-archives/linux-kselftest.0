Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786753;
	b=Qn9O7EXYJyFA72B3B2GOshl7aIPubin0dNOa/jP2HVPgLvNSh18q3wbC2dyQeW/tbix7
	 C0uw2HixNbUEehEypRU29dj53zaCebSvKNGBf0BmA33Gs1oL6ZUEK5fjlze0x31daLZgd
	 E4kWe+X/DQfH3vBicRzu8qIgB9RwZNlwjNJdKw1JKJyNi5BsLJdCE028GoHLFDE5/3lbx
	 V24DwVsnuS3DIxQGSUo96DCBjZyOYLDjR+NruXBjhzDEt1gqoTI2GdiSQg7ifm7GW3NJm
	 gAzWLvlhCXoK4pkGgjTzmG1/xdfCZgjbsxKXh66vl/2ynltQHUt6kP6D93dHU4z1aLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6hdQrhcmX3qAioykJQ5CatNU/YzEYhZakXY+C5eMFZM=;
	b=Gv8tje9+wBI5CHRYb2VwXW/Lj+84rPSWsa2Wb6kM9ElN04KCndgzjEuPrMaLB8Djo1/H
	 qv+meFGsSHlmCBYgWIxEhq2ebiI+b5ODDl6QkqjbnJDWIzqnIxu6m6hzYP8I246dq9RFP
	 lzSQgVq0rD5WhM36ftiAKlGIv2/ljGM98z+ya7+eWP3VGTsPpeQf/Hshi/dXrINcC/+Jj
	 y2nhm7E3cbFd81iKMUzqsbLKlGOtcbmhb0VbD5k2/y6Uc7iIl9ILz1JBOOXp216pP+zZ5
	 UnfhuiFPSvJutmirBAjbtLMKvc9DP29ca803iY6kQMBl83Bx+bl23kX7/8al+wZ59wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+DEwowz;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EAB0606A334
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 17:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EAB0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+DEwowz
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5361e313e63so40329591cf.3
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 09:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786751; x=1798391551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6hdQrhcmX3qAioykJQ5CatNU/YzEYhZakXY+C5eMFZM=;
        b=X+DEwowzaQYWMt0G1Mhc9eb3Kq1D/Ew+hCXuwj8PQxpM6xaVMX8MeEMvKZvRhInoRL
         y7lhsOaEkEztuxsBfDwdNxZHiSUk+Rerh5nbd9GKTw8a/WndjbbyBlgvcixXwAN3Ur3V
         gV78usC4D1cWjaY5pd/21hRU6k3Xt6AOhUDHk9BxQduJe6XsYmnDhLpHAaiziZLg4k3x
         Gtk0UHAmLnIAVxpjkYXmlg0hKP8fJDqiOuxiOr/3AvfRw7a7IRuGPUbYQ4HxaG6fPG0i
         1Muq5YK8hfVkytQ6kav2fOBOOPUByPLHI57vduCNiKSxYh1Yy/UKrAOrMLWcKF8Do4Zp
         nFYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786751; x=1798391551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6hdQrhcmX3qAioykJQ5CatNU/YzEYhZakXY+C5eMFZM=;
        b=gG0xaYWqjxG87kvaZfWrUPCDmvRRyX2oYwFPAE7eRfc0AhLgMcP3nodzWUh0dHP/8U
         KTxPE0HSQrG4K43KyTDeEEoV3DBoJbDNGWKdo6eeAUt8Xx/uJKrzdYWb6enx6hM7vxNp
         Tkd28ZxyEbPkMHCbOzifKd9yDL8oKssxpGV5p6llODLzorgy+W5xfnplr0eKi9JDNjmn
         VTuw8x3yB62+8fNGeSV9Atbiu5cAGx3UqJ3Gchf9jHlMtKm1XztwI7DwOHmHLSQMAd09
         ZK26di6kXABL4B3PlbpcGj++ZiX91GVTki6jixaQxodVheC+Dwr9TR9v8LGs/uoCvBMs
         t1ag==
X-Forwarded-Encrypted: i=1; AL+hErFiqw2KENX/k9/6rBDYTgfPshZ8fpKQS40ZptvdZ7Hv4/l3MjPo3eddTffEDgOSju70GNnJT05ctohswdSOmRU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/xCgd09jtmQL3s2GjmU7RgNUeBSisQjvLmHENhlTB0xAN+dxs
	uKtd16qKyzqFPJ0qBeLe2oQfORa2+gBjg478zyLsVcda9wNI4hHZ0zB8
X-Gm-Gg: AZFdTZfJJQBlMyu6si0DB/d3O1TtK5PSFIWhho3+QyhAgshKo0y2JuDRcPk24dfRMux
	sqMexoG7+dOHpOblJ1SuXs9j4xZ8i/xJGMdYj6JHStgyC3+v0dpT9k4tesOYZI7T+kUVkQVX2DX
	VP71PYhI5We/ZF11JBvoOpziNLu21OtKOcOwOcmuB0PnkkV97J9ubRYVs5dGZrrpw2peiD7yTrP
	CGqT2ugkrb4Fh46CWI8WO2VcJe9kc+AU908zIP3vB74/5JWx8Kda4xg8aS6g5KZqTfpWGxFpdeD
	f4rmZawwGAza7Ehy6+MXo+eefYeCJZwl0ThkzNNPPF8dY/hLqY9w9wh7tRrexMKO9pTrUTE2R6Q
	TqPDhoDf5BxSvkGNbpg+OpKslWBu+kbrNN+X8O1xlconlCWv+CI5IaHNQ1ekULYbbOo5uxzYZin
	zy+iRewqKpy7FkvkC3BFsSHf2Enr9DGNJoJi28LG9/TC/pgLncC+LFbFmyfhbSJu9FEHAzZ+ZUY
	vhKgQwDARnqyYjEq4A98uAXytkGMMvex7JM7DD5ZMtz8jeL97k1GMq7jWVy7bQoqmD5Gwk493+A
	ib0yZGpAEaRgYxUosWVZnBGAPRRZWgDovXJvlHrZHv2PLrHcJzw4xDdgCEitRr1po0HiKygVymL
	fFOApzdF4LDC3pBAavX6nL/4xn4w=
X-Received: by 2002:ac8:5981:0:b0:560:7dc1:c2ba with SMTP id d75a77b69052e-5607dc1c35bmr19687951cf.70.1797786751597;
        Sun, 20 Dec 2026 09:12:31 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92482a5bc04sm19463566d6.16.2026.12.20.09.12.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:12:31 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev
Subject: [PATCH v2 0/4] KVM: Report event vectoring errors on EPT misconfig/NPF
Date: Sun, 20 Dec 2026 20:12:25 +0300
Message-ID: <20261220171229.35156-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220144818.1169-1-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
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

Scope and validation:
- Patch 1 (VMX): runtime-reproduced and fixed on an Intel i7-8700K host
  under QEMU/KVM, running the selftest in L1 against its /dev/kvm.
- Patch 2 (SVM NPF): the same enum-as-boolean misuse in npf_interception()
  after 01cde4eaaecaf wired up its fast-MMIO path.  Code inspection and
  compile-tested with CONFIG_KVM_AMD=y; not runtime-tested.
- Patch 3 (SVM): fix the vectoring predicate to test
  SVM_EXITINTINFO_VALID instead of SVM_EXITINTINFO_TYPE_MASK (type-zero
  external interrupts).  Compile-tested only; not separately exercised by
  this #UD selftest.
- Patch 4 (selftest): exercises the same guest on both vendors where
  supported, using a five-second timeout per KVM_RUN.  The existing
  test_mmio_during_vectoring() covers an unprimed MMIO IDT access; this
  test primes an MMIO SPTE first and checks the hardware exit info.

I don't have access to an AMD host, so independent SVM runtime testing
would be appreciated.

Changes in v2:
- Do not report KVM_INTERNAL_ERROR_DELIVERY_EV early from
  handle_ept_misconfig() / npf_interception().  On
  X86EMUL_UNHANDLEABLE_VECTORING, skip only the KVM_FAST_MMIO_BUS shortcut
  and fall through to kvm_mmu_page_fault().  This lets
  handle_mmio_page_fault() resolve stale or zapped MMIO SPTEs first;
  active MMIO SPTEs reach x86_emulate_instruction(), which prepares the
  delivery-vectoring exit (Sashiko review).
- Selftest: reuse struct desc_ptr/set_idt(), sizeof(struct idt_entry),
  shared UD_VECTOR and TEST_ASSERT_KVM_EXIT_REASON(), accept ndata >= 4,
  report diagnostics through ksft_print_msg(), and use kselftest TAP
  wrappers (Sashiko low-severity review).  The test remains standalone
  because it needs hang detection and primed-MMIO-SPTE coverage.

v1: https://lore.kernel.org/all/20261220144818.1169-1-ndokutovich@gmail.com/
Sashiko review: https://sashiko.dev/#/patchset/20261220144818.1169-1-ndokutovich@gmail.com

Fixes and dependencies:
- Patch 1: Fixes 47ef3ef843c0 (added X86EMUL_UNHANDLEABLE_VECTORING to the
  pre-existing handle_ept_misconfig() pre-check).
- Patch 2: Fixes 01cde4eaaecaf (v7.0 fast-MMIO caller; before it
  npf_interception() did not call svm_check_emulate_instruction()).
- Patch 3: Fixes 7bd7ff99110a (v6.14 TYPE_MASK predicate).
Patches 2 and 3 both touch the SVM fast-MMIO path.  On trees carrying
01cde4eaaecaf, take patch 2 before patch 3; trees without that fast-MMIO
caller (e.g. 6.18.y) can take patch 3 independently.

Tested on base d36794e01533 with KVM and KVM_INTEL built-in, booted under
QEMU/KVM on an Intel i7-8700K host; the fixed build (3d9150f70dd5) also
compiled with CONFIG_KVM_AMD=y.  For the VMX selftest:
- unpatched kernel: not ok 1 KVM_RUN timed out during EPT misconfig/NPF run
  (EPT misconfig/NPF vectoring loop), PROBE_RC=1
- patched kernel: # KVM_EXIT_INTERNAL_ERROR suberror=3 ndata=5
  data[1]=0x31 data[3]=0x700000060, ok 1 EPT_MISCONFIG_VECTORING_RESULT=PASS,
  PROBE_RC=0

Nikolai Dokutovich (4):
  KVM: VMX: Report event vectoring error on EPT misconfig
  KVM: SVM: Report event vectoring error on NPF
  KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
  KVM: selftests: Test EPT misconfig/NPF during event vectoring

 arch/x86/kvm/svm/svm.c                        |   8 +-
 arch/x86/kvm/vmx/vmx.c                        |  15 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/ept_misconfig_vectoring_test.c    | 169 ++++++++++++++++++
 4 files changed, 186 insertions(+), 7 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c

-- 
2.43.0

