Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778106;
	b=AgkYuuKz7S/bBZksxDKqNyG7gZiZT2RxtLrpNbGcnkZdPOOYYDvDC8IlXJNgCrmqojHb
	 st5uhUZXWZInismnnnVv3IEf65vNYEhVV9/1OpETmGJ1QRmX7ObOyxkvvJ8vTB60smf31
	 aZv+Klamrf6ieZlbxlsRRKVEQVaZpakCiPT2YX8CupcvAvOYZOJsxenVsBIwcQH6tjUdB
	 Nbc+zkDoJ0VQjvWIC9Qb0YIXETkvWoJWWoDSkFx42wP+N98ucvQrZdEau5XhcDpXJ2mQw
	 4eu+pKOY54qM51PjIKTh/tDA9jLkl4VryblK3yI7+PdTzbVQ0FkD/DoOIEYwHVKdb2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S7ciDDJFIc+0G4lr/HLLcxxHeWpb9hksrqLDdVmvQ3Q=;
	b=qNgjt7tbYSiZMW0fPWEpWqVOZv6FdbAhDoqPL1T0MPDwsrJlk5Z/kFqEOY9r78e8DXae
	 7r6qMJCODzkGxrU533fgYvOSHKQ4sU7At/Z8Xw5Ux2sLAGiNI6KU7N+tgwVDd4oPaIy8L
	 zhG3MoCqWtcIQ/oSZFmTtzgh28kf9VLQFISzpkwhDzDOmQjxrih3r3rYehRfaR2RJfpa4
	 x+1Lu8j3mgQ1DdkfuxFbp8lTL/xC0A4BMObTNmoPnPn7Az96e3h5hzpvec95rmi8+2ojT
	 sexKGlIRJHMlkuGiROdqPk08oS3psT6o9iOZP8Cst7Kh8c0tgV8uzPxK8+cSrNqeJ3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIo1Gx2s;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49CA7606A68A
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 14:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49CA7606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIo1Gx2s
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56076c6532dso7166281cf.0
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 06:48:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778105; x=1798382905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S7ciDDJFIc+0G4lr/HLLcxxHeWpb9hksrqLDdVmvQ3Q=;
        b=FIo1Gx2sw7pAYW+4cuSeYFkiGALQVK4gPk8ypotcQUNwEdXd9vQaMKknBRw52kQp08
         1lDlwSTL+3aT/lHQefhpJGi9vonqoRA5be1UXkypm6Fj6jArkjr78lyVptjuVverlV04
         ApQxpacflMekcR5aDFAqxt9hjyf5yzZAODKMoAU/WCSM8A0LgNr6OmGEgF6xVizyExoD
         uJBfTZ2hBPNNW5OtWGsWtMigxkKOMHAbBDrh3PX9Yfqbk6EVC/1G84OmMBZ+4M9d5KIG
         Pz52/BheFHxSNxwrnoptekpthcLxWlXUmcBQ3FfcIjOqiyVXLtFfcjoq1kkoN1Ps0+Xe
         7HAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778105; x=1798382905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S7ciDDJFIc+0G4lr/HLLcxxHeWpb9hksrqLDdVmvQ3Q=;
        b=ucT99YEN/bZ4VB+OcVhDpZegp3u1VIeumcMX/gYD19tSdISY1gB6Zlq3Jlx/5q5XhG
         C4gpF0GtONUPCJ9Knl/lyVlMsLYCpg+Uv5A88oxtZPzF12wLwaIOPXRDWn76yRjW4RjQ
         Cq20j1OvtGYkUTFSpV583LF4Z2Pc4x1C4VoltQv44YfQTVSZaLlzO/apKH2o0x0kQJdC
         Q3MK+cgDjL6QggOjNt96Q274RqLxLMBNsQE4hNoDrg/TYVi0nJEAGun6vCQree/Ynwb1
         DKVJQEtP+bX8bWefOHyLXhiO+R1A3LUph2FlZtU3xgBtxirki6R60efXAOZMjqjKfzzP
         ztAQ==
X-Forwarded-Encrypted: i=1; AL+hErFT4h6a2uw454aOu78CY/dh0Xk4DFP2poJLIQWOK4ibIAS0R9lzHM1HXTGIwSXrfPInElvgQO41OAo4bTfXv9s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcRjWt01dRAlGXm4KZRkGKlk98p5wh4HuR0lpX2e8XG9rxdHhA
	cqKNA8/jB3xGCRICDRWuQXpNCE1eXilCHKinak2l/ULEYCKyMduFj1PB
X-Gm-Gg: AZFdTZc1thfeaGHqM/powpols+c9iTHwigiWDRtchTgakW1wHYy5zgm8OxmRNLDa6ve
	D3aT41AqYDd8U8BkATlZcAbFc+K4Th6hXkYispjo2kvOJ9wwsfIN0xWoFIyEr8SsKm7JcOKocuH
	k7Qfa4il79V6FwS638PhQcOMQ+48fV1pPkhcee5KfWJ/O+JozKU6veXa/9z/Fc/icVH+nRHU8tw
	CaOWLXf+yGwNg8Ewz6bftAbtrnefZCfIuh0qxoiahzu0ZxFZZUkRpEVKMULpNsCt7x3hdNu5IzX
	04VPxFpUKnOZZWjqVy8GTId848fN2YvhA8okBoSkWPeVjYBtNFGsnJyDCPTrDNLIsJXDnJBwNg/
	/TprDEVnkn1J1V8bVoWyek4Iq4RPAJNboGd7p1L90ChYCdYd4cRtPRCBkv/35ZvMQjhgTOWt/+E
	kUDgFkFDoe6yHnguf1cXoqmzFHblLqUqpKsz3IBeVA0Q97awl5U2ayv1rMiNvIL/EHVjP0/Tk7h
	44vjUt7HhAfhzshTrKh+NdEYzRhoGU7PSrbAbWQn9C5kmgwyJrADA1PIIcJvOFxAP4BbtnR7Ba6
	8oUlWXkSYZOhfeABarj9aFg4dUlNh6yI0lUZHuCf293NTJsC8NSAJ2Hdvrk8vHJIa3Td4Ta3MfI
	iV0y2LE+bylRj11wMNM82baBzFqH3Tbqv1NBFGOGYf6PwQwU=
X-Received: by 2002:a05:622a:34f:b0:55d:6cfa:3e85 with SMTP id d75a77b69052e-5606a511463mr75994811cf.16.1797778105378;
        Sun, 20 Dec 2026 06:48:25 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607be10facsm11046491cf.26.2026.12.20.06.48.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:48:25 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 2/4] KVM: SVM: Report event vectoring error on NPF
Date: Sun, 20 Dec 2026 17:48:15 +0300
Message-ID: <20261220144818.1169-3-ndokutovich@gmail.com>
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

npf_interception() treats any non-zero return from
svm_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest with the pending event still set.  If an NPF with the
reserved-bit flag occurs on an IDT access while vectoring an exception,
KVM re-enters with the event pending, immediately takes the same NPF, and
loops in KVM_RUN without returning to userspace.

Handle X86EMUL_UNHANDLEABLE_VECTORING in npf_interception() by preparing
the same KVM_INTERNAL_ERROR_DELIVERY_EV exit used by the VMX EPT
misconfig path and returning 0 to exit to userspace.  Keep returning 1
for other non-zero results, including X86EMUL_RETRY_INSTR for SEV-ES.

Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to the fast MMIO bus")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2dd05cd6b757..80857efecc07 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -2039,8 +2039,14 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 	 */
 	if ((error_code & PFERR_RSVD_MASK) && !is_guest_mode(vcpu)) {
 		const int emul_type = EMULTYPE_PF | EMULTYPE_NO_DECODE;
+		int r;
 
-		if (svm_check_emulate_instruction(vcpu, emul_type, NULL, 0))
+		r = svm_check_emulate_instruction(vcpu, emul_type, NULL, 0);
+		if (r == X86EMUL_UNHANDLEABLE_VECTORING) {
+			kvm_prepare_event_vectoring_exit(vcpu, gpa);
+			return 0;
+		}
+		if (r)
 			return 1;
 
 		if (nrips && svm->vmcb->control.next_rip &&
-- 
2.43.0

