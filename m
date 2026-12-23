Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063266;
	b=1SKB2w+cIjfpS/0mAvADAnpSn2l7p+cvzN/eiAitdYqve4vlRx4PhKPuqrsbumpkOkg/
	 0IweyGBnwI7DAU32xMFT4tYWIJ12u6lfhWSZfzia7S7ag6F+GCrgPcRxbVGD+IKkV44VA
	 C2Mc+OiP3B4HrdfBP2vwa2imR9LJyILlvpXhI1ZBpL18M2DjNaKln2BrO69PASJ9JENlP
	 kjMbbRniLiymDM/QcXilYVMu0R1/HudVGJT4OmV2xhN1zotr7360ayRwmV7FXLXDTw9B1
	 a7RjOOJ7sUojJSb6ymaXjLbaKhC6QgQNq0MMhWnY2ctHxaJtUXu2J5FgHEuNBALIGrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iVcdplJap8LcoXsYQ8rRvliFspKSSdbMmBA18u7kL7M=;
	b=CHyBXrNwoLrc8z3YBKlDz1ucc4x2cV0ydkD43aC3tvgadY8XodT+ecyAO1ODugI3ZjRT
	 VshH7+/oan2Uk1mvc11iSvQJPyUk8YT59xXC/ceV8dycW54SWWLQtUrRWo1rRPOb783Bq
	 0zYvGIfbTg4cCZhDHhmED+4A7gR6gut4xLjddSGMaXlyVlXI6SOL216v+yrkZ9Yv1aCmR
	 T934QTdFLOsXWz2Zn5R10q1YZxp3iTTn9nNbwXVT1EvaK0wmvCQ7B49Vdu/aGzQwj4f6h
	 AUEAMk3Lnu/W1Ggb8wrCexj4ydo4CaflsKGcdiipRud/DB2O6KlxCkmZ9yIpKca+ssA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8RmUY7I;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C43606A6A3
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 22:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28C43606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8RmUY7I
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-951589aea94so212384585a.3
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 14:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063265; x=1798668065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iVcdplJap8LcoXsYQ8rRvliFspKSSdbMmBA18u7kL7M=;
        b=V8RmUY7IQrEsH2QmYjtyfWJHIWI3eqKkc47Qx5wKwzMuL2qlp4AJsvD3N/4jrET0d5
         CK1YIn/d/ZDjcSfQP9Kkj+0aXK19iwpvjb759piuXzv129Tr38oaFQWSHPPaxDM/Cvlm
         8rgRniCbo+1wTqpP9LQlUgmG7xKp79ZMtdo9uQ3CjNQ2RC4eWCTlHTHt5RyzoKbPTpV4
         DRB1y8lRyy3zs9+exut4TGelisAjjQ/iAMVrcb3jMrIX+ZC/7Aied1F9oewmIygFFW8r
         ypKvmZD6+Xt6GEgOe3H5f5G7SVQTOpX4sDpNtwR6T0lH2ZQoIxZBJ5qNS09m5CvJyKNz
         ewog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063265; x=1798668065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iVcdplJap8LcoXsYQ8rRvliFspKSSdbMmBA18u7kL7M=;
        b=CcG7dJZ/kvSWluSgB+pR3loStY5T9jRoyEk1HLRt71NUmEYLqfDetL7l+jqwcmhCeG
         +Fx1LYUBFUnXMV9IG3TIFvxjMUNkAwD3OSILjIzNXLMgqH4068WLBCjcTSSejzxkYt+l
         HEEEv1piU8rZXNPiem/yxTlSwPBvmMwbGBhFlmSzq8gRFFxgt6AyJ6nBsGnmKqLnuRrN
         AVXWrkYUbOEIgK6YjzDjqxLSB4nGxFL/WyLgyCBiDeBR0EoHs2yaDI4l5P2ZXlxqUCxs
         yAqD3Zljxfy7M0BmcFPVHLgN7zTBhar4STp88nYrTlMVwPg9AFbiaIoaANAbhezpHs0v
         3MtQ==
X-Forwarded-Encrypted: i=1; AL+hErFiumCd5nXrWHmuQU+yQyn3vHTsiHV3za80oXKig3ZmeC3RcgQ7r2IHqa6iNcHn5McePT+pQ7DceceDzR6zlLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHArCkGzpt1Iylp34R96G3yUzFN1lngTv3KIIw2lBSyGadDqcLp
	OqZZ1Y+hNcS5szITpsAnBuHR32BjY76kwLP346QQg2Ya1cNk3TYmKiuE
X-Gm-Gg: AZFdTZe1t6tAJZv7S02p1rklmxJdqCTiqBZEHrjmYlb+Sf6PYh1pJZYC3xgkb1t74Y/
	oMduHKjVafOXiSNjmi45UVzLzyhZwU3C6cFpfa/RxgGlSu8sDZiBJLTQgL3vvQsgKo2C04VSRqC
	GZMYttLTq+XCl2NGHUpb0xzpWRhM7SZbdQ8lQy/ameYXYNs+OnZsfUqBQSwtP99fSB/M1DaDadw
	dW4GSY/2R5hZqhRSk/maSrW9nMkGO6LLoQ5ZacZBnJFFFWHGWbPh1yXiMRCL4SKHoOGmNFob7hc
	lLjAz6Rktb/PwzeliIVPPErVKPTZA2vspjTHHgp3dOIneB2EsRp3PgQ/4OWo7pkxaGcYppCLqz5
	q1lpc7kSAGsvaVtrRISrHnwQUCa/qeqTMcRMUar4qwwtWmXeyVj2sVPLnEytr0Goq9cUPVn8AZM
	xSpVZuzYzPZGBF5zo30lHraWZqGy5KTI94WT74X3wX2P04bqXFiIpzrj4KgQPiJFfgw3JeKP5aV
	/6AnsR8TTIZQmQzXuZzo0ku1DEVx7eGZPVKlTJh1O/fS7w9VGpyrovOWI8q20bFjpt93CY01+0E
	lQy9PxAEPpPrI1jtgrF1BUzjcnyt4m07yzxAZn+5c2CU0o5gbr3YZiLCtzJbBWQzvx/I8X942ZO
	GgFr3rNjyzZccJt3kdt+grxTCPg==
X-Received: by 2002:a05:620a:448f:b0:955:58a1:57f5 with SMTP id af79cd13be357-9562c2eca55mr1315704085a.22.1798063264995;
        Wed, 23 Dec 2026 14:01:04 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522e35sm1149620485a.24.2026.12.23.14.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:01:04 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: pbonzini@redhat.com,
	seanjc@google.com,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	deepakrajko14@gmail.com,
	regressions@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v4 2/4] KVM: SVM: Report event vectoring error on NPF
Date: Thu, 24 Dec 2026 01:00:54 +0300
Message-ID: <20261223220056.58-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223220056.58-1-ndokutovich@gmail.com>
References: <20261223220056.58-1-ndokutovich@gmail.com>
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
re-enter the guest without clearing the pending event.  If an NPF with the
reserved-bit flag occurs on an IDT access while vectoring an exception,
KVM re-enters with the event pending, immediately takes the same NPF, and
loops in KVM_RUN without returning to userspace.

Handle X86EMUL_UNHANDLEABLE_VECTORING in the reserved-bit fault path the
same way x86_emulate_instruction() does: report the event vectoring error
with kvm_prepare_event_vectoring_exit() using the fault GPA and return 0.
Keep returning 1 for other non-zero results, including
X86EMUL_RETRY_INSTR for SEV-ES.

Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to the fast MMIO bus")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2dd05cd6b757..4155930ed8ff 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -2039,9 +2039,15 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 	 */
 	if ((error_code & PFERR_RSVD_MASK) && !is_guest_mode(vcpu)) {
 		const int emul_type = EMULTYPE_PF | EMULTYPE_NO_DECODE;
+		int r;
 
-		if (svm_check_emulate_instruction(vcpu, emul_type, NULL, 0))
+		r = svm_check_emulate_instruction(vcpu, emul_type, NULL, 0);
+		if (r == X86EMUL_UNHANDLEABLE_VECTORING) {
+			kvm_prepare_event_vectoring_exit(vcpu, gpa);
+			return 0;
+		} else if (r) {
 			return 1;
+		}
 
 		if (nrips && svm->vmcb->control.next_rip &&
 		    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
-- 
2.43.0

