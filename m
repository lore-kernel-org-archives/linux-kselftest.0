Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795650;
	b=YbYykNXt5Pl1q4qH27LrRcvP8S46yB0ishIxE81sAruEpXc+Sqh4XhGdqtRMbgGvEjbo
	 kObkzzMPA/bGZSM8VQrqfJIw1sSblWCPHU0RFGTkKB9wVGdURtuYVky+APQJFojcoZiTU
	 b3R0ZYlIE7mRVHQAfjNA5oQyxN959hVVEC1I7slZT2Yrr8iWxBO+fk289ihFQQcltN3LH
	 Kh3AWiYTZ1FbtA1xRILXfnP/IZ+9KR9M5+7KqytPus6zhI95uK4LuOn4oIW/zFEGPYsL/
	 RY+nXO4V6hfce7RUx/9Aem55NjoaY+o8lzFBt+7v7C+0AlxYNspqS5itFDw+MknyZgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Al5UpEcqGkjIivUGvGHyPTTMHcEUJMLGFWp/GUWZOwo=;
	b=OpK1yHZOh7HS29yDb2hxkjgvJbda8f9TjNy9r5lBjZWrZQTMDFZzrOUGX8NWLPMFvHV4
	 JjijJOO6KBjNGHsn7thxuMd8b6pEqlR0Pi31xShraPA6cLoNoh6Hxc3kCw4M6NpIZM9Rk
	 zdSNEBEws45S6W3c2oOc//R9xTvUGFF8EutnqZTsOAkdeeL0VZoqyrZr62je8UiOKWV9h
	 pVc/KgnUr5QA4NA65hMiMjitDD71vhrZ2nYldsOHEU6MudWXX3L8Z/fpacqs89NsmPnsh
	 j7J+X1tMGUxRyxURImpt3YtJ655J4V9KmHGQAlGsofipeKUMfpwYJ5CAMkls6DuAxNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2MVWwSa;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB5E606A683
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 19:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB5E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2MVWwSa
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92106d5371dso30197536d6.1
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 11:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795649; x=1798400449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Al5UpEcqGkjIivUGvGHyPTTMHcEUJMLGFWp/GUWZOwo=;
        b=l2MVWwSaz1dKI8b5maYeo0Ld/4CIIZYgH1j+qhtJKghqq4eMNvVAjfvLh2lhyp8x6K
         sYSS++YRFjs8egF+HYJ32fr/eevxuL89Myl8+ifLsa76pEzbxCRgAAzjdYJH2aiwsGKb
         nNAvSzxeP5+O7tgSwBXqNsSxGrtXGxrEoJlRq20BdI8rrnmbRfC704r/wRiuKyDfZx3i
         lWBEcrk/xpAQYjGPK6BkHbbKsldVYtYqXg4Yvf7QXq2FHXwqcvFCKiRU3fmIOYaPCE6t
         EOOXK7RK5Focym8MYw/0RIQu3pUrkrkRjLSeSYqekGhWUVFLTiObnCSplDNlctNadQmt
         XTHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795649; x=1798400449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Al5UpEcqGkjIivUGvGHyPTTMHcEUJMLGFWp/GUWZOwo=;
        b=F+I8Mz8yI/KY8z2AFAS16Dp6NghxMIAHEwyM3UbFWk4HZ/vfPXcpg79o5VjTOUjP/y
         N+npk93jmTC+PjQm25R04gKJUlS3EdqpBozan5jCgKUm07P1qHk7ej8kfqsXc26mwFqO
         amIsbrIf5VDQRr1FoKrK1xctVBKx54vHijFRhtHBvKyupbor9JQoCqqy2k2FcwtsZEVd
         ygD+/sRmv/sAMxOk6mhHz31hQtL+HfifssJT+SalBOtZsGScZHXoyyL2iVKC+OId/Zy4
         P3Ii+gmS6w4Fe5SFwjmSFx8OwNz2w05qaeoNJJMqYI7AuKPV4TT0WIAlBnIEd3ENxwFU
         sfWg==
X-Forwarded-Encrypted: i=1; AL+hErGH2wkthRGcSC9rGK6G/ylFo1wE6DMIojn6wJAa6nS78//4ZREjJWuh/swh928Cu+VeQNBXOz86YU7Kt7RCdaw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgTcOkFg0NwFcBJIPaVXUuvm3bOH2s6OluW13OVxnojpSyjOJ4
	2Uy+MZjwFAW4252nZ0QwjDooCv0p+Ix6xImvA1ksWzYLrqbCI42XzSDP
X-Gm-Gg: AZFdTZdEs4ymTTBUrIir3yCB44pac5f0YGcjN3nSEyxGUnH6hYTSQrrIAfRdUl7sZqv
	pUyh+XUg8cKfWl+fFbET3DJxnQctbhe7U10C7sGdVRYJI4lBS6fssLKMEPQjeYLe1SSKvDaoXma
	NqtD41UPpQUipxq3wnncLWXt2SSh9kOwAPjbglaG1zi98gFVPQ5F2jAm4f0BCBEKPdfgCKsw00d
	++WBDa/5ao8gF9b/7d7z+i5jGbFiT1x1TXKcrMj2PekAdIwbJ8HW+ULktItiePvTQ3W30aGbXvt
	2xC6277QcKVUoJ3D1lbQywB5JEvjEYc8JzATvyvzOR9a0U1T5nRK2ro2IzHLtEfrftCTL93UduT
	T6Z0XAtkAnaxod/GzI0i7BIG4TRbLUiYoaCMvI1fljJjsPoQA0d8V97SAnNAGKHmJtIQODn/bMX
	s/+kgHzbXIqEfF6I5Rhoy5Y/JLOhUOmNsxUJLVKTSK9F8OrOUob6z7GRXjeQ7srYe+Y0cfMh+Gc
	iiEjZ5qJyVJjohcZwQdL60B/PD/jtZOky+gjAjZvWroHoKCeI9DMfxLdkQSmji7llBOF5glceiL
	2ZxVCw4Tj6EVJMej5J7BmmYBVjHmXhbRYPVSzcXK9JblWAORVDzaARvN002RCXIBg7i3HLwr/Tp
	syn3XkrEb/zrO6tePSZ/3x3aYQQ==
X-Received: by 2002:ad4:5fc7:0:b0:924:877c:19b4 with SMTP id 6a1803df08f44-924877c1d2amr29385826d6.25.1797795648719;
        Sun, 20 Dec 2026 11:40:48 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef423d7sm38103816d6.36.2026.12.20.11.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:40:47 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v3 2/4] KVM: SVM: Report event vectoring error on NPF
Date: Sun, 20 Dec 2026 22:40:36 +0300
Message-ID: <20261220194038.58967-3-ndokutovich@gmail.com>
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

npf_interception() treats any non-zero return from
svm_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest with the pending event still set.  If an NPF with the
reserved-bit flag occurs on an IDT access while vectoring an exception,
KVM re-enters with the event pending, immediately takes the same NPF, and
loops in KVM_RUN without returning to userspace.

Do not shortcut through KVM_FAST_MMIO_BUS when
svm_check_emulate_instruction() returns X86EMUL_UNHANDLEABLE_VECTORING;
instead fall through to kvm_mmu_page_fault().  This lets
handle_mmio_page_fault() resolve stale or zapped MMIO SPTEs first, while
an active MMIO SPTE reaches x86_emulate_instruction(), which prepares
KVM_INTERNAL_ERROR_DELIVERY_EV and returns 0 so KVM exits to userspace.
Keep returning 1 for other non-zero results, including
X86EMUL_RETRY_INSTR for SEV-ES.

An SEV-SNP guest can take a reserved-bit NPF with PFERR_GUEST_ENC_MASK
set, e.g. for an encrypted access to a GPA whose MMIO SPTE was installed
via a shared access.  Reserved-bit NPFs are MMIO faults and emulated MMIO
is shared-only; translating PFERR_GUEST_ENC_MASK to
PFERR_PRIVATE_ACCESS for such a fault would hit
KVM_BUG_ON(error_code & PFERR_PRIVATE_ACCESS) in kvm_mmu_page_fault().
Do not mark reserved-bit NPFs private.

Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to the fast MMIO bus")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2dd05cd6b757..be43c6ece2c8 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -2039,11 +2039,13 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 	 */
 	if ((error_code & PFERR_RSVD_MASK) && !is_guest_mode(vcpu)) {
 		const int emul_type = EMULTYPE_PF | EMULTYPE_NO_DECODE;
+		int r;
 
-		if (svm_check_emulate_instruction(vcpu, emul_type, NULL, 0))
+		r = svm_check_emulate_instruction(vcpu, emul_type, NULL, 0);
+		if (r && r != X86EMUL_UNHANDLEABLE_VECTORING)
 			return 1;
 
-		if (nrips && svm->vmcb->control.next_rip &&
+		if (!r && nrips && svm->vmcb->control.next_rip &&
 		    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
 			trace_kvm_fast_mmio(gpa);
 			return kvm_skip_emulated_instruction(vcpu);
@@ -2062,7 +2064,14 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 			error_code &= ~PFERR_USER_MASK;
 	}
 
-	if (is_sev_snp_guest(vcpu) && (error_code & PFERR_GUEST_ENC_MASK))
+	/*
+	 * Reserved-bit #NPFs are MMIO faults, and emulated MMIO is
+	 * shared-only.  Do not mark them private even if the guest used an
+	 * encrypted (C-bit=1) access, i.e. even if PFERR_GUEST_ENC_MASK is
+	 * set; doing so would trip KVM_BUG_ON() in kvm_mmu_page_fault().
+	 */
+	if (is_sev_snp_guest(vcpu) && (error_code & PFERR_GUEST_ENC_MASK) &&
+	    !(error_code & PFERR_RSVD_MASK))
 		error_code |= PFERR_PRIVATE_ACCESS;
 
 	trace_kvm_page_fault(vcpu, gpa, error_code);
-- 
2.43.0

