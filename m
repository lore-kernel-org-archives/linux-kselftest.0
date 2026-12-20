Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778104;
	b=QXdLUMJC7opQhHjMKSuc3KiYBZI7/sVkS4ohylmHkYUKUTOYPhKG/Uat7udPM8W2YA7T
	 T2iK2qk43CPJmrMa4rath8R2ND1LdygHZObW6eAT6o76BzgM6RMd8aN+dQ3neQIaIS61b
	 At5dWK2LI+ynvzD98BD7qnDQ8w5O8eCmt37y8BfIL7SfFxoVOuFDj390NmtOmQKcznOCU
	 BMzI3qFoExV66ofPqphUosbzkqkSuPj0KD0BidaZmsLgQ5XriCn0rjwNS3VxAnWYI8LmK
	 rwhSxBkH9rCOTkvMi2z+CJ5BLu4anuut2byJKee6sNWMv2omtTpEmsNK1tNpvBJdVAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6c/4sxCdgRY8PFGNqrAemK0SYl1888NeKLPkWVlDYbQ=;
	b=uBlVxQJmEiLiAFyqLepDUQPBsDzlz8t/HZSblIQGdNp+/04YHKZouEMvjr55WFxEJpW+
	 tZg/QNhdUFkf7GS/6FaiWf/LtswlNYCbw+7oKu55ciEhwKowViphAJb+iQHQKzdfjIq/a
	 WaYXvCmwQ0+3A+9u5ZbW3D2f73CvYztX7ePprVwrrnYakXQHMD3+BfSUVV1xBx05f3Stx
	 Je+pToAcPbMcrq+cM1XSIVySENE6OD6qAzUGI3GKJNeCpfdVj8Y4IomOGpRJGZcVVf/pe
	 ec1PB9PW4v7WdxJEbjRPSTDJdCdA/dGfjpWh+2R9eZBxJK8XxsAiU3XRooNBfUBD3Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKBbxaO4;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D11C8606A68E
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 14:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D11C8606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKBbxaO4
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-924824cbf5eso6508316d6.0
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 06:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778103; x=1798382903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6c/4sxCdgRY8PFGNqrAemK0SYl1888NeKLPkWVlDYbQ=;
        b=ZKBbxaO4l6Isrv1LYcPro/4ZwhufzHrG06SaaPUQoAgYhoSBL6FzmyziJ6Iy2rkToy
         G1fSPMD7NZG9OGOpY3ekBQBWXixssj0UbOwIJx6RIvC2uq+fdYTRCbHxgw1JBREPwKL4
         cN0zP/AXJtXn5uCQTCpgjuyET/iZ4IOF27oPdR+naYT5Uh9owjMdx6OuueQ0UH2qjvyw
         fAOuvL7GuDkxtTy5qBUPz+Csgkx1CfiMzf+nZvDHLxSVpWP5NX0qXlS3DFWCjPctlIxy
         RhYwczBYTGvBS/7yxuGzbinc5MW3xtUGDlXbJpiCQI6JPAVxu309vhbeXkGYZW6wc5xr
         zrTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778103; x=1798382903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6c/4sxCdgRY8PFGNqrAemK0SYl1888NeKLPkWVlDYbQ=;
        b=YLuQoWx7tfNWtPF/orUadIS3MV97hTnbTzaMX3YtwV92eAdDfcCsrOt35hkjdOVlzU
         3/tG7aQud44zTCw849Mx1n8PDqA6LdT/hvxwtSL3giw47R+/tYn8uuKf1YUSiUpfbr5R
         tEYaRJ/8s3Ik8Q69MQtUooaKTFDGsmTmG1hWkabBj5dNzywQ8iGGKDCCAhWFiukPt4pH
         uQl7KEob1vWSY12fSv1no9TQU32/LOO2Id6nPmqkXuOyNX7XdPc5hduLOq7U7emZMf5f
         zp4MUAdpfKB2Y6RL1nLBZrZSxhaLmcAbz1QgmZ2Qyw8h7s8FbBnxLeGu76rd1UxZ/L9k
         1Ppg==
X-Forwarded-Encrypted: i=1; AL+hErHhOHpUYu1Cm9M722BfIRcLu0yPn3feJNKpQmAml9HvE9Iq7DUqYCqi1ntp+ddzeH9PB/HaMlPpwEf+mmqgtis=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlxEbdHhKeudLpike2N0Ue1mMPz/C2gzsTOi6AMzb4b+SbJ9G/
	KavBeEyIqiYq0mJ8PTX6enyvTy1QUDm9xbT7007Ep5JCJDyCVOZc78nF
X-Gm-Gg: AZFdTZfYonqimOFYTDYwaFPGtikIIjKRXjFRB2tBamwswbxDKuHnbPI2ySVANHpe+z0
	+AdXxG1InH6OLcuHkTaZMM+/5sYWDgz1t9Z2t7wVQqg6b/oLzsL0bPBWXiJvayLGlgYzK8C86u2
	rQO+PiurLn/GnNUwxkYEOs/KQh9Pb3A3fUEPqU19OYo6r1OK+ewJPVX581iBaXKxY+PDcXu16xy
	tA7UyBqr8Bl6FC+BWiTNBGny84XQgGz9EmULlXRUHcqaVdPVIKWD30pqoBFX5HQidtm/8SnnKpV
	P85nHF/Wxh2Cfq0x2Q9VIwrS7FtlpFRiqmNQomPofgj3GJdVANQancdIAaVU0tr8iK9Hjc3I43Q
	jC+XDmfQU8QEAnR7k1YV9BwYU64K0ntaTcnARFqjgw6uSLcEgiBIFI1gx/Dz3xkE89vUnJFshRv
	sSXFJSOEkGc601z0wHnh3AFJLAW1IxQGf0PdQ7iedbn0X0D0Ijr9OgVgHmpbBlGVErrbzgPVb0m
	dw9WdXwZ+w/mOupJ5P7G298vsmx7yO5/rItC/hOnP9sNxJgnKsvelTajPbuYZuaLdmvGYvS1azd
	YU6eBQks92/buXhudkeLJnojiuBAesGP8l2TcqfoNjcCSYvQ/crzg9sNf3beaY9wXZkqyUjh1Zr
	z2XLR5iUNL6YilysK/UiExjJ9+g==
X-Received: by 2002:a05:6214:c6d:b0:924:859a:3b59 with SMTP id 6a1803df08f44-924859a3b9emr27641976d6.20.1797778102857;
        Sun, 20 Dec 2026 06:48:22 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4706csm33855206d6.42.2026.12.20.06.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:48:22 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 1/4] KVM: VMX: Report event vectoring error on EPT misconfig
Date: Sun, 20 Dec 2026 17:48:14 +0300
Message-ID: <20261220144818.1169-2-ndokutovich@gmail.com>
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

Handle X86EMUL_UNHANDLEABLE_VECTORING in handle_ept_misconfig() by
preparing the same KVM_INTERNAL_ERROR_DELIVERY_EV exit that the EPT
violation path reaches through x86_emulate_instruction(), and return 0 to
exit to userspace.

Fixes: 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()")
Reported-by: weibeu <deepakrajko14@gmail.com>
Closes: https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/vmx/vmx.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index af52568b551b..c28892bf10aa 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -6009,15 +6009,22 @@ static int handle_ept_violation(struct kvm_vcpu *vcpu)
 static int handle_ept_misconfig(struct kvm_vcpu *vcpu)
 {
 	gpa_t gpa;
+	int r;
+
+	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
 
-	if (vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0))
+	r = vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0);
+	if (r == X86EMUL_UNHANDLEABLE_VECTORING) {
+		kvm_prepare_event_vectoring_exit(vcpu, gpa);
+		return 0;
+	}
+	if (r)
 		return 1;
 
 	/*
 	 * A nested guest cannot optimize MMIO vmexits, because we have an
 	 * nGPA here instead of the required GPA.
 	 */
-	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
 	if (!is_guest_mode(vcpu) &&
 	    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
 		trace_kvm_fast_mmio(gpa);
-- 
2.43.0

