Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795653;
	b=3hh3rUHmIobj9V5espp3ehqfAB5LuKMjvoY/+lSZeUvcLU26jWVlc0Fh54bn+j19e03l
	 7s2aBiM6mLUnxCNkTQVCg3UnIRAEAMIHjshdKbIOLRlTYPgKo8D53SdtWBIWlljPLvG7d
	 zS20CNly/5mY1tvmlnKAvz2XW+xGIYoH6h6aSsyrrk4RTUAyKR9Mr+ZG7sEq9pOgcBiQo
	 WAOi4R6ahDWJkdUKLOgGKJYZNZIoG0wP5j/8m/IMZ3gWWFSFv0Yn9CiJYnbobN4B6vu7a
	 oLxJFbISgdn5ylve8+KiBSdfFQ/6Ku4G4mytc8W+cL3Wcw6K2Ck2HjdrOC3GJrbCJlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jwY4upqZtJeExt8RkrAg+erSIin36vLTBcn6Nr5dI9M=;
	b=m3R0TtfwXh/UjcIKbu8ryI6iOdfjuUtQ5VqsgeJr/WH2vCbDO/Pj53aidxsH+hKpLSH9
	 0V6jh49HzjlrqmtbD+5thNKIymDVtDRYpTriqNoPvgpwuG+ZAeQdoM2GZk8XJqbiQazJa
	 9doWF26acR3kKZh8Uv9mLZqHqstLrvd8b3RDPeE858tLnmIf9tNFmIR/KdO8yGUqF1TYb
	 bgYMnYvwb7vuKQ6PqQ47X1ilmo5JvJtOnhAzMQQ7Ip+fBmhwD3GlAFainkQNjt4McYSvv
	 d5OiiZGzppRpSMzY7os7ocQyQAiy5PkZON3ibh3WHk6dEIRbWOcl7Yc1PAoBKpV2H7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jau0QttW;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D598606A33B
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 19:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D598606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jau0QttW
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-954596b8e8cso11878385a.0
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 11:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795651; x=1798400451; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jwY4upqZtJeExt8RkrAg+erSIin36vLTBcn6Nr5dI9M=;
        b=Jau0QttWOBBv9Q0Pfhf5zDJu+iePeYbM1U4Ms5rLy0Go8WraYqwZm60T9CJDVfOvQw
         JDKFjk/GpUtVPNUI6Yy9KBIcNuq8MPbpjxkDS4cDwraqDQMPIbXtf1w8JfQyl8nLVvsv
         VoGPXsGXlhfqm4H5KSuOTRDd8PLUKH7yn1gxsZVcKEfek83pWaeQUMK48vyRUs9xTjSz
         QZcbJAMgrSY0zzi/WPCiHRsvyD3LhuiGM5GUs2YgbX4Ck3nROws9eTfqzeegAa/5t2LW
         4xytW+Z0nb6l2da0Sgn70A4k4z+WgBj3w61bQxj89q2Uy6v6uX6gVOlgenxxXROCTZBc
         GQVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795651; x=1798400451;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jwY4upqZtJeExt8RkrAg+erSIin36vLTBcn6Nr5dI9M=;
        b=Jy3XEh3KyrCIB3iKZs7yH1s+e4fmE8By+D6nST4jKBdYhWidEr95CeYDnJZqbahDOC
         sSL//f5REN6B6M+VMguHRwlu380UgItD6u3iNLUQbt4CF5qRWki2cmbIa5HddyGy0Ebd
         48nCF2WfD6hWMkWnQce9l+lsvWA0j864PPwfjd//ogY+wDKhw/ru9YhyFbxzGIH6sPyN
         /BNCg+B/6uY41z1aTPbSP+bmzeF8iXfTlLHd/biyaSlPGlqg9yxFcwL8F7IJScE+1NNl
         YTMHXrHT2fOzUSyxt0kGGOBMGROGYSy4WLjqba7Ots5/GGUb2bbA2xHCX9ldfTTsKrC3
         OIAQ==
X-Forwarded-Encrypted: i=1; AL+hErGVQWRiNNy9tDLG5Dgqf5Tyd52Eqsy5Jx2QW/+aZVHhe36Jwks7R8GUVKXqI7MCXZR1ubzunh/Z1BtTWs73R9o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjocmMVAY5Zh2XEwKr7VAugo/fEcdD0d0b2zqkQ4/XwGkaa016
	oeaTklQcS0awPQi3y8PVvHzzh6+mwYLejTVDgVZT4y5TUM4tfFIVpKWxc5fnfIQz
X-Gm-Gg: AZFdTZfMEPYXMo8kuOTghSS26m+fPMSE+p2SNSW4tntgXlRkWaI6GoLF/S1ZnmN0sr3
	DJfcD9lYbe/7NeKWfzuOEaManzw3Ne18BxX2Jo8ZFSSPbY92tIJSZe/oxV09t9wuwzzPrdZriC1
	KbYrPVMJ7cgltxJk8N4RRM5EG1TFcXgDEnmurNARAjTso/q4SpXyCbmU1BTR1PONSM6I6TDQWaP
	Frk/AdzAetHUwptybbDeWgy3R3/6zAkpyFQe6+11yvKYfBCX3zJwc+fkexjFMpYswhR+8ZwPVQr
	PzyB6MLXv5NEi6dSsSTntziaONcgZfXasjFDpVoJA6sjDt1owgQ+wb49a/GH3Z43PLalX/LvD09
	w/P7B7GmQ/qKwccqO1Gzwt5noT/HpRAILPkrS6i8NTOckArrBpOhrH1WVRvWSVi5niWgDKYMe0x
	JtwLj5rK3tVDwX3OwGhpRfqTZPSpvtwjjpInnxBaE6GJxMf8t45Nsiy+hf8cClEtEB5KiNcfT9q
	qavQRxWYOZvZbIBhGDABv+jlvOs6u+65CsgUeTeU7LjwFm3/BN5HuHNN306fYRzSvzhdoplx7qM
	SoEx2Rscu8U3cBw4tWStos6k3prpkDysUjqyxsjB6bXZmQKj403yParu9GYZwkev2mheBTzMW0t
	nYm5OYt7pbZ8FV4tCs5OJAgWcuA==
X-Received: by 2002:a05:620a:2309:20b0:949:ba11:9612 with SMTP id af79cd13be357-951ddf94b57mr665546485a.69.1797795651661;
        Sun, 20 Dec 2026 11:40:51 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952e6bdbbe0sm248735085a.7.2026.12.20.11.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:40:51 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v3 3/4] KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
Date: Sun, 20 Dec 2026 22:40:37 +0300
Message-ID: <20261220194038.58967-4-ndokutovich@gmail.com>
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

svm_check_emulate_instruction() tests SVM_EXITINTINFO_TYPE_MASK to detect
event vectoring, but an external interrupt has type 0, so a #NPF while
delivering an external interrupt is misclassified as non-vectoring and
emulation proceeds.  Test SVM_EXITINTINFO_VALID instead, matching VMX's
use of VECTORING_INFO_VALID_MASK.

Note: on trees that contain
commit 01cde4eaaeca ("KVM: SVM: Add support for expedited writes to the fast MMIO bus"),
apply "KVM: SVM: Report event vectoring error on NPF" first.  Without that
fix, the newly detected vectoring return would hit the old early return 1
in npf_interception().  Trees without that commit (e.g. 6.18.y) can
take this patch alone.

Fixes: 7bd7ff99110a ("KVM: SVM: Handle event vectoring error in check_emulate_instruction()")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index be43c6ece2c8..2f8eb10889a7 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -5296,7 +5296,7 @@ static int svm_check_emulate_instruction(struct kvm_vcpu *vcpu, int emul_type,
 	u64 error_code;
 
 	/* Check that emulation is possible during event vectoring */
-	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_TYPE_MASK) &&
+	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_VALID) &&
 	    !kvm_can_emulate_event_vectoring(emul_type))
 		return X86EMUL_UNHANDLEABLE_VECTORING;
 
-- 
2.43.0

