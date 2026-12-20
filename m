Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786755;
	b=xuWz7wPpN6BusswBqFa6Eb6MKcgc1xYiGnTXR6iJDBrmGn1BhxPafdr034jsjdp8fPhn
	 0IrPPH0NiLnQaU1nNJHXrlmYAsnYbc2xTNFcGd5BGR9BEULqwLoUVzNibmhETK++toDmJ
	 iAStc28FFoDRner9G1DFeFsOHPn8eLbhW+nU/xoMQSmX5t4YieOl94nmzpruw8khOwBdj
	 mTvu2Zp12DY7EHBtzyNen/IbVk0Eu6KKgSjLmpzli2TdZj3t2s3Kul85My7kqSx7iQbkc
	 VFXc0foN/ZVjwWNcKR82jYpDn3spETWo2G0Jx5yCyAw1hPOp0Z5lCb/A8AqlPDF/P6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
	b=dvYMXr3IpDubmMRRE8duUFRq6HioC8cQekQ+KNx7rYT6pHjRmSN/vGCxki0I/xDy3fz3
	 Y0Ptz4UyuiPcMdvULU2lr1/lUG7e4xTaS6Vo2h8n8gKqPoKEsR7thlY6SeANgEgVv8iw4
	 cGEHqn+J5XbrpZ63jb81PB6NPZpoIfqkgt/wxQ7vG5T3L0E5X5ITMyzLtKYdExjQmPu0g
	 a2pXgczhpHiZmq84lKZW0lXltCxql7hvGkxz5y1GT4/vQKjyYofqqxOBtl2wHt/VE5eI6
	 c26kxmW3qcCTeuzLFxIVzkeq6BAuExYF25gmPOcufcM73udp+ENsuropt3TKYCB2PIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=euFpDPUH;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10483606A68B
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 17:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10483606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=euFpDPUH
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-954564905e3so6180285a.3
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 09:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786754; x=1798391554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
        b=euFpDPUHVTlOV580M6+nR4GOnqX15qQABV+kU1jorSc+9EYm0R0/z2/aKDt2zC2iEK
         J0BZ3RndnC5l3EAyTJjr8pssfA/Py19nuuZIQGdtp+kay7Zb0FVpH7GnWfNZdfX/3/Om
         C2t3CckGlvuzig+EvTs+q/BIAKDV6Oq0XOpdVL8AvUx19lhmSDq/Rgz5/h5dpsZmovpz
         hksfZCH86zl8bws1WptPbb+czmuGT0WOWD/MgFZEwkvdgwkQSvRtnYP/ahnjjBsLbg3o
         AaFpdvuM5WHL0L9vv8IUeiORalJerXVrcxxeIvuw9RSdfT4er/lCHImwWCl88qZh0dfM
         d55g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786754; x=1798391554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
        b=h+z+2jqpKvRy3pDOSj2VM0oA3Eki9dizCSUTmzWQ0PJYWmYbzsoRBrnxX54yDU2qP8
         1Lz6b7Ggxc3Wj0VYzsSvBwwwmQBbzohdExGzmOXikgKhcA0KhfbyAfc5cgWkuwIXkCY8
         b92eu6E8eKT5ZueQMw/fPniVpM3oNxv4f2ovMyLlkOD4ucv98m4bWzYANUqCLgWwln2g
         ZzSiWUOWmrEShkdwdopGNgKys5RHveRGMVVSovGGMhq+x1bdHGlFHs2Gh2M7rfEFwk0B
         UF66QM/kKQ8rt75sSckggPvyCU31i+SUe0w0gLAkrEZNuWnGMr61r6SriXNgxq1DLBso
         WpAQ==
X-Forwarded-Encrypted: i=1; AL+hErFOX7kb3qOtwOINjZ2KEJs7SUrmFv/2dsNGkjvd1efG330mYwpM4mtqnhpSUBnVWBjgZbwJS5xOwii5fxyJg6Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAt1UJXtJ8rImLGuVlRMgP5L+vpLhC+KZ4Oxd5zmxiQ0jKIW1s
	ZEg7r+1cuFt+4YozBN2TlovPIUQ4rRZhxbDaM0PsReUJLIcvJ/fqc8ec
X-Gm-Gg: AZFdTZeH53Gkl+vMBk9HP84hWGACSQ5QRIwvYeSJBJ0GSfwmvMAWIBj8Xg6TAmBd2lp
	6IcqX/eQk9T+yJXBVC6rz6Dskq7p8NCwtgQXSS54Pf83AQ9xW/Z1QjpzS1CRDh8CjoNjg9K9ACF
	wJ0hFfZchfxYq8SlOToMerStJdy4JnVIYqMeTChuG29Ab8yDLim5a+AYd6BhL4XiDs8zPtY1Bah
	4N2ZCMU+e9JV4jwjinpquT4nkUUa9tM8A0Ruw2hjm8gS6Ht1sUs0xOxgfAhwNQ03eJCFk0KcLZy
	CZ3yWLxBvveF3kmuUrTxI33Euhay7uG/enISdSK+mp0rMO3IkL1L6zIfXjUZCjGbnLFiYpcLBUD
	VFPXfqSsvNyYEm3Ey7NPslL+onkj8gQq0Y5DMTys6jxFtvrKPcn+2Df9/L07Tu1RYOq6+ZuMFIp
	auZKLY3b0jAFrQlu4CH1wPdHBVbnbzRJrlIxeDVLZ4VtNDXHlEmNvfNXLjk1NoRUpMnEauNtV10
	ST9grg+Re18LJXHrwfBqcL57+6FyjxBt5vbfUG+9cWvKT5u0Y3ZuWhiFYoFXOZhIkfTn4mTF4Ok
	TIMNrsjfG6V7gR0F7F4/cO2fTuncerHk5VTTzgOlohRk335ACV4OkR4B/LvK8PQALdJ69lUDcJn
	ue0K/Zd4hRWDoH0k5fzbTkXBarigtWL8/PV9ikMq0MNEbvmNq
X-Received: by 2002:a05:620a:3185:b0:94c:ed16:1000 with SMTP id af79cd13be357-951de08a322mr856746585a.49.1797786754100;
        Sun, 20 Dec 2026 09:12:34 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15fadsm36823576d6.12.2026.12.20.09.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:12:33 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 1/4] KVM: VMX: Report event vectoring error on EPT misconfig
Date: Sun, 20 Dec 2026 20:12:26 +0300
Message-ID: <20261220171229.35156-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220171229.35156-1-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
 <20261220171229.35156-1-ndokutovich@gmail.com>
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

handle_ept_misconfig() treats any non-zero return from
vmx_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest without clearing the pending event.  This regressed in
commit 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()"),
which made vmx_check_emulate_instruction() return
X86EMUL_UNHANDLEABLE_VECTORING when emulation is requested while the CPU
is delivering an event and the emulation type includes EMULTYPE_PF.  If an
EPT misconfig occurs on an IDT access while vectoring an exception, KVM
re-enters the guest with the event still pending, immediately takes the
same EPT misconfig exit, and loops in KVM_RUN without returning to
userspace.

Do not shortcut through KVM_FAST_MMIO_BUS when
vmx_check_emulate_instruction() returns X86EMUL_UNHANDLEABLE_VECTORING;
instead fall through to kvm_mmu_page_fault().  This lets
handle_mmio_page_fault() resolve stale or zapped MMIO SPTEs first, while
an active MMIO SPTE reaches x86_emulate_instruction(), which prepares
KVM_INTERNAL_ERROR_DELIVERY_EV and returns 0 so KVM exits to userspace.

Fixes: 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()")
Reported-by: weibeu <deepakrajko14@gmail.com>
Closes: https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/vmx/vmx.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index af52568b551b..a6724fcbb6ee 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -6009,16 +6009,23 @@ static int handle_ept_violation(struct kvm_vcpu *vcpu)
 static int handle_ept_misconfig(struct kvm_vcpu *vcpu)
 {
 	gpa_t gpa;
+	int r;
+
+	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
 
-	if (vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0))
+	r = vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0);
+	if (r && r != X86EMUL_UNHANDLEABLE_VECTORING)
 		return 1;
 
 	/*
 	 * A nested guest cannot optimize MMIO vmexits, because we have an
-	 * nGPA here instead of the required GPA.
+	 * nGPA here instead of the required GPA.  Skip fast MMIO if
+	 * emulation during event vectoring is unsupported and let
+	 * kvm_mmu_page_fault() resolve stale or zapped SPTEs first; active
+	 * MMIO SPTEs reach x86_emulate_instruction() which reports the
+	 * vectoring error.
 	 */
-	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
-	if (!is_guest_mode(vcpu) &&
+	if (!r && !is_guest_mode(vcpu) &&
 	    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
 		trace_kvm_fast_mmio(gpa);
 		return kvm_skip_emulated_instruction(vcpu);
-- 
2.43.0

