Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778109;
	b=CkCQNnq9/296UsB8DJg7THH+/0CLRYN9pTSXFB7HvMfrBCJ4p9Wk4zqBCIEQacdW+exA
	 UsyZ5bsaeITbvklccu7uv7+phXc2fNe2n3y87ybkMVa1jj4j8xBg8PU6PXn39tXftadpk
	 +rjS1tE9crFsVVRi2gm1QopoEZI76e2SCbaanlpuockYb6a8l4rNBBfyHHzlO3K4p9rWD
	 R1vOZCNfXArfgmeDVt9nJ5PreWVB8FhFCsrNwAcJChRhH63vx4U9VX3Y/ES4JOZU02KQW
	 9ep7ivgX9KrZy1TiehGN3ihWcl4mcDRmxZQpQ9uvmxLDO5NFwNpLX9rvAGTpefbDiFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MqfKgwDxuqBlVBiiSbSSnplPXNkn+st8s+ZfO3OS8fw=;
	b=d7fMa6X1BALL1EANTwr4SZ99iFEGqGnCjytIBdHGgqytLneDbYBOVPHXPD7Il3rK8hmJ
	 oHuKbRV/gFhU5+NlOlX7z6BHu3yrVa1K6xwM6z1OgvkY4ikcpWTIDV//dNr2aB14Jrp9o
	 5tkuKyuuz19zwfvnmDgSo+1xumEOnoTIZtUrarxATJkE/+fn3WXVyZfV8EvqxoKhWMNqf
	 FvAHgU/lBvDEewuDjkolSOjSEgo1DVMs3xprTIqYWornjxSfKvQUBmrhWj2vtNEsSCIa1
	 dV6tw+uKQt27smnxrCJ3vk2J9ho/QxWTx+WQ/8oJOt7h7s1SJxJoRXs5k8zdBjZo3pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsTTgaR0;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58532606A6AE
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 14:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58532606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsTTgaR0
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-56030093250so51909051cf.2
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 06:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778108; x=1798382908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MqfKgwDxuqBlVBiiSbSSnplPXNkn+st8s+ZfO3OS8fw=;
        b=QsTTgaR0AsgYCOnw+wdbjRU1Qt2yT959CRaQPTZAMmyixV5fUUzAmafMoQYa264IgY
         OqyhnkVb2WyfvuMIzh4EC4IATcbEKeZueHx+ENU6Z1WUB/6GZFElr1jF3OAnb7Z2F6cZ
         Mqo+e0cIQoNC03Q5K6X97SynT6TloDC0vQDn/KNNE/pztibEBwv+jnX8qIFtfypkYeUu
         TkhkKmatAMBDx3ocZf4lJYAqEgk8ZR+fd6J2SMwDC9N1OiSO7UcctxMkqO2/Jhco1NkC
         YOz/Jmm+v80trAI1xJX33kkNWYpVtAxigirUB2A5Fzog4hQ2h9FZj3+BZUlhwJ3+JmLL
         Disw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778108; x=1798382908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MqfKgwDxuqBlVBiiSbSSnplPXNkn+st8s+ZfO3OS8fw=;
        b=f075yaDzcXDS+bS/wWkB73L+RL6NFTXYpFkaccgEljVF5gWpLpyZa3cM/DX8DRbTJ2
         FmyFesl/t5BIly/m75dF/QeacH7SonbIvWkNIaIX47MwhJa7gH85ZVqbDPCKzVJZDjb1
         YxlcuWkfOsMC4myFPqO+Tge0Wh95sZOGEsK1JZowkz9aFtnBKMK6+U3dudyRs0i+aIj2
         elS9LP09C58iMiRA85jwpf+S/QStLAhX8OyXjFdfCP8OeV7Hy0BmjgTS9pU8MnlamhOk
         0si1Nam0kzKnNarIUYrhCk2yWvZSTo5Z/EWe7SpiHQVdjgZAh+umvfm0Pc9ObLuwIqg6
         o9Eg==
X-Forwarded-Encrypted: i=1; AL+hErH0HIInPNkWQJ2k5ljsVt6YmRtm/Ygl36WOaK+QD2CZ7Fx94yuVL8cD2E2eij3QLa5Lbw7noABqewKDs0muUAw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvjFw1AEnqbtBFE0j/5eUJ57AElpzJNC7F5PXBVgWaHmCnGy4P
	4Y8RLO5Y5pxyW/ZoH8hNS3wfuqdVzh+lsOiXbUCyhwPANVPyH+jYmw5f
X-Gm-Gg: AZFdTZesZ7wZqkCSI07CUv5/EdhCfSjEhytkIF2QL83R0XxOe8wXmAfsYDgeehS3ndM
	LzBq49GgcNC1eiPmN2mXdYG33mpoeejI1mIENh8WS4SWLDzhtjw6ch6YOfAV/GNnqAOHpqb5VRV
	VOQsQmQ/5HJGL3sxAXES4EetPnhVfkeh/xI+4vHhxqiA/+jrK7yKBZJ5CHUWDLAy+W5onoS6x/G
	s/A7K42sYwBhJpkg/YhzH5ulGzBITYkbm7TxSOjN0UfyEL2/btv7zZFxy0a/LGtyEpj5NLlt00k
	n+NMvuY6u+8T3/MiLY3U8WZLpH21CT3Pv8MDmJuE/Vc5B/i7tY88m13Wj4N+1MXEsFrtSUCISYl
	w6TClmj3gTKzdC+U+Bq9XjEk0L5zhhNdlVp+0rtZcH7F2diUu30Mj0HKh92s/IualHAe3rBhi7r
	qcdCYVh/xvrt18s7dKapj/XpEUufqK3Mb6UlczC6KEnDUQyVR0NcJg5Qh8/n6lI7voeR4nhpWCm
	nQHpAMKCLLZcL+BjwEpqaqkgBXF+49U9IWbrpH3txUPGa8ykNSM+GpxS35TflNVR2Hq6nhUbyME
	auH0ETGrg94LFnyPn1XebmbondqX4POZTkxhdBZOBECZZvGGy05d4QyZlJ6VRidukkW1wHggJWi
	C/cPFLFrk7rgunSFSgbVs+DiAnQ==
X-Received: by 2002:a05:622a:548:b0:560:1f7b:71d5 with SMTP id d75a77b69052e-5606c4883f0mr70763941cf.57.1797778107920;
        Sun, 20 Dec 2026 06:48:27 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56073e16097sm26378041cf.22.2026.12.20.06.48.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:48:27 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 3/4] KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
Date: Sun, 20 Dec 2026 17:48:16 +0300
Message-ID: <20261220144818.1169-4-ndokutovich@gmail.com>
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

svm_check_emulate_instruction() tests SVM_EXITINTINFO_TYPE_MASK to detect
event vectoring, but an external interrupt has type 0, so a #NPF while
delivering an external interrupt is misclassified as non-vectoring and
emulation proceeds.  Test SVM_EXITINTINFO_VALID instead, matching VMX's
use of VECTORING_INFO_VALID_MASK.

Fixes: 7bd7ff99110a ("KVM: SVM: Handle event vectoring error in check_emulate_instruction()")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 80857efecc07..e6affddbdabf 100644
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

