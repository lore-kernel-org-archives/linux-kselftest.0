Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795647;
	b=R9hD5jjhy8lLxIYghHKOQSyf1Eo6d4WY3HQ6cjyjGkmvEEX1t+yWuO9IEWUI73Du4XXp
	 tBc5QXbwuQEFl9NmKzlUU2B9HX6h7vhv+e3mwFhtAds6Cnh2rGVfNMeWeklE7Yozh2Cim
	 YQJE/9WsicP+cEWHJpJckT/SGE1lciFidzS57Wrw58RjEQU9WXDbuiGCPI9YCxCKxDTji
	 Z+t8ipt6uxVTaf7RtLUJs8RpFUN3uHH5ouAPDZFBsiqS/Yc2KIUo9r6kNCguBsoHv7Flp
	 AwPVxQX0BbCPeAUMc97yYyQtloZhOwhiAD0VJHiwcybFXK702bwLrQvFdMwqVeDQy0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
	b=44FYGjidXO530k/b0f7D99pqerSIGiW2xhn4J1+uuuo/oq9jx4jx9C+94eREWnJaeTX8
	 Zr6m/ePpSNEOe8Sd8FukqT2J0ebPBi/5XOXfNxXkHsJWVPTXUSmP3XNvln8m4CQcSFB/e
	 M1WxEwRKOlDdV1KYCuN6YZCLeG+DpK95Ba+/uDcRL/jBK6hUnjifJP7yz2qdzdzrAcOIh
	 c1fyA8yUdeb2ZeG8GiC9yntUbniZ0dgwuK37XFSZVaoaS/bxY19Q7WZXcSLk1wYgDJKMn
	 r2wLX/1pa6QFSkNt/K1p9mzUjXs4O3VVEF/OTIVCxmPaV+nznbLBmPH/VAa7t5VTC4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txe7kBUk;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E80C606A338
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 19:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E80C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txe7kBUk
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-952643d2dffso158978685a.3
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 11:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795645; x=1798400445; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
        b=txe7kBUk2BxVPlj9KN2jwZ3clvRqKVWnIdBwBou3uZB2p5SdxixEHNJBSBBk8N/nkf
         YG07LmRTe1tw1JchdYa2kX2ElIKZb3mraSC6YfucZHPCVgjmUjLAEalbVGqHSvTJqNSj
         Pq9SMdNFkbtPi4DVKrbeFCeNa6VpatuK4AsDmMSO89mwmtUWjG7wes89nxVJ2p9ZSFWO
         rA3ENqRlksFkCGT6WlcODuh6Up7zXulOIGAOIzJ8mR+RjlYGRO1YqxIPKhLtUDEOwb/t
         ITx1EdRoMsylj08sv9Pf95DjhTdENKMi2M+cyTseSlQbFHDLKSXSsbbfJTu6u2k9jQvG
         HD7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795645; x=1798400445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
        b=ZRoi6nXuSG0eVm3ZGtdwxD4wxJVzYGQ8ihgkLDjWf7Dv1Y6C6pi87OToyLxn5QPuB5
         9F3HUc8MoNVOClZfcG7YH6cZVhOJj2zRippZB1BXd0/CWJQEA45K44CEmhTUWygQY+wx
         lYvCLm10ODlHIcVDsTgVY91hcfuo9mJwXywXZ+nbuY4vEPSuqKbbes9DXGrKMKbsUEZn
         lXD8LThhTAdozEeBAWm7mTvY5cFVQx2zM1joaQwCW9SatKrwDB808FYeX+RTjHuyzukZ
         8hBcGmFAz/KYIh1adqWHpkKdsPnNkc8RKNCKuMkf3cI/RslaTZ33RaH1bNxv6Lopa5JE
         dYNA==
X-Forwarded-Encrypted: i=1; AL+hErFCkjGqfjBdYhe+M5Prv70ZK0XxQFNttvmn14bNjEdU45A2LYHiwBwro8+mh18K/kux2Y4mM7d3wwy8mlCE2mA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGq/LaXSt4ORquRl8/J9d8tPExnc/xDyrZCybs/7RkgPOJVgJsb
	32d0sEkoC9IkvBBNBo4hAuq+FKpEO3CGBYG/6qAWNmC8REC4TO3A6gv+
X-Gm-Gg: AZFdTZeDywfSaUsvoTVwqriJqJshL0jT7ozoIwlfASnLJMrcEjTZ7V/XU0mCBuKFykn
	AXQNp3fIRzt+u/B++BYsjPwWWUmxJW7GpgnktRS8G2uZ4bxFJCi6YzvPmP90JjNplQPtg0Wr1xT
	FFYe0QMvaRSfhW1JUdFlvDDWWqyIeqAGV0Uax6VfwYC81jJuHAPvCnad6elI7hefPtva9kboQfN
	8+wIjDGu1BMXmMyHs+cTEe2KaC/bsQ1sycuEZNM5lW1gitJ01woaAtrkZNXgHi5CqkpD5RoDX6a
	dUe6eEE/C2yIybEjAPnJsfoT0NOGX7ilqM02pjtI2qeToBmyx4XLs/1+ykl0818MxZ7XgOItcoT
	JTyacrtU6YDy+5m7Mi8M3Jgk3pS4Db492gCdJTl1H44hVq5AunuIPWdGKxiGLI7OtqJE60pv/oC
	g27zz2AWiwWCDg5OFxZP5ZIu4QodQLvlcANyasgQabEyt0L7M8u/n5k0ckiZzKZeyVKdC7edg4u
	K8gXVCZOdcrHEIsjx7FYuzQSiyecog8Hlvs34nzqaR/1J71n3Gi538eRB/W6bMgtiEMSpiOwmQE
	nHaiyevXzQNe/8S3P+Hzsgqq3TTplfJFU6m01IAfJdmJ+IaSoHcPvfCjiByzebzHpxQwaMpR/OE
	S3fq1bIm0+SurxcI5Iqr9GsO5Ig==
X-Received: by 2002:a05:620a:538a:20b0:94d:ae2d:8a49 with SMTP id af79cd13be357-9520b3fccdbmr603919285a.39.1797795645312;
        Sun, 20 Dec 2026 11:40:45 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cfb0sm397556285a.13.2026.12.20.11.40.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:40:44 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v3 1/4] KVM: VMX: Report event vectoring error on EPT misconfig
Date: Sun, 20 Dec 2026 22:40:35 +0300
Message-ID: <20261220194038.58967-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220194038.58967-1-ndokutovich@gmail.com>
References: <20261220194038.58967-1-ndokutovich@gmail.com>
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

