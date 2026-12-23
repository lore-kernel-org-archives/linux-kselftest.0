Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063270;
	b=bw40sx/fR4AoMgWm9H2hAbWsIPByfbsDT6brhRhZCLyrcRy1/iNFYaAOyR+hC0qLW9Yv
	 mb2hb3Ffqsi/gleN4Kknm4XHF1GoW4WM+AciNDRXZajpHuuEVi5l8fAQgTwbQ5Hp4i8f2
	 HxzHlh6gWos3fth1lbvK722ijmvTY+3NiMeZ26VgbyZqeoDLEarjyS1Q0RnRGDIo3UKYE
	 YG47QKRXwRtR9VR5qRgGkrd6uvdKFLsaCh/eFHS5QkqbYV0CrzkOu2McvWVS0jru34Ygp
	 SeXA0W2b5KVwa/JbKIsHcaytBoo3O1QjZfXW5PaGlBj2E2/AFp1Y0FqvkRbkRT4ZeeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gll8O4AbVJlRtjAsoAzNxWqQ/4ph/wOZhFwKM4EpwqY=;
	b=JZsnr+MTTFPH/M/YLee7oxe47zBuc/uYhGkjwvUzJjq8D+P28hoS16LHDg3gwc0N4kKp
	 ctDgn9L/PqCUNK2tzVd6fYgscd4iTSdcMLaQNv2lYSkqp3ENN56TOl6gGTpVOlQJY5ayy
	 2az+Lnuu8ROXdnmbGKl1yyY8VVnkC4uCxXKChSpBGJdeFbXBQdVmGp/ReNc6AbSk7bjlt
	 VDMEYowjGv8l07c3AzaTgG24Fqkflt7QS0bGwvsbw6vCMxzGLXbSGDAdHKJnPWzNNZmBw
	 PQlegQp3bScKbSxboxSJe7Brb5FBXcplnjEXnNEEusZAcm37XY3S3hinv3i24xPXtgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qb1x7lqw;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2762606A68D
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 22:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2762606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qb1x7lqw
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5608e3fb9f5so26572881cf.1
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 14:01:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063269; x=1798668069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gll8O4AbVJlRtjAsoAzNxWqQ/4ph/wOZhFwKM4EpwqY=;
        b=Qb1x7lqw1erwMi95V1xBbnY3Fq2wNzWop2qk5qsyg+GgYMgl12iagXcnyb1HEX8Lxt
         c8UfLAZW5NdY2RwVI99+jexGsTPwcXfeVGwm1lAXrt1kyDDyM3MElvsqG5wFNdrpfYaR
         DLF8nL2B3j6fcXS/q/iz5gieZQo9drFmAzJV2n2xSEaihPWS35XIv0XeVJPNJ6Xo2SfD
         TDZxkQ1pX3pKENAxd9miAT0+fDIjdj/oiMOIzS9iPk9z0DRfSqVtfMNC2uXGLRJVyITg
         51PW0+/ROmY6W/+vpSCZFzRMZyijnpIYeb6fBXJViz1yFmGJ7YJqttPrInY1yFRGr25e
         N2Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063269; x=1798668069;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gll8O4AbVJlRtjAsoAzNxWqQ/4ph/wOZhFwKM4EpwqY=;
        b=AaA2qEUTDNvGOVw9Mjao/PPZHSmFwFUhCMyv8dydl0ytttJxujYtZiMQKWjJO8FJjf
         Ehh0xdR5fduLTf12IxgzW/4p5+oGENUXinL4bANNRa0wvzzpJO6WkbE1lunW1DM7anLp
         8Kriqzby46RM0ADPTVa990ot1WOm9Y+87jf+lhhVeEUYwsZOXbeTN8aPPkS8xj6BgZrx
         8TOceBcsWtGBFbfV/byUmPzHPPeD/gWc7QhtQrbkuQfu6kDbtvV9XJ5XQ+vTrN1McXpf
         gMn0p489EvIjL9ngcJriIzicJuSwqETwVkEMaatTLnH5kjr4y9FEpv2yrCdYzebbChoy
         WdHA==
X-Forwarded-Encrypted: i=1; AL+hErEgiU/TBu7cJdFqNeCNgQlJ/OeQBsBLl1G8vo6t3TXrfZutacBTepr2SapGXOR6qXySJMhRY/I9AVvqAvRYg3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsuvpoblz6NlHVGYD+kOa4DbTfXqv/5vTANYU9xazZ7w8pG6GZ
	rVCfClnTrtnfj5gKG2c6b7R/v+FeRVM8F2k40t7XBcq9pHEy8twipM7L
X-Gm-Gg: AZFdTZcNO3D3YC6lJm4WigRVsoK6Kdkzxv77PjMf/twyi4PC4ukSH11ytWAWZl+lJqE
	raP9liwpQLI8WL9cK+GZU7QhDHrrqKDrtVV5vkvLLunKFqlS4TBGc3zWYzjgs4rMCgB2LFY+YrP
	RbS8Ccxsi4yoKw0A5tsI1+yGVyE63WnAHCIHAU47Al337uc0oWIm1RiRpeSayW2mm77z+aLydo4
	pqKB8LdF96lCgM8g0+/rhjMwLTrG1nhhRQFCOGbbrJCmTiHMz3ZoBzXBy7iS1Z6T0UPI89Zio7M
	jUtSSlr9771xRXzDcZZqfZp/NSRjpL1HlWZ3ETUSypT0Km0c5++yoc/FpXF8MHz4ccc3w3NpJj8
	iSnGsDpz6JlM0TOIs0UU+3GLNht29t5IDnM8Kl4jFXXLbClcEiwNSyg7C2mnfe52xY8wDhYRXx/
	a6PYK4ywEW56kVr4wKFYRxx7JtapAiGDBuXMuMj6KVKev7oorrIEtdai9yHiS+fCDsXiOxhc6gY
	+GBEHVIrHRpcQeig4pRNHiVyoOA0VpzaVG0BPGP9JG/nDWTI1DHl6tGQ5kbCqNFZSpd/LaTNCqs
	wcF8+EI9+V58+/XxU3B/wpuItCHz1vTgwtkJACpgzpQ90L6MHGLSU8MclgLCnTTPaNvPZxpoOlz
	bCD/+AKUDy2kH8JujJorOVJFkHQ==
X-Received: by 2002:a05:622a:647:b0:560:50e7:34be with SMTP id d75a77b69052e-5608f46fd63mr129636711cf.54.1798063267937;
        Wed, 23 Dec 2026 14:01:07 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a653e22sm128646961cf.14.2026.12.23.14.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:01:07 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: pbonzini@redhat.com,
	seanjc@google.com,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	deepakrajko14@gmail.com,
	regressions@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v4 3/4] KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
Date: Thu, 24 Dec 2026 01:00:55 +0300
Message-ID: <20261223220056.58-4-ndokutovich@gmail.com>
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

svm_check_emulate_instruction() tests SVM_EXITINTINFO_TYPE_MASK to detect
event vectoring, but an external interrupt has type 0, so a #NPF while
delivering an external interrupt is misclassified as non-vectoring and
emulation proceeds.  Test SVM_EXITINTINFO_VALID instead, matching VMX's
use of VECTORING_INFO_VALID_MASK.

Fixes: 7bd7ff99110a ("KVM: SVM: Handle event vectoring error in check_emulate_instruction()")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 4155930ed8ff..2a368654e99a 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -5293,7 +5293,7 @@ static int svm_check_emulate_instruction(struct kvm_vcpu *vcpu, int emul_type,
 	u64 error_code;
 
 	/* Check that emulation is possible during event vectoring */
-	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_TYPE_MASK) &&
+	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_VALID) &&
 	    !kvm_can_emulate_event_vectoring(emul_type))
 		return X86EMUL_UNHANDLEABLE_VECTORING;
 
-- 
2.43.0

