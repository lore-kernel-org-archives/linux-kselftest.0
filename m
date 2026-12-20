Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786760;
	b=gP41qEWrM59Ppg66zM2/OhQ919YyfvD4a+Jz+TD4u2aRYJrh/iPaQJ++V+4OVD8CQQ67
	 5aBHRkUB4vEswl9QBGoJ9ACOSWW/XaXIWnTBSfsEtoZ7+K1y2oRXCCMHg08/cARH/1BMG
	 5+NVrfOirqHsgE6xt1zLLAPoeJrH4UnnQcrai8xmrRcVEARaCNxcM+50BLWsFGqUlvRqj
	 +chn0MGKIFdDKLYbtD8gXSJolFE758esRwMfyDOTnCUvYhQC/f3yhw9hvHVj3KOQKz2ml
	 3odlveIeVVQRdsvXIozDwquqlnBXSua3WWdf+HffuzAdnceS8pqx+5134LnM99WjD2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kls3Z/wbxaARRTWLx3r6mVMQ+K15e6lNKxVcxns8PYk=;
	b=XvvCza1u+BeCIVuUzKy6RLLBNYYzj9/PvGW1VXzhsGmS7jDGDJqv6A8J2MjG4cfwNdjo
	 fG8xI4JYbBgUCeE9S6/ge3TZiSIPGu1NZB0VNCYNuFopOdTfZGpPRQvBvsBwKqIiJ44OZ
	 DUJKvn0kU6iADvpqRwU6mIJN0avW4E7tzeC5H47knOMwwkNPPba8N01V04k+7bGp/635t
	 0to+3kh5Ry+zHSxStNvbKIHezGL3HAxywAHFYjw8TI1nwQP0lq5ugh9Nh2r8ie/uT8h3s
	 DrfVLvC7vL86uXHKTkz40S8lFW9jjDd0aKemtDqs0EyEB9x67QD58xSAVYsvpghBGiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sny8cttY;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F09606A6B6
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 17:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77F09606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sny8cttY
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-952968a0784so87959585a.1
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 09:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786759; x=1798391559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kls3Z/wbxaARRTWLx3r6mVMQ+K15e6lNKxVcxns8PYk=;
        b=Sny8cttYy5tn6D6HopsAXTtMdccX2eoe2MIsRqhHx6dOJ7wrHvEXLSxWCZfpLtW3ZX
         mnFIG7Ee2F/l6clD4oJ1f+A4ZxtYbfcT3bArN8OSesEB5tAabZejZ4n0xUX/fAtfIfU+
         hxLJ1triiyL+284mM/cF/2XBdyt8mi+ng2Hogi/4809iTcOzlbiK5DmZacstpWisUWQW
         UcvEhM5Ab4Vlwm9EqzPqFDhaD5VwnXYFWzcYbsFkFzJL3dEAoFjm/bZKSHCGhHk+4/jL
         w0NeR2rX6lf3ee5gBJUymPNjQFqg99yIjumWOUxCFDUGv28HDMcNc/7SS++Ud8ESGj26
         mMfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786759; x=1798391559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kls3Z/wbxaARRTWLx3r6mVMQ+K15e6lNKxVcxns8PYk=;
        b=1VtBx2f5p0I+QrmITYgY4xa8Ey/Nw5OrjFFUP9gCIpvFQGx9eok06ELxRl52IrGM1V
         HQoeGxmcFAdCA5L85jUooxj/1vTjR170NK9cQNNWeEjlQMfA7ey9xiZ0lv5Shk2IyFnN
         fAvPi7qn/RYRDX6FN3oCXJnlLK8mvIoLwoW44HqYC01rgueij3v1psLJto9oSID1OTXs
         I9IgF60RNtNH6PzePdPm5YB86aVhFvOCXB+LHbns9jC28puno8QEJN7n+WDa1PD0tQ5a
         gg+IHIucLRzMSkH6iJ13mSRiJXd1fWexhDAo9b5rvu4xfzczvGmp+fFTaNgHaoUGIDsu
         aiXw==
X-Forwarded-Encrypted: i=1; AL+hErGFU84q9w1Jm/mF4+SsAvBzkOFZfYu6lF8ljc8ol0hC+/3c6K+AmOyPGUPlFD8KQEnHvSiUohqYtksuyAvAKCQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHd+mKQ7n4+Oa6jk7XMRxDZ/Lnu+o1dVnyhs8DCP9R2XEZsdKSH
	Q5B39/GEPTlFFQB4Zcm8Ayz+1swhj0ekx87NLilQYJR44OSoWTpXZ0tW
X-Gm-Gg: AZFdTZcS+8tucEnnHlcGLXeXCWwz+5Hy0ZkeBJerge9oFTWBRextl9Q521a1ulHkcY1
	9jmXxg0vyK9xOToTgrnkBvpwjfp39BJkcxBxR0lYBQ6iOx4uHxcHqOROV1YtncHVHTCE+OFyaVx
	efstxfdkngAMtmvc16LCNwhpjydHY2+EIptH1TZ09z26xXw6RG3oOZfnT8PVqZdO8z8g0WPBE23
	8jULJFjG10sUzSCvRNvSRFa7sDZSWjwhk4uBZHenEeLVMmqdRYIexmoaPOV943lHA3dt8ZFQfmU
	Dta4VR0/VhHNWGsZhSY6bVDO3NbJuZ1apVuDlGYEbzeiKTxNaF2epht7kOjXUJV5Y6qRTMveGqB
	CCaxYFfNZldwP3WEppdbkFiCi5rKEbzDkN6y4K2LxttJi+OCmrkBjHcTzcU6MAjUxLEGjxqsMLs
	wSpwJMNAA4qdETrtyiH/YGw3hqQ3d6zLmsDaweXvBMVsVzcrWMMDfPZL4BbsChefYBJKXUF5mY0
	aMkVoooGImgbbkPHhZ85t3E+vpHw3qYwAZI9aWkrqXYKtCi5Nh4Fp0ANSaPJqI4OBYOp1Vao4FP
	rkAgaDK7o1nJvN9IX74poDqTEtw7NV5Ml7vBC+ilj+FAYC2a6wD+iv0oj4POBfVw8CIFQZlEGPU
	DIZriVkgvhNuZpoejTv4+jUwGIA==
X-Received: by 2002:a05:620a:2412:20b0:947:920d:662d with SMTP id af79cd13be357-951dcdf26abmr593045985a.35.1797786759458;
        Sun, 20 Dec 2026 09:12:39 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95426a5efc9sm41749285a.11.2026.12.20.09.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:12:39 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 3/4] KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
Date: Sun, 20 Dec 2026 20:12:28 +0300
Message-ID: <20261220171229.35156-4-ndokutovich@gmail.com>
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
index 65eff5793220..db897a7d70d6 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -5289,7 +5289,7 @@ static int svm_check_emulate_instruction(struct kvm_vcpu *vcpu, int emul_type,
 	u64 error_code;
 
 	/* Check that emulation is possible during event vectoring */
-	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_TYPE_MASK) &&
+	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_VALID) &&
 	    !kvm_can_emulate_event_vectoring(emul_type))
 		return X86EMUL_UNHANDLEABLE_VECTORING;
 
-- 
2.43.0

